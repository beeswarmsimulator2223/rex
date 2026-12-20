-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.SponsoredAdViewabilityDetector
-- Decompile time: 27.19 ms

local CollectionService = game:GetService("CollectionService")
local Constants = require(script.Parent.Constants)
local calculateIntersectionRatio = require(script.Parent.calculateIntersectionRatio)
local sponsoredAdViewabilityRegistry = require(script.Parent.sponsoredAdViewabilityRegistry)
local sponsoredAdViewabilityState = require(script.Parent.sponsoredAdViewabilityState)

require(script.Parent.sponsoredAdViewabilityTypes)

local u30 = {SurfaceTeardown = "SurfaceTeardown", FeedRefresh = "FeedRefresh"}

local function invokeCallback(a1, a2, ...) -- Line: 52; types: a1: string, a2: function
    local u2 = nil

    if not xpcall(
        a2,
        function(a1) -- Line: 54; upvalues: u2 (ref)
            u2 = a1
        end,
        ...
    ) then
        warn(("SponsoredAdViewability %* failed"):format(a1), u2)
    end
end

local u34 = table.freeze({})
local u35 = {}
u35.__index = u35

function u35.new(a1) -- Line: 102; upvalues: u35 (val); types: a1: table
    return (setmetatable(
        {_running = false, _paused = false, _callbacks = a1, _sessions = {}},
        u35
    ))
end

local function isVideoMetadata(a1) -- Line: 114
    return a1.mediaType == "video"
end

local function readVideoPlaybackState(a1) -- Line: 118
    local current

    if not (a1.mediaType == "video") then
        return nil
    end

    local videoPlaybackStateRef = a1.videoPlaybackStateRef

    if (if not videoPlaybackStateRef then nil else videoPlaybackStateRef.current) == nil then
        return nil
    end

    local success, err = pcall(current)

    if success then
        return err
    end

    return nil
end

local function getLayerCollectorAndVisibility(a1) -- Line: 131; types: a1: userdata
    local Parent = a1
    local v1 = true

    while Parent do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            v1 = false
        end

        if Parent:IsA("LayerCollector") then
            return Parent, v1 and Parent.Enabled
        end

        Parent = Parent.Parent
    end

    return nil, false
end

local function getRegisteredTile(a1, a2)
    -- Line: 146
    -- upvalues: Constants (val), sponsoredAdViewabilityRegistry (val)
    -- types: a1: userdata, a2: userdata
    if not a1:IsA("GuiObject") then
        return nil, nil, nil
    end

    local Attribute = a1:GetAttribute(Constants.ViewabilityTargetIdAttribute)

    if typeof(Attribute) ~= "string" then
        return nil, nil, nil
    end

    local v1 = sponsoredAdViewabilityRegistry.get(Attribute)

    if v1 == nil then
        return nil, nil, nil
    end

    if not (v1.isFullscreen == true) and not a1:IsDescendantOf(a2) then
        return nil, nil, nil
    end

    return a1, Attribute, v1
end

local function measureRegisteredTile(a1, a2, a3, a4)
    -- Line: 168
    -- upvalues: getLayerCollectorAndVisibility (val), calculateIntersectionRatio (val)
    -- types: a1: userdata, a2: string
    local u6 = a3.isFullscreen == true
    local u7 = nil
    local u8 = nil
    local u10 = a4

    if pcall(function()
            -- Line: 178
            -- upvalues: u6 (val), getLayerCollectorAndVisibility (upval), a1 (val), u10 (ref), u7 (ref), u8 (ref)
            if u6 then
                local v1, v2 = getLayerCollectorAndVisibility(a1)

                if v1 ~= nil then
                    if v2 then
                        u10 = {
                            min = v1.AbsolutePosition,
                            max = v1.AbsolutePosition + v1.AbsoluteSize,
                        }
                        u7 = a1.AbsolutePosition
                        u8 = a1.AbsoluteSize

                        return
                    end
                end

                return
            end

            u7 = a1.AbsolutePosition
            u8 = a1.AbsoluteSize
        end)
        and u7 ~= nil
        and u8 ~= nil then
        local v1 = {metadata = a3}
        local v2 = {adSize = u8, viewportBounds = u10}
        v1.geometry = v2
        v1.ratio = calculateIntersectionRatio(u7, u8, u10)
        v1.viewabilityTargetId = a2

        if a3.mediaType == "video" then
            local videoPlaybackStateRef = a3.videoPlaybackStateRef
            local current = if not videoPlaybackStateRef then nil else videoPlaybackStateRef.current

            if current ~= nil then
                local success, err = pcall(current)
                v2 = if not success then nil else err
            else
                v2 = nil
            end
        else
            v2 = nil
        end

        v1.videoStateSnapshot = v2
        v1.isFullscreen = u6

        return v1
    end

    return nil
