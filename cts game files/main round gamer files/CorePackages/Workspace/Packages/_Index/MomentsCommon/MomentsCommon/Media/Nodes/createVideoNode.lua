-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createVideoNode
-- Decompile time: 33.32 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local getFitSize = require(MomentsCommon.Utils.getFitSize)
local FFlagMomentsPreloadVideoPlayerInstance = require(MomentsCommon.Flags.FFlagMomentsPreloadVideoPlayerInstance)
local FFlagMomentsVideoPermissionContextFix = require(MomentsCommon.Flags.FFlagMomentsVideoPermissionContextFix)
local FFlagMomentsVideoLoadAsyncLoadingFix = require(MomentsCommon.Flags.FFlagMomentsVideoLoadAsyncLoadingFix)
local FFlagMomentsOptimisticProfilePending = require(Parent.SharedFlags).FFlagMomentsOptimisticProfilePending
local useSignalState = SignalsReact.useSignalState
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local u48 = createSignal(Enum.ScaleType.Crop)

local function VideoSurface(a1)
    -- Line: 77
    -- upvalues: useSignalState (val), React (val), createComputed (val), u48 (val), getFitSize (val)
    -- types: a1: table
    local v1 = useSignalState(a1.getItemSize)
    local getResolution = a1.getResolution
    local v2 = {getResolution}
    local v3 = useSignalState(
        (React.useMemo(
            function() -- Line: 83; upvalues: createComputed (upval), getResolution (val)
                return createComputed(function(a1) -- Line: 84; upvalues: getResolution (upval)
                    return getResolution(a1)
                end)
            end,
            v2
        ))
    )
    v2 = useSignalState(a1.getScaleType or u48)
    local v4 = UDim2.fromScale(1, 1)
    local Stretch = Enum.ScaleType.Stretch

    if v2 ~= Enum.ScaleType.Fit then
        Stretch = Enum.ScaleType.Crop
    elseif v3 ~= nil and 0 < v3.X and 0 < v3.Y then
        v4 = getFitSize(v1, v3)
    end

    return React.createElement(
        "VideoDisplay",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = v4,
            ScaleType = Stretch,
            ZIndex = a1.zIndex,
            ref = a1.setSurface,
        },
        {
            Corner = if a1.cornerRadius ~= nil then
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                )
            else
                if a1.surfaceCornerRadius == nil then
                    nil
                else
                    React.createElement(
                        "UICorner",
                        {CornerRadius = a1.surfaceCornerRadius}
                    ),
        }
    )
end

local function defaultObserveLoaded(a1) -- Line: 176; types: a1: userdata
    return {
        getIsLoaded = function() -- Line: 178; upvalues: a1 (val)
            return a1.IsLoaded
        end,
        connect = function(a1_2) -- Line: 181; upvalues: a1 (val)
            local u9 = (a1:GetPropertyChangedSignal("IsLoaded")):Connect(function()
                -- Line: 182
                -- upvalues: a1_2 (val), a1 (upval)
                a1_2(a1.IsLoaded)
            end)
            return function() -- Line: 185; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
    }
end

