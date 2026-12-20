-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useSduiVideoAnalytics
-- Decompile time: 14.60 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local discoveryVideoEndEvent = DiscoveryAnalytics.Events.discoveryVideoEndEvent
local discoveryVideoLoadEvent = DiscoveryAnalytics.Events.discoveryVideoLoadEvent
local discoveryVideoLoopEvent = DiscoveryAnalytics.Events.discoveryVideoLoopEvent
local discoveryVideoPlayEvent = DiscoveryAnalytics.Events.discoveryVideoPlayEvent
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local parseBooleanString = DiscoveryUtils.parseBooleanString
local findAnalyticsFieldInAncestors = (require(Parent.SduiCoreSystem)).findAnalyticsFieldInAncestors
local VideoUtils = require(Parent.VideoUtils)
local VideoActions = VideoUtils.AnalyticsEnums.VideoActions
local VideoLogger = VideoUtils.VideoLogger
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry

local function asOptionalString(a1) -- Line: 50
    if a1 == nil then
        return nil
    end

    return (tostring(a1))
end

local function asOptionalBoolean(a1) -- Line: 54; upvalues: parseBooleanString (val)
    if type(a1) == "boolean" then
        return a1
    end

    if type(a1) == "string" then
        return (parseBooleanString(a1))
    end

    return nil
end

local function reportMissingVideoAssetId(a1, a2, a3, a4)
    -- Line: 61
    -- upvalues: DiscoveryEventErrorLogger (val)
    -- types: a1: string, a2: string, a3: string?, a4: string?
    DiscoveryEventErrorLogger.reportError(
        "UnifiedVideoEngagementEvent_MissingVideoAssetId",
        ("SDUI video analytics \"%*\" is missing videoAssetId on page \"%*\""):format(a1, a2),
        {actionType = a1, pageContext = a2, universeId = a3, placeId = a4}
    )
end