end

local function shouldReplaceCandidate(a1, a2) -- Line: 206; types: a1: table, a2: table
    if a1.isFullscreen ~= a2.isFullscreen then
        if a1.videoStateSnapshot ~= nil ~= (a2.videoStateSnapshot ~= nil) then
            return a2.videoStateSnapshot ~= nil
        end

        return a2.isFullscreen
    end

    if a1.ratio ~= a2.ratio then
        return a1.ratio < a2.ratio
    end

    if a1.videoStateSnapshot ~= nil ~= (a2.videoStateSnapshot ~= nil) then
        return a2.videoStateSnapshot ~= nil
    end

    local v1 = tonumber(a2.viewabilityTargetId)
    local v2 = tonumber(a1.viewabilityTargetId)

    if v1 ~= nil and v2 ~= nil then
        return v2 < v1
    end

    return v1 ~= nil
end

local function selectBetterMeasurement(a1, a2)
    -- Line: 230
    -- upvalues: shouldReplaceCandidate (val)
    -- types: a1: table, a2: table
    local encryptedAdTrackingData = a2.metadata.encryptedAdTrackingData
    local v1 = a1[encryptedAdTrackingData]

    if v1 ~= nil and v1.metadata.mediaType ~= a2.metadata.mediaType then
        return
    end

    if v1 == nil or shouldReplaceCandidate(v1, a2) then
        a1[encryptedAdTrackingData] = a2
    end
end

local function canStartOrContinueSession(a1, a2) -- Line: 242; types: a1: table, a2: table?
    local v1 = not a1.isFullscreen

    if not v1 then
        v1 = false

        if a2 ~= nil then
            v1 = a2.video ~= nil
        end
    end

    return v1
end

local function canMeasureViewport(a1) -- Line: 246
    local v1 = false

    if a1.min.X < a1.max.X then
        v1 = a1.min.Y < a1.max.Y
    end

    return v1
end

local function hasVideoSession(a1) -- Line: 250; types: a1: table
    for i, j in a1 do
        if j.video ~= nil then
            return true
        end
    end

    return false
end

function u35:_advanceSession(a2, a3, a4, a5, a6, a7, a8)
    -- Line: 259
    -- upvalues: invokeCallback (val)
    -- types: a2: table, a3: number, a4: number, a7: boolean
    local v1, v2 = a2.state:advance(a3, a4, a5, a6, a7)
    local metadata = a8 or a2.metadata

    for i, j in v1 do
        invokeCallback("onMilestone", self._callbacks.onMilestone, metadata, j)
    end

    local onVideoProgress = self._callbacks.onVideoProgress

    if onVideoProgress ~= nil and v2 ~= nil then
        for k, n in v2 do
            invokeCallback("onVideoProgress", onVideoProgress, metadata, n)
        end
    end
end