return {
    kind = "video",
    create = function(a1, a2)
        -- Line: 192
        -- upvalues: FFlagMomentsVideoPermissionContextFix (val), createSignal (val), defaultObserveLoaded (val)
        -- upvalues: createComputed (val), FFlagMomentsPreloadVideoPlayerInstance (val)
        -- upvalues: FFlagMomentsVideoLoadAsyncLoadingFix (val), FFlagMomentsOptimisticProfilePending (val), React (val)
        -- upvalues: VideoSurface (val)
        local runLoad, startLoadIfReady
        local id = a1.id
        local content = a1.content
        local u7 = content

        if FFlagMomentsVideoPermissionContextFix then
            u7 = a1.preloadContent or content
        end

        local u11, u12 = createSignal(a1.region)
        local parent = a1.parent
        local u15 = a1.zIndex or 0
        local cornerRadius = a1.cornerRadius
        local runService = a2.runService
        local contentProvider = a2.contentProvider
        local observeLoaded = a2.observeLoaded

        if not observeLoaded then
            observeLoaded = defaultObserveLoaded
        end

        local loadVideo = a2.loadVideo

        if not loadVideo then
            function loadVideo(a1) -- Line: 217; types: a1: userdata
                return a1:LoadAsync()
            end
        end

        local function getRegionStart() -- Line: 221; upvalues: u11 (val)
            local v1 = u11(false)

            if v1 ~= nil then
                return v1.startTime
            end

            return 0
        end

        local u30, u31 = createSignal(false)
        local u34, u35 = createSignal(false)
        local u38, u39 = createSignal(false)
        local u42, u43 = createSignal(false)
        local v1, u47 = createSignal(nil)
        local v2, u51 = createSignal(nil)
        local u54, u55 = createSignal(0)
        local v3, u59 = createSignal(0)
        local v4 = createComputed(function(a1) -- Line: 243; upvalues: u38 (val), u34 (val), u30 (val)
            if u38(a1) then
                return "Playing"
            end

            if u34(a1) then
                return "Decoded"
            end

            if u30(a1) then
                return "Downloaded"
            end

            return "Idle"
        end)
        local v5 = createComputed(function(a1) -- Line: 254; upvalues: u11 (val), u54 (val)
            local v1 = u11(a1)

            if v1 ~= nil then
                return v1.endTime - v1.startTime
            end

            return u54(a1)
        end)
        local u66 = nil
        local u67 = nil
        local u68 = nil
        local u69 = {}
        local u70 = nil
        local u71 = nil
        local u72 = nil
        local u73 = false
        local u74 = false
        local u75 = false
        local u76 = false
        local u77 = false
        local u78 = false
        local u79 = false
        local u80 = nil
        local u81 = false
        local u82 = false
        local u83 = 0
        local u84 = false

        local function regionEnd() -- Line: 286; upvalues: u11 (val), u54 (val)
            local v1 = u11(false)

            if v1 ~= nil then
                return v1.endTime
            end

            return (u54(false))
        end

        local function applyLoopingMode() -- Line: 293; upvalues: u66 (ref), u11 (val), u54 (val), u73 (ref)
            local v1 = u66

            if not v1 then
                return
            end

            local v2 = u11(false)
            local v3 = u54(false)
            local v4 = true

            if v2 ~= nil then
                v4 = false

                if v3 > 0 then
                    v4 = false

                    if v2.startTime <= 0.05 then
                        local endTime = v2.endTime
                        v4 = v3 - 0.05 <= endTime
                    end
                end
            end

            u73 = v4
            v1.Looping = v4
        end

        local function ensureWire() -- Line: 306; upvalues: u66 (ref), u68 (ref), u74 (ref), u67 (ref)
            local v1 = u66
            local v2 = u68

            if u74 and v1 and v2 and not u67 then
                local Wire = Instance.new("Wire")
                Wire.SourceInstance = v1
                Wire.TargetInstance = v2
                Wire.Parent = v1
                u67 = Wire
            end
        end

        local function tearWire() -- Line: 321; upvalues: u67 (ref)
            if u67 then
                u67:Destroy()

                u67 = nil
            end
        end

        local function onStep() -- Line: 328; upvalues: u66 (ref), u11 (val), u73 (ref), u54 (val), u59 (val)
            local v1 = u66

            if not v1 then
                return
            end

            local v2 = u11(false)
            local startTime = if v2 == nil then 0 else v2.startTime
            local TimePosition = v1.TimePosition

            if not u73 then
                local v3 = u11(false)

                if (if v3 == nil then u54(false) else v3.endTime) - 0.05 <= TimePosition then
                    TimePosition = startTime
                    v1.TimePosition = startTime
                end
            end

            u59(TimePosition - startTime)
        end

        local function startPlaybackLoop() -- Line: 342; upvalues: u72 (ref), runService (val), onStep (val)
            if u72 then
                return
            end

            u72 = runService.RenderStepped:Connect(onStep)
        end

        local function stopPlaybackLoop() -- Line: 349; upvalues: u72 (ref)
            if u72 then
                u72:Disconnect()

                u72 = nil
            end
        end

        local function startPlayerPlaybackIfReady()
            -- Line: 356
            -- upvalues: u66 (ref), u79 (ref), u38 (val), u74 (ref), FFlagMomentsPreloadVideoPlayerInstance (upval)
            -- upvalues: u78 (ref), u42 (val), u39 (val), u72 (ref), runService (val), onStep (val)
            local v1 = u66

            if u79 and not u38(false) and u74 and v1 ~= nil then
                if FFlagMomentsPreloadVideoPlayerInstance and not u78 and not u42(false) then
                    return
                end

                v1:Play()
                u39(true)

                if u72 then
                    return
                end

                u72 = runService.RenderStepped:Connect(onStep)
            end
        end

        local function createPlayer()
            -- Line: 376
            -- upvalues: content (val), FFlagMomentsPreloadVideoPlayerInstance (upval), u11 (val), parent (val)
            -- upvalues: u66 (ref)
            local VideoPlayer = Instance.new("VideoPlayer")
            VideoPlayer.Name = "VideoPlayer"
            VideoPlayer.Looping = false
            VideoPlayer.InternalVideoUsage = Enum.InternalVideoUsage.WatchPage
            VideoPlayer.VideoContent = content

            if FFlagMomentsPreloadVideoPlayerInstance then
                local v1 = u11(false)
                VideoPlayer.TimePosition = if v1 == nil then 0 else v1.startTime
            end

            VideoPlayer.Parent = parent
            u66 = VideoPlayer

            return VideoPlayer
        end

        function runLoad(a1, a2, a3)
            -- Line: 394
            -- upvalues: u84 (ref), u66 (ref), u74 (ref), loadVideo (val), u47 (val), u78 (ref), u43 (val)
            -- upvalues: startPlayerPlaybackIfReady (val), FFlagMomentsVideoLoadAsyncLoadingFix (upval), u75 (ref)
            -- upvalues: u76 (ref), u82 (ref), runLoad (val)
            -- types: a1: userdata, a3: boolean
            if not u84 and u66 == a1 and u74 then
                local success, err = pcall(loadVideo, a1)

                if not u84 and u66 == a1 and u74 then
                    if not success then
                        u47((("video load errored: %*"):format((tostring(err)))))
                        return
                    end

                    if err == Enum.AssetFetchStatus.Success then
                        u78 = true
                        u43(a2.getIsLoaded())
                        u47(nil)
                        startPlayerPlaybackIfReady()

                        return
                    end

                    if FFlagMomentsVideoLoadAsyncLoadingFix
                        and err == Enum.AssetFetchStatus.Loading
                        and not a3 then
                        u43(a2.getIsLoaded())

                        if u75 and not u76 then
                            u82 = true
                            return
                        end

                        runLoad(a1, a2, true)

                        return
                    end

                    u47((("video load failed: %*"):format(err.Name)))
                end
            end
        end

        function startLoadIfReady()
            -- Line: 427
            -- upvalues: u66 (ref), u70 (ref), u84 (ref), u74 (ref), u77 (ref)
            -- upvalues: FFlagMomentsPreloadVideoPlayerInstance (upval), u75 (ref), u76 (ref), u81 (ref), u80 (ref)
            -- upvalues: startLoadIfReady (val), u78 (ref), runLoad (val)
            local u0 = u66
            local u1 = u70

            if not u84 and u74 and not u77 and u0 ~= nil and u1 ~= nil then
                if FFlagMomentsPreloadVideoPlayerInstance and u75 and not u76 and not u81 then
                    if u80 == nil then
                        u80 = u1
                        task.delay(
                            2,
                            function()
                                -- Line: 443
                                -- upvalues: u80 (upval), u1 (val), u84 (upval), u74 (upval), u66 (upval), u0 (val)
                                -- upvalues: u70 (upval), u81 (upval), startLoadIfReady (upval)
                                if u80 ~= u1 then
                                    return
                                end

                                u80 = nil

                                if not u84 and u74 and u66 == u0 and u70 == u1 then
                                    u81 = true
                                    startLoadIfReady()
                                end
                            end
                        )
                    end

                    return
                end

                u80 = nil
                u77 = true
                u78 = false

                task.spawn(runLoad, u0, u1, false)
            end
        end

        return {
            kind = "video",
            usesDecoder = true,
            id = id,
            zIndex = u15,
            audioStem = {defaultVolume = 1, stemId = id},
            assets = function() -- Line: 372; upvalues: u7 (ref)
                return {u7}
            end,
            download = function()
                -- Line: 464
                -- upvalues: u83 (ref), FFlagMomentsPreloadVideoPlayerInstance (upval), u66 (ref), content (val)
                -- upvalues: u11 (val), parent (val), u75 (ref), contentProvider (val), u84 (ref), u76 (ref)
                -- upvalues: FFlagMomentsVideoLoadAsyncLoadingFix (upval), u82 (ref), u70 (ref), u74 (ref)
                -- upvalues: runLoad (val), FFlagMomentsOptimisticProfilePending (upval), u7 (ref), u31 (val)
                -- upvalues: startLoadIfReady (val)
                local v1 = u83

                if not FFlagMomentsPreloadVideoPlayerInstance then
                    if not FFlagMomentsOptimisticProfilePending or u7.Uri ~= nil then
                        contentProvider:PreloadAsync({u7.Uri})
                    end

                    if not u84 and v1 == u83 then
                        u31(true)
                        startLoadIfReady()

                        return
                    end

                    return
                end

                local VideoPlayer = u66

                if not VideoPlayer then
                    VideoPlayer = Instance.new("VideoPlayer")
                    VideoPlayer.Name = "VideoPlayer"
                    VideoPlayer.Looping = false
                    VideoPlayer.InternalVideoUsage = Enum.InternalVideoUsage.WatchPage
                    VideoPlayer.VideoContent = content

                    if FFlagMomentsPreloadVideoPlayerInstance then
                        local v2 = u11(false)
                        VideoPlayer.TimePosition = if v2 == nil then 0 else v2.startTime
                    end

                    VideoPlayer.Parent = parent
                    u66 = VideoPlayer
                end

                u75 = true
                pcall(function() -- Line: 472; upvalues: contentProvider (upval), VideoPlayer (val)
                    contentProvider:PreloadAsync({VideoPlayer})
                end)

                if not u84 and v1 == u83 and u66 == VideoPlayer then
                    u76 = true

                    if FFlagMomentsVideoLoadAsyncLoadingFix and u82 then
                        u82 = false
                        local v3 = u70

                        if u74 and v3 ~= nil and not v3.getIsLoaded() then
                            task.spawn(runLoad, VideoPlayer, v3, true)
                        end
                    end

                    if not u84 and v1 == u83 then
                        u31(true)
                        startLoadIfReady()
                    end
                end
            end,
            decode = function()
                -- Line: 497
                -- upvalues: u84 (ref), u74 (ref), u47 (val), u66 (ref), content (val)
                -- upvalues: FFlagMomentsPreloadVideoPlayerInstance (upval), u11 (val), parent (val)
                -- upvalues: observeLoaded (val), u70 (ref), u43 (val), u71 (ref), startPlayerPlaybackIfReady (val)
                -- upvalues: u51 (val), u69 (val), u55 (val), u54 (val), u73 (ref), u68 (ref), u67 (ref)
                -- upvalues: startLoadIfReady (val), u35 (val)
                if not u84 and not u74 then
                    u47(nil)

                    local VideoPlayer = u66

                    if not VideoPlayer then
                        VideoPlayer = Instance.new("VideoPlayer")
                        VideoPlayer.Name = "VideoPlayer"
                        VideoPlayer.Looping = false
                        VideoPlayer.InternalVideoUsage = Enum.InternalVideoUsage.WatchPage
                        VideoPlayer.VideoContent = content

                        if FFlagMomentsPreloadVideoPlayerInstance then
                            local v1 = u11(false)
                            VideoPlayer.TimePosition = if v1 == nil then 0 else v1.startTime
                        end

                        VideoPlayer.Parent = parent
                        u66 = VideoPlayer
                    end

                    local v2 = observeLoaded(VideoPlayer)
                    u70 = v2

                    u43(v2.getIsLoaded())

                    u71 = v2.connect(function(a1)
                        -- Line: 508
                        -- upvalues: u43 (upval), startPlayerPlaybackIfReady (upval)
                        u43(a1)

                        if a1 then
                            startPlayerPlaybackIfReady()
                        end
                    end)

                    local function readResolution() -- Line: 515; upvalues: VideoPlayer (val), u51 (upval)
                        local Resolution = VideoPlayer.Resolution
                        u51(if not (0 < Resolution.X) then nil else if not (0 < Resolution.Y) then nil else Resolution)
                    end

                    local Resolution = VideoPlayer.Resolution
                    local v3 = u51

                    v3(if not (0 < Resolution.X) then nil else if not (0 < Resolution.Y) then nil else Resolution)
                    table.insert(u69, ((VideoPlayer:GetPropertyChangedSignal("Resolution")):Connect(readResolution)))
                    u55(VideoPlayer.TimeLength)

                    table.insert(
                        u69,
                        ((VideoPlayer:GetPropertyChangedSignal("TimeLength")):Connect(function()
                            -- Line: 525
                            -- upvalues: u55 (upval), VideoPlayer (val), u66 (upval), u11 (upval), u54 (upval)
                            -- upvalues: u73 (upval)
                            u55(VideoPlayer.TimeLength)

                            local v1 = u66

                            if not v1 then
                                return
                            end

                            local v2 = u11(false)
                            local v3 = u54(false)
                            local v4 = true

                            if v2 ~= nil then
                                v4 = false

                                if v3 > 0 then
                                    v4 = false

                                    if v2.startTime <= 0.05 then
                                        local endTime = v2.endTime
                                        v4 = v3 - 0.05 <= endTime
                                    end
                                end
                            end

                            u73 = v4
                            v1.Looping = v4
                        end))
                    )

                    u74 = true
                    local v4 = u66

                    if v4 then
                        v3 = u11(false)
                        local v5 = u54(false)
                        local v6 = true

                        if v3 ~= nil then
                            v6 = false

                            if v5 > 0 then
                                v6 = false

                                if v3.startTime <= 0.05 then
                                    local endTime = v3.endTime
                                    v6 = v5 - 0.05 <= endTime
                                end
                            end
                        end

                        u73 = v6
                        v4.Looping = v6
                    end

                    v4 = u66
                    v3 = u68

                    if u74 and v4 and v3 and not u67 then
                        local Wire = Instance.new("Wire")
                        Wire.SourceInstance = v4
                        Wire.TargetInstance = v3
                        Wire.Parent = v4
                        u67 = Wire
                    end

                    startLoadIfReady()
                    u35(true)
                end
            end,
            releaseDecoder = function()
                -- Line: 538
                -- upvalues: u66 (ref), u74 (ref), u80 (ref), u82 (ref), u79 (ref), u72 (ref), u39 (val), u67 (ref)
                -- upvalues: u71 (ref), u70 (ref), u69 (val), FFlagMomentsPreloadVideoPlayerInstance (upval), u75 (ref)
                -- upvalues: u76 (ref), u77 (ref), u78 (ref), u35 (val), u43 (val), u47 (val), u59 (val)
                local v1 = u66

                if v1 and u74 then
                    u74 = false
                    u80 = nil
                    u82 = false
                    u79 = false

                    if u72 then
                        u72:Disconnect()

                        u72 = nil
                    end

                    u39(false)

                    if u67 then
                        u67:Destroy()

                        u67 = nil
                    end

                    if u71 then
                        u71()

                        u71 = nil
                    end

                    u70 = nil

                    for i, j in u69 do
                        j:Disconnect()
                    end

                    table.clear(u69)

                    if not FFlagMomentsPreloadVideoPlayerInstance or not u75 or u76 or u77 then
                        u66 = nil
                        v1:Destroy()
                    end

                    u77 = false
                    u78 = false

                    u35(false)
                    u43(false)
                    u47(nil)
                    u59(0)
                end
            end,
            getResourceLevel = v4,
            getAudioSource = function() -- Line: 648; upvalues: u66 (ref), u74 (ref)
                local v1 = u66
                assert(v1 and u74, "createVideoNode: getAudioSource() requires decode() first")

                return v1
            end,
            render = function(a1) -- Line: 669; upvalues: React (upval), VideoSurface (upval), u15 (val), cornerRadius (val)
                return React.createElement(
                    VideoSurface,
                    {
                        getItemSize = a1.getItemSize,
                        getResolution = a1.getResolution,
                        getScaleType = a1.getScaleType,
                        setSurface = a1.setSurface,
                        zIndex = u15,
                        cornerRadius = cornerRadius,
                        surfaceCornerRadius = a1.cornerRadius,
                    }
                )
            end,
            play = function()
                -- Line: 583
                -- upvalues: u66 (ref), u74 (ref), u11 (val), u59 (val), FFlagMomentsPreloadVideoPlayerInstance (upval)
                -- upvalues: u79 (ref), startPlayerPlaybackIfReady (val), u39 (val), u72 (ref), runService (val)
                -- upvalues: onStep (val)
                local v1 = u66

                if v1 and u74 then
                    local v2 = u11(false)
                    v1.TimePosition = if v2 == nil then 0 else v2.startTime

                    u59(0)

                    if FFlagMomentsPreloadVideoPlayerInstance then
                        u79 = true
                        startPlayerPlaybackIfReady()

                        return
                    end

                    v1:Play()
                    u39(true)

                    if u72 then
                        return
                    end

                    u72 = runService.RenderStepped:Connect(onStep)
                end
            end,
            pause = function()
                -- Line: 602
                -- upvalues: u66 (ref), FFlagMomentsPreloadVideoPlayerInstance (upval), u79 (ref), u74 (ref), u38 (val)
                -- upvalues: u39 (val), u72 (ref)
                local v1 = u66

                if FFlagMomentsPreloadVideoPlayerInstance then
                    u79 = false
                end

                if v1 and u74 then
                    if not FFlagMomentsPreloadVideoPlayerInstance or u38(false) then
                        v1:Pause()
                    end

                    u39(false)

                    if u72 then
                        u72:Disconnect()

                        u72 = nil
                    end
                end
            end,
            seek = function(a1) -- Line: 621; upvalues: u66 (ref), u11 (val), u54 (val), u59 (val); types: a1: number
                local startTime
                local v1 = u66

                if not v1 then
                    return
                end

                local v2 = u11(false)
                local v3 = (if v2 == nil then 0 else v2.startTime) + a1
                local v4 = u11(false)
                v2 = math.clamp(v3, startTime, if v4 == nil then u54(false) else v4.endTime)
                v1.TimePosition = v2

                u59(v2 - startTime)
            end,
            setRegion = function(a1)
                -- Line: 634
                -- upvalues: u12 (val), u66 (ref), u11 (val), u54 (val), u73 (ref), u59 (val)
                -- types: a1: table?
                local v1
                u12(a1)

                local v2 = u66

                if v2 then
                    local v3 = u11(false)
                    v1 = u54(false)
                    local v4 = true

                    if v3 ~= nil then
                        v4 = false

                        if v1 > 0 then
                            v4 = false

                            if v3.startTime <= 0.05 then
                                local endTime = v3.endTime
                                v4 = v1 - 0.05 <= endTime
                            end
                        end
                    end

                    u73 = v4
                    v2.Looping = v4
                end

                v2 = u66

                if v2 ~= nil then
                    v1 = u11(false)
                    local startTime = if v1 == nil then 0 else v1.startTime
                    local TimePosition = v2.TimePosition
                    local v5 = u11(false)
                    v1 = math.clamp(TimePosition, startTime, if v5 == nil then u54(false) else v5.endTime)
                    v2.TimePosition = v1

                    u59(v1 - startTime)
                end
            end,
            dispose = function()
                -- Line: 681
                -- upvalues: u84 (ref), u83 (ref), u74 (ref), u80 (ref), u82 (ref), u77 (ref), u78 (ref), u79 (ref)
                -- upvalues: u72 (ref), u67 (ref), u71 (ref), u70 (ref), u69 (val), u66 (ref), u68 (ref)
                if u84 then
                    return
                end

                u84 = true
                u83 = u83 + 1
                u74 = false
                u80 = nil
                u82 = false
                u77 = false
                u78 = false
                u79 = false

                if u72 then
                    u72:Disconnect()

                    u72 = nil
                end

                if u67 then
                    u67:Destroy()

                    u67 = nil
                end

                if u71 then
                    u71()

                    u71 = nil
                end

                u70 = nil

                for i, j in u69 do
                    j:Disconnect()
                end

                table.clear(u69)

                if u66 then
                    u66:Destroy()

                    u66 = nil
                end

                u68 = nil
            end,
            getIsLoaded = u42,
            getFailureReason = v1,
            getResolution = v2,
            getTimeLength = u54,
            getDuration = v5,
            getPosition = v3,
            isPlaybackReady = function() -- Line: 654; upvalues: FFlagMomentsPreloadVideoPlayerInstance (upval), u42 (val)
                return not FFlagMomentsPreloadVideoPlayerInstance or u42(false)
            end,
            setSurface = function(a1) -- Line: 660; upvalues: u68 (ref), u67 (ref), u66 (ref), u74 (ref); types: a1: userdata?
                if a1 == u68 then
                    return
                end

                if u67 then
                    u67:Destroy()

                    u67 = nil
                end

                local v1 = u66
                local v2 = a1

                if u74 and v1 and v2 then
                    if u67 then
                        return
                    end

                    local Wire = Instance.new("Wire")
                    Wire.SourceInstance = v1
                    Wire.TargetInstance = v2
                    Wire.Parent = v1
                    u67 = Wire
                end
            end,
        }
    end,
}