return function(a1, a2, a3)
    -- Line: 74
    -- upvalues: React (val), findAnalyticsFieldInAncestors (val), FFlagLuaAppDiscoveryMomentVideoTelemetry (val)
    -- upvalues: parseBooleanString (val), DiscoveryEventErrorLogger (val), discoveryVideoPlayEvent (val)
    -- upvalues: discoveryVideoLoadEvent (val), VideoLogger (val), VideoActions (val), discoveryVideoLoopEvent (val)
    -- upvalues: discoveryVideoEndEvent (val)
    -- types: a2: string, a3: table
    local useCallback = React.useCallback
    local v1 = {a1, a3.universeId, a3.placeId}
    local u10 = useCallback(
        function(a1_2)
            -- Line: 79
            -- upvalues: a1 (val), findAnalyticsFieldInAncestors (upval), a3 (val)
            -- upvalues: FFlagLuaAppDiscoveryMomentVideoTelemetry (upval), parseBooleanString (upval)
            -- types: a1_2: string?
            local v1
            local v2 = if not a1.getCollectionData then nil else a1.getCollectionData()
            local v3 = findAnalyticsFieldInAncestors("videoAssetId", a1)
            local v4 = if v3 ~= nil then tostring(v3) else nil
            v3 = findAnalyticsFieldInAncestors("nativeAdData", a1)
                or findAnalyticsFieldInAncestors("adId", a1)
            local v5 = {
                videoAssetId = v4,
                videoPlaybackSessionId = a1_2 or "INVALID_SESSION_ID",
                universeId = a3.universeId,
                rootPlaceId = a3.placeId,
            }

            if not v2 then
                v1 = nil
            else
                local collectionId = v2.collectionId
                v1 = if collectionId ~= nil then tostring(collectionId) else nil
            end

            v5.gameSetTypeId = v1
            v5.sortPos = if not v2 then nil else v2.collectionPosition
            v5.nativeAdData = if v3 ~= nil then tostring(v3) else nil
            local v6 = findAnalyticsFieldInAncestors("tileType", a1)
            v5.tileType = if v6 ~= nil then tostring(v6) else nil
            v6 = findAnalyticsFieldInAncestors("contentType", a1)
            v5.contentType = if v6 ~= nil then tostring(v6) else nil

            if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                v1 = nil
            else
                v6 = findAnalyticsFieldInAncestors("isMoment", a1)
                v1 = if type(v6) ~= "boolean" then
                    if type(v6) ~= "string" then nil else parseBooleanString(v6)
                else
                    v6
            end

            v5.isMoment = v1

            return v5
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {u10, a2, a3.universeId, a3.placeId}
    local u19 = useCallback_2(
        function(a1, a2_2)
            -- Line: 101
            -- upvalues: u10 (val), a2 (val), a3 (val), DiscoveryEventErrorLogger (upval)
            -- upvalues: discoveryVideoPlayEvent (upval)
            -- types: a1: number?, a2_2: string?
            local v1 = u10(a2_2)

            if not v1.videoAssetId then
                local universeId = a3.universeId
                local placeId = a3.placeId

                DiscoveryEventErrorLogger.reportError(
                    "UnifiedVideoEngagementEvent_MissingVideoAssetId",
                    ("SDUI video analytics \"play\" is missing videoAssetId on page \"%*\""):format(a2),
                    {
                        actionType = "play",
                        pageContext = a2,
                        universeId = universeId,
                        placeId = placeId,
                    }
                )
            end

            discoveryVideoPlayEvent(a2, v1)
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v3 = {u10, a2, a3.source, a3.sourceId, a3.universeId, a3.placeId}
    local u30 = useCallback_3(
        function(a1, a2_2, a3_2, a4)
            -- Line: 110
            -- upvalues: u10 (val), a2 (val), a3 (val), DiscoveryEventErrorLogger (upval)
            -- upvalues: discoveryVideoLoadEvent (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval)
            -- upvalues: VideoLogger (upval), VideoActions (upval)
            -- types: a1: number?, a2_2: string?, a3_2: number, a4: number
            local v1 = u10(a2_2)

            if not v1.videoAssetId then
                local universeId = a3.universeId
                local placeId = a3.placeId

                DiscoveryEventErrorLogger.reportError(
                    "UnifiedVideoEngagementEvent_MissingVideoAssetId",
                    ("SDUI video analytics \"load\" is missing videoAssetId on page \"%*\""):format(a2),
                    {
                        actionType = "load",
                        pageContext = a2,
                        universeId = universeId,
                        placeId = placeId,
                    }
                )
            end

            discoveryVideoLoadEvent(
                a2,
                {
                    videoAssetId = v1.videoAssetId,
                    videoPlaybackSessionId = v1.videoPlaybackSessionId,
                    totalDuration = a3_2,
                    loadTime = a4,
                    universeId = v1.universeId,
                    rootPlaceId = v1.rootPlaceId,
                    gameSetTypeId = v1.gameSetTypeId,
                    sortPos = v1.sortPos,
                    nativeAdData = v1.nativeAdData,
                    tileType = v1.tileType,
                    contentType = v1.contentType,
                    isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v1.isMoment,
                }
            )

            if v1.videoAssetId and a3.sourceId then
                VideoLogger.reportVideoAction(
                    VideoActions.load,
                    a2,
                    {
                        videoAssetId = v1.videoAssetId,
                        source = a3.source,
                        sourceId = a3.sourceId,
                        playbackSessionId = v1.videoPlaybackSessionId,
                    },
                    {loadTime = a4}
                )
            end
        end,
        v3
    )
    local useCallback_4 = React.useCallback
    local v4 = {u10, a2, a3.universeId, a3.placeId}
    local u39 = useCallback_4(
        function(a1, a2_2)
            -- Line: 149
            -- upvalues: u10 (val), a2 (val), a3 (val), DiscoveryEventErrorLogger (upval)
            -- upvalues: discoveryVideoLoopEvent (upval)
            -- types: a1: number?, a2_2: string?
            local v1 = u10(a2_2)

            if not v1.videoAssetId then
                local universeId = a3.universeId
                local placeId = a3.placeId

                DiscoveryEventErrorLogger.reportError(
                    "UnifiedVideoEngagementEvent_MissingVideoAssetId",
                    ("SDUI video analytics \"loop\" is missing videoAssetId on page \"%*\""):format(a2),
                    {
                        actionType = "loop",
                        pageContext = a2,
                        universeId = universeId,
                        placeId = placeId,
                    }
                )
            end

            discoveryVideoLoopEvent(a2, v1)
        end,
        v4
    )
    local useCallback_5 = React.useCallback
    local v5 = {u10, a2, a3.universeId, a3.placeId}
    local u48 = useCallback_5(
        function(a1, a2_2, a3_2, a4, a5)
            -- Line: 158
            -- upvalues: u10 (val), a2 (val), a3 (val), DiscoveryEventErrorLogger (upval)
            -- upvalues: discoveryVideoEndEvent (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval)
            -- types: a1: number?, a2_2: string, a3_2: string?, a4: number, a5: string?
            local v1 = u10(a3_2)

            if not v1.videoAssetId then
                local universeId = a3.universeId
                local placeId = a3.placeId

                DiscoveryEventErrorLogger.reportError(
                    "UnifiedVideoEngagementEvent_MissingVideoAssetId",
                    ("SDUI video analytics \"end\" is missing videoAssetId on page \"%*\""):format(a2),
                    {
                        actionType = "end",
                        pageContext = a2,
                        universeId = universeId,
                        placeId = placeId,
                    }
                )
            end

            discoveryVideoEndEvent(
                a2,
                {
                    videoAssetId = v1.videoAssetId,
                    videoPlaybackSessionId = v1.videoPlaybackSessionId,
                    endReason = a2_2,
                    playbackTime = a4,
                    universeId = v1.universeId,
                    rootPlaceId = v1.rootPlaceId,
                    gameSetTypeId = v1.gameSetTypeId,
                    sortPos = v1.sortPos,
                    targetUniverseId = a5,
                    nativeAdData = v1.nativeAdData,
                    tileType = v1.tileType,
                    contentType = v1.contentType,
                    isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v1.isMoment,
                }
            )
        end,
        v5
    )

    return React.useMemo(
        function() -- Line: 189; upvalues: u19 (val), u30 (val), u39 (val), u48 (val)
            return {
                reportVideoPlay = u19,
                reportVideoLoad = u30,
                reportVideoLoop = u39,
                reportVideoEnd = u48,
            }
        end,
        {u19, u30, u39, u48}
    )
end