function u35:_processMeasurement(a2, a3, a4)
    -- Line: 283
    -- upvalues: sponsoredAdViewabilityState (val), invokeCallback (val)
    -- types: a2: string, a3: table, a4: number
    local metadata = a3.metadata
    local v1 = metadata.mediaType == "video"
    local v2 = self._sessions[a2]

    if not v2 then
        local v3 = {
            state = sponsoredAdViewabilityState.new(a4, v1),
            metadata = metadata,
            video = if not v1 then
                nil
            else
                {
                    viewabilityTargetId = a3.viewabilityTargetId,
                    isFullscreen = a3.isFullscreen,
                },
        }
        self._sessions[a2] = v3

        invokeCallback("onSessionStart", self._callbacks.onSessionStart, metadata, a3.geometry, a4, a3.videoStateSnapshot)
    end

    if v1 then
        self:_applySelectedVideoMeasurement(v2, a3, a4)
        return
    end

    if v2.video ~= nil then
        return
    end

    self:_advanceSession(v2, a4, a3.ratio, a3.geometry, nil, false, metadata)
end

function u35:_applySelectedVideoMeasurement(a2, a3, a4) -- Line: 322; types: a2: table, a3: table?, a4: number
    local video = a2.video

    if video == nil then
        return
    end

    if a3 == nil then
        self:_advanceSession(a2, a4, 0, nil, nil, video.isFullscreen)
        return
    end

    local metadata = a3.metadata

    if not (metadata.mediaType == "video") then
        return
    end

    if video.viewabilityTargetId ~= a3.viewabilityTargetId then
        a2.state:transitionVideoSource(a4, video.isFullscreen ~= a3.isFullscreen)
    end

    a2.metadata = metadata
    video.viewabilityTargetId = a3.viewabilityTargetId
    video.isFullscreen = a3.isFullscreen

    self:_advanceSession(a2, a4, a3.ratio, a3.geometry, a3.videoStateSnapshot, a3.isFullscreen)
end

function u35:_collectCurrentVideoMeasurements()
    -- Line: 359
    -- upvalues: u34 (val), CollectionService (val), Constants (val), getRegisteredTile (val)
    -- upvalues: measureRegisteredTile (val), shouldReplaceCandidate (val)
    local _surfaceScope, _viewportBounds, encryptedAdTrackingData, v1, v2, v3, v4, v5, v6, v7
    local v8 = nil

    for i, j in self._sessions, v8 do
        if j.video ~= nil then
            if false then
                return u34
            end

            v1 = {}
            _surfaceScope = self._surfaceScope
            _viewportBounds = self._viewportBounds

            if _surfaceScope ~= nil and _viewportBounds ~= nil then
                v8 = false

                if _viewportBounds.min.X < _viewportBounds.max.X then
                    v8 = _viewportBounds.min.Y < _viewportBounds.max.Y
                end

                if v8 then
                    for k, n in CollectionService:GetTagged(Constants.CandidateTag) do
                        v7, v2, v3 = getRegisteredTile(n, _surfaceScope)

                        if v7 ~= nil and v2 ~= nil and v3 ~= nil then
                            v4 = v3.mediaType == "video"

                            if v4 then
                                v4 = measureRegisteredTile(v7, v2, v3, _viewportBounds)

                                if v4 ~= nil then
                                    v6 = self._sessions[v3.encryptedAdTrackingData]
                                    v5 = not v4.isFullscreen

                                    if not v5 then
                                        v5 = false

                                        if v6 ~= nil then
                                            v5 = v6.video ~= nil
                                        end
                                    end

                                    if v5 then
                                        encryptedAdTrackingData = v4.metadata.encryptedAdTrackingData
                                        v6 = v1[encryptedAdTrackingData]

                                        if v6 == nil
                                            or v6.metadata.mediaType == v4.metadata.mediaType then
                                            if v6 == nil or shouldReplaceCandidate(v6, v4) then
                                                v1[encryptedAdTrackingData] = v4
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    return v1
                end
            end

            return v1
        end
    end

    if true then
        return u34
    end

    v1 = {}
    _surfaceScope = self._surfaceScope
    _viewportBounds = self._viewportBounds

    if _surfaceScope ~= nil and _viewportBounds ~= nil then
        v8 = false

        if _viewportBounds.min.X < _viewportBounds.max.X then
            v8 = _viewportBounds.min.Y < _viewportBounds.max.Y
        end

        if v8 then
            for m, i5 in CollectionService:GetTagged(Constants.CandidateTag) do
                v7, v2, v3 = getRegisteredTile(i5, _surfaceScope)

                if v7 ~= nil and v2 ~= nil and v3 ~= nil then
                    v4 = v3.mediaType == "video"

                    if v4 then
                        v4 = measureRegisteredTile(v7, v2, v3, _viewportBounds)

                        if v4 ~= nil then
                            v6 = self._sessions[v3.encryptedAdTrackingData]
                            v5 = not v4.isFullscreen

                            if not v5 then
                                v5 = false

                                if v6 ~= nil then
                                    v5 = v6.video ~= nil
                                end
                            end

                            if v5 then
                                encryptedAdTrackingData = v4.metadata.encryptedAdTrackingData
                                v6 = v1[encryptedAdTrackingData]

                                if v6 == nil
                                    or v6.metadata.mediaType == v4.metadata.mediaType then
                                    if v6 == nil or shouldReplaceCandidate(v6, v4) then
                                        v1[encryptedAdTrackingData] = v4
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return v1
        end
    end

    return v1
