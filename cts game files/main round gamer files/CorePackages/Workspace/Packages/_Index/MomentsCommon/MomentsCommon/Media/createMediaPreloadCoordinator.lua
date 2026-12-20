-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.createMediaPreloadCoordinator
-- Decompile time: 13.16 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Signals = require(Parent.Signals)

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.Preload.selectPreloadPolicy)
require(MomentsCommon.Media.Telemetry.mediaTelemetry)

local createMomentMediaController = require(MomentsCommon.Media.createMomentMediaController)
local defaultMediaNodeRegistry = require(MomentsCommon.Media.defaultMediaNodeRegistry)

require(MomentsCommon.Media.mediaNodeRegistry)

local GetFFlagMomentsRenderPostAssets = require(MomentsCommon.Flags.GetFFlagMomentsRenderPostAssets)
local createSignal = Signals.createSignal
local createEffect = Signals.createEffect

local function indexInWindow(a1, a2, a3) -- Line: 100; types: a1: number, a2: number
    local v1 = false

    if a2 - a3.back <= a1 then
        v1 = a1 <= a2 + a3.forward
    end

    return v1
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 104
    -- upvalues: GetFFlagMomentsRenderPostAssets (val), defaultMediaNodeRegistry (val)
    -- upvalues: createMomentMediaController (val), createSignal (val), createEffect (val)
    -- types: a4: userdata, a6: table?
    local scheduleDecodeRetry
    local u7 = a6

    if not u7 then
        u7 = {}
    end

    local u9 = GetFFlagMomentsRenderPostAssets()
    local now = a5.now

    if not now then
        now = os.clock
    end

    local registry = u7.registry

    if not registry then
        registry = defaultMediaNodeRegistry()
    end

    local createController = u7.createController

    if not createController then
        function createController(a1)
            -- Line: 120
            -- upvalues: createMomentMediaController (upval), a5 (val), a4 (val), registry (val), u7 (val)
            return createMomentMediaController(
                a1,
                {
                    services = a5,
                    audioDeviceOutput = a4,
                    registry = registry,
                    parent = u7.parent,
                    masterVolume = u7.masterVolume,
                }
            )
        end
    end

    local u27 = {}
    local u28 = nil
    local u29 = nil
    local u30 = false
    local v1, u34 = createSignal({})

    local function publishControllerMap() -- Line: 140; upvalues: u27 (val), u34 (val)
        local v1 = {}

        for i, j in u27 do
            v1[i] = j.controller
        end

        u34(v1)
    end

    function scheduleDecodeRetry(a1_2, a2_2)
        -- Line: 151
        -- upvalues: a2 (val), u30 (ref), u27 (val), u29 (ref), a1 (val), scheduleDecodeRetry (val)
        -- types: a1_2: string, a2_2: table
        if not a2_2.retryScheduled and not (a2.maxDecodeRetries <= a2_2.decodeRetries) then
            a2_2.retryScheduled = true
            task.delay(
                a2.decodeRetryDelayMs / 1000,
                function()
                    -- Line: 156
                    -- upvalues: a2_2 (val), u30 (upval), u27 (upval), a1_2 (val), u29 (upval), a1 (upval)
                    -- upvalues: scheduleDecodeRetry (upval)
                    a2_2.retryScheduled = false

                    if not u30 and u27[a1_2] == a2_2 and u29 == a1_2 and a2_2.decoded then
                        if not a1.getPlaybackActive(false) then
                            return
                        end

                        local readiness = a2_2.controller.getState(false).readiness

                        if readiness ~= "Ready" and readiness ~= "Failed" then
                            a2_2.decodeRetries = a2_2.decodeRetries + 1
                            a2_2.controller.releaseDecoder()
                            a2_2.controller.decode()
                            scheduleDecodeRetry(a1_2, a2_2)
                        end
                    end
                end
            )
        end
    end

    local getUserMuted = u7.getUserMuted

    local function applyUserMute(a1, a2, a3) -- Line: 179; upvalues: u27 (val); types: a3: string?
        local v1

        if (if a3 == nil then nil else u27[a3]) == nil then
            return
        end

        local v2 = a2(a1)

        if v1.userMuted ~= v2 then
            v1.controller.audio.setMasterMuted(v2)

            v1.userMuted = v2
        end
    end

    local function reconcile(a1_2)
        -- Line: 191
        -- upvalues: a1 (val), u29 (ref), a2 (val), u9 (val), u27 (val), u28 (ref), createController (val), u30 (ref)
        -- upvalues: scheduleDecodeRetry (val), u34 (val), now (val), getUserMuted (val), a3 (val)
        local decodeWindow, downloadWindow, momentId, v1, v2
        local v3 = a1.getItems(a1_2)
        local v4 = a1.getActiveIndex(a1_2)
        local v5 = a1.getPlaybackActive(a1_2)
        local v6 = a1.getCanAutoPlay(a1_2)
        local v7 = v3[v4]
        u29 = if v7 == nil then nil else v7.momentId
        local v8 = {}
        local v9 = {}
        local v10 = {}
        local v11 = nil
        local v12 = nil
        local v13 = a1_2

        for i, j in v3, v11, v12 do
            downloadWindow = a2.downloadWindow
            v1 = false

            if v4 - downloadWindow.back <= i then
                v1 = i <= v4 + downloadWindow.forward
            end

            if v1 then
                v1 = u9 and not (j.resolve == nil) and j.resolve(v13) or j
                v8[v1.momentId] = true
                v10[v1.momentId] = v1
                decodeWindow = a2.decodeWindow
                v2 = false

                if v4 - decodeWindow.back <= i then
                    v2 = i <= v4 + decodeWindow.forward
                end

                if v2 then
                    v9[v1.momentId] = true
                end
            end
        end

        local v14 = false
        v12 = nil
        local v15 = nil

        for k, n in u27, v12, v15 do
            v2 = v10[k]

            if not v8[k] or u9 and v2 ~= nil and n.sourceKey ~= v2.sourceKey then
                if u28 == k then
                    u28 = nil
                end

                n.controller.dispose()

                u27[k] = nil
                v14 = true
            end
        end

        v11 = v8
        v12 = nil
        v15 = nil

        for m in v11, v12, v15 do
            if u27[m] == nil then
                local u299 = createController(v10[m])
                local u300 = {
                    decoded = false,
                    recordedTtff = false,
                    decodeRetries = 0,
                    retryScheduled = false,
                    controller = u299,
                }
                u300.sourceKey = if not u9 then nil else v10[m].sourceKey
                u27[m] = u300
                v14 = true

                task.spawn(function()
                    -- Line: 258
                    -- upvalues: u30 (upval), u27 (upval), m (val), u300 (val), u299 (val), a2 (upval), u29 (upval)
                    -- upvalues: a1 (upval), scheduleDecodeRetry (upval)
                    if not u30 and u27[m] == u300 then
                        u299.download()

                        if not u30 and u27[m] == u300 then
                            local u13 = m
                            local u14 = u300

                            if not u14.retryScheduled then
                                local decodeRetries = u14.decodeRetries

                                if a2.maxDecodeRetries <= decodeRetries then
                                    return
                                end

                                u14.retryScheduled = true
                                task.delay(
                                    a2.decodeRetryDelayMs / 1000,
                                    function()
                                        -- Line: 156
                                        -- upvalues: u14 (val), u30 (upval), u27 (upval), u13 (val), u29 (upval)
                                        -- upvalues: a1 (upval), scheduleDecodeRetry (upval)
                                        u14.retryScheduled = false

                                        if not u30
                                            and u27[u13] == u14
                                            and u29 == u13
                                            and u14.decoded then
                                            if not a1.getPlaybackActive(false) then
                                                return
                                            end

                                            local readiness = u14.controller.getState(false).readiness

                                            if readiness ~= "Ready" and readiness ~= "Failed" then
                                                u14.decodeRetries = u14.decodeRetries + 1
                                                u14.controller.releaseDecoder()
                                                u14.controller.decode()
                                                scheduleDecodeRetry(u13, u14)
                                            end
                                        end
                                    end
                                )
                            end
                        end
                    end
                end)
            end
        end

        if v14 then
            v11 = {}

            for i5, i6 in u27 do
                v11[i5] = i6.controller
            end

            u34(v11)
        end

        v12 = nil
        v15 = nil

        for i7, i8 in u27, v12, v15 do
            v2 = v9[i7] == true

            if not v2 then
                if not v2 and i8.decoded then
                    i8.controller.releaseDecoder()

                    i8.decoded = false
                end
            elseif not i8.decoded then
                i8.decodeStartedAt = now()
                i8.controller.decode()

                i8.decoded = true
            elseif not v2 and i8.decoded then
                i8.controller.releaseDecoder()

                i8.decoded = false
            end
        end

        v12 = nil
        v15 = nil

        for i9, i10 in u27, v12, v15 do
            v2 = i9 == momentId

            if i10.active ~= v2 then
                i10.controller.setActive(v2)

                i10.active = v2

                if getUserMuted ~= nil then
                    i10.userMuted = nil
                end
            end
        end

        if getUserMuted ~= nil then
            v12 = if momentId == nil then nil else u27[momentId]

            if v12 ~= nil then
                v15 = getUserMuted(v13)

                if v12.userMuted ~= v15 then
                    v12.controller.audio.setMasterMuted(v15)

                    v12.userMuted = v15
                end
            end
        end

        v11 = if momentId == nil then nil else u27[momentId]
        v12 = false

        if v11 ~= nil then
            v12 = v11.controller.getState(v13).readiness == "Ready"
        end

        if u28 ~= nil and u28 ~= momentId then
            if u27[u28] ~= nil then
                u27[u28].controller.pause()
            end

            u28 = nil
        end

        local isPlaying = false

        if v11 ~= nil then
            isPlaying = v11.controller.getState(v13).isPlaying
        end

        if isPlaying then
            u28 = momentId
        end

        if v5 and v11 ~= nil and v12 then
            if v6 and u28 ~= momentId then
                if u28 ~= nil and u27[u28] ~= nil then
                    u27[u28].controller.pause()
                end

                u28 = momentId
                v11.controller.play()

                if not v11.recordedTtff then
                    v11.recordedTtff = true
                    local decodeStartedAt = v11.decodeStartedAt

                    if decodeStartedAt ~= nil and momentId ~= nil then
                        a3.recordTimeToFirstFrame({momentId = momentId, durationSeconds = now() - decodeStartedAt})
                        return
                    end
                end
            end

            return
        end

        if u28 ~= nil then
            if u27[u28] ~= nil then
                u27[u28].controller.pause()
            end

            u28 = nil
        end
    end

    local u62 = createEffect(function(a1) -- Line: 358; upvalues: u30 (ref), reconcile (val)
        if u30 then
            return
        end

        reconcile(a1)
    end)

    return {
        getControllerFor = function(a1) -- Line: 365; upvalues: u27 (val); types: a1: string
            local v1 = u27[a1]

            if v1 ~= nil then
                return v1.controller
            end

            return nil
        end,
        getControllerMap = v1,
        dispose = function() -- Line: 370; upvalues: u30 (ref), u62 (val), u27 (val), u28 (ref), u34 (val)
            if u30 then
                return
            end

            u30 = true
            u62()

            for i, j in u27 do
                j.controller.dispose()
            end

            table.clear(u27)

            u28 = nil
            u34({})
        end,
    }
end