end

function u35.setSurfaceScope(a1, a2) -- Line: 388; types: a2: userdata?
    a1._surfaceScope = a2
end

function u35.setViewportBounds(a1, a2) -- Line: 392
    a1._viewportBounds = a2
end

function u35.start(a1) -- Line: 399
    if a1._running then
        return
    end

    a1._running = true

    if not a1._paused then
        a1:_scheduleNextScan()
    end
end

function u35:_cancelScheduledScan() -- Line: 409
    local _scanThread = self._scanThread

    if _scanThread ~= nil and coroutine.status(_scanThread) == "suspended" then
        task.cancel(_scanThread)
    end

    self._scanThread = nil
end

function u35:_scheduleNextScan() -- Line: 417
    if self._scanThread ~= nil then
        return
    end

    self._scanThread = task.delay(
        0.2,
        function() -- Line: 421; upvalues: self (val)
            self._scanThread = nil

            if self._running and not self._paused then
                local success, err = pcall(self._scanTick, self, (DateTime.now()).UnixTimestampMillis)

                if not success then
                    warn("SponsoredAdViewability scan failed; disabling detector", err)

                    self._running = false
                    self._sessions = {}

                    return
                end

                if self._running and not self._paused then
                    self:_scheduleNextScan()
                end
            end
        end
    )
end

function u35._scanTick(a1, a2)
    -- Line: 443
    -- upvalues: CollectionService (val), Constants (val), getRegisteredTile (val), measureRegisteredTile (val)
    -- upvalues: shouldReplaceCandidate (val)
    -- types: a2: number
    local _surfaceScope = a1._surfaceScope
    local _viewportBounds = a1._viewportBounds

    if _surfaceScope ~= nil and _viewportBounds ~= nil then
        local encryptedAdTrackingData, encryptedAdTrackingData_2, isFullscreen, v1, v2, v3, v4, v5, v6, video
        local v7 = false

        if _viewportBounds.min.X < _viewportBounds.max.X then
            v7 = _viewportBounds.min.Y < _viewportBounds.max.Y
        end

        if not v7 then
            return
        end

        v7 = {}
        local v8 = {}
        local v9 = {}
        local CandidateTag = Constants.CandidateTag
        local v10, v11 = a1, a2

        for i, j in CollectionService:GetTagged(CandidateTag) do
            v1, v2, v3 = getRegisteredTile(j, _surfaceScope)

            if v1 ~= nil and v2 ~= nil and v3 ~= nil then
                encryptedAdTrackingData = v3.encryptedAdTrackingData
                v4 = measureRegisteredTile(v1, v2, v3, _viewportBounds)

                if v4 ~= nil then
                    v6 = v10._sessions[encryptedAdTrackingData]
                    v5 = not v4.isFullscreen

                    if not v5 then
                        v5 = false

                        if v6 ~= nil then
                            v5 = v6.video ~= nil
                        end
                    end

                    if v5 then
                        v7[encryptedAdTrackingData] = true
                        encryptedAdTrackingData_2 = v4.metadata.encryptedAdTrackingData
                        v6 = v9[encryptedAdTrackingData_2]

                        if v6 == nil or v6.metadata.mediaType == v4.metadata.mediaType then
                            if v6 == nil or shouldReplaceCandidate(v6, v4) then
                                v9[encryptedAdTrackingData_2] = v4
                            end
                        end
                    end
                else
                    v5 = v10._sessions[encryptedAdTrackingData]

                    if v3.isFullscreen == true
                        and v3.mediaType == "video"
                        and v5 ~= nil
                        and v5.video ~= nil then
                        v8[encryptedAdTrackingData] = true
                    end
                end
            end
        end

        local v12 = nil
        local v13 = nil

        for k, n in v9, v12, v13 do
            if not v8[k] or n.isFullscreen then
                v10:_processMeasurement(k, n, v11)
            end
        end

        v12 = nil
        v13 = nil

        for m, i5 in v10._sessions, v12, v13 do
            if not v7[m] and not v8[m] then
                video = i5.video
                isFullscreen = false

                if video ~= nil then
                    isFullscreen = video.isFullscreen
                end

                v10:_advanceSession(i5, v11, 0, nil, nil, isFullscreen)
            end
        end
    end
end

function u35:pause(a2) -- Line: 502; types: a2: number?
    local v1

    if self._paused then
        return
    end

    local UnixTimestampMillis = a2 or DateTime.now().UnixTimestampMillis
    local v2 = self:_collectCurrentVideoMeasurements()
    local v3 = nil
    local v4 = nil
    local v5 = self

    for i, j in self._sessions, v3, v4 do
        if j.video ~= nil then
            v1 = v2[i]
            v5:_applySelectedVideoMeasurement(j, v1, UnixTimestampMillis)
        end

        j.state:pause(UnixTimestampMillis)
    end

    v5._paused = true
    v5:_cancelScheduledScan()
end

function u35:resume(a2) -- Line: 518; types: a2: number?
    if not self._paused then
        return
    end

    local UnixTimestampMillis = a2 or DateTime.now().UnixTimestampMillis

    for i, j in self._sessions do
        j.state:resume(UnixTimestampMillis)
    end

    self._paused = false

    if self._running then
        self:_scheduleNextScan()
    end
end

function u35:_terminateAllSessions(a2, a3)
    -- Line: 533
    -- upvalues: invokeCallback (val)
    -- types: a2: number, a3: string
    local v1, v2
    local _sessions = self._sessions
    local v3 = if not self._paused then self:_collectCurrentVideoMeasurements() else {}
    self._sessions = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = self, a2

    for i, j in _sessions, v4, v5 do
        if not v6._paused and j.video ~= nil then
            v2 = v3[i]
            v6:_applySelectedVideoMeasurement(j, v2, v7)
        end

        v1 = j.state:finalize(v7)
        invokeCallback("onUnload", v6._callbacks.onUnload, j.metadata, v1, v8)
    end
end

function u35.onFeedRefresh(a1, a2) -- Line: 553; upvalues: u30 (val); types: a2: number?
    a1:_terminateAllSessions(a2 or DateTime.now().UnixTimestampMillis, u30.FeedRefresh)
end

function u35.reset(a1, a2) -- Line: 558; upvalues: u30 (val); types: a2: number?
    a1._running = false
    a1:_cancelScheduledScan()
    a1:_terminateAllSessions(a2 or DateTime.now().UnixTimestampMillis, u30.SurfaceTeardown)
end

u35.TerminalReason = u30

return u35