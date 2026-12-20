-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Video.Analytics.useVideoAnalytics
-- Decompile time: 24.05 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local React = require(Parent.React)
local mutedError = require(Parent.Loggers).mutedError
local VideoActions = require(Parent.VideoUtils).AnalyticsEnums.VideoActions
local VideoLogger = require(Parent.VideoUtils).VideoLogger
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger

require(GameTile.GameTileTypes)

local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local getLayoutDataVideo = require(GameTile.getLayoutDataVideo)
local DiscoveryAnalytics = require(GameTile.Parent.DiscoveryAnalytics)
local discoveryVideoEndEvent = DiscoveryAnalytics.Events.discoveryVideoEndEvent
local discoveryVideoLoadEvent = DiscoveryAnalytics.Events.discoveryVideoLoadEvent
local discoveryVideoLoopEvent = DiscoveryAnalytics.Events.discoveryVideoLoopEvent
local discoveryVideoPlayEvent = DiscoveryAnalytics.Events.discoveryVideoPlayEvent
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType

local function getGameSortId(a1, a2) -- Line: 33; types: a2: boolean
    if a1 == nil then
        return nil
    end

    if a2 then
        return a1.topicId
    end

    return a1.gameSetTypeId
end

local function getVideoAssetId(a1, a2)
    -- Line: 45
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), getGameTileLayoutData (val)
    -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), getLayoutDataVideo (val)
    -- types: a2: string?
    if a1 and a1.primaryWideVideoAssetId then
        return a1.primaryWideVideoAssetId
    end

    if FFlagLuaAppEnableNxMRoduxApportioning and a1 and a1.primaryVideoAssetId then
        return a1.primaryVideoAssetId
    end

    local v1 = getGameTileLayoutData(a1, a2)

    if not FFlagLuaAppHomeMomentVideoFallback then
        return v1 and v1.primaryMediaAsset and v1.primaryMediaAsset.wideVideoAssetId
    end

    local v2 = getLayoutDataVideo(v1)

    return v2 and v2.assetId
end

local function getVideoAssetIdAndIsMoment(a1, a2)
    -- Line: 64
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), getGameTileLayoutData (val), getLayoutDataVideo (val)
    -- types: a2: string?
    if FFlagLuaAppEnableNxMRoduxApportioning and a1 and a1.primaryVideoAssetId then
        return a1.primaryVideoAssetId, false
    end

    local v1 = getLayoutDataVideo(getGameTileLayoutData(a1, a2), a1 and a1.primaryWideVideoAssetId)
    local assetId = v1 and v1.assetId
    local v2 = false

    if v1 ~= nil then
        v2 = v1.isMoment == true
    end

    return assetId, v2
end

return function(a1, a2, a3, a4, a5)
    -- Line: 78
    -- upvalues: React (val), mutedError (val), FFlagLuaAppDiscoveryMomentVideoTelemetry (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), getGameTileLayoutData (val), getLayoutDataVideo (val)
    -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), discoveryVideoPlayEvent (val)
    -- upvalues: OmniRecommendationsContentType (val), DiscoveryEventErrorLogger (val), discoveryVideoLoadEvent (val)
    -- upvalues: VideoLogger (val), VideoActions (val), discoveryVideoLoopEvent (val), discoveryVideoEndEvent (val)
    -- types: a2: boolean, a3: string, a4: number, a5: table?
    local topicId = if a1 == nil then nil else if not a2 then a1.gameSetTypeId else a1.topicId
    local v1 = {a3, a5, topicId, a4}
    local u20 = React.useCallback(
        function(a1, a2)
            -- Line: 87
            -- upvalues: a5 (val), mutedError (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval), topicId (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), getGameTileLayoutData (upval)
            -- upvalues: getLayoutDataVideo (upval), FFlagLuaAppHomeMomentVideoFallback (upval)
            -- upvalues: discoveryVideoPlayEvent (upval), a3 (val), a4 (val)
            -- types: a1: number?, a2: string?
            if a1 ~= nil and a5 ~= nil then
                local primaryWideVideoAssetId_2, v1
                local v2 = a5[a1]

                if not v2 then
                    mutedError("reportVideoPlay requires a valid entry")
                end

                local v3 = nil

                if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    local v4
                    local v5 = topicId

                    if not v2 then
                        if not FFlagLuaAppEnableNxMRoduxApportioning
                            or not v2
                            or not v2.primaryVideoAssetId then
                            v1 = getGameTileLayoutData(v2, v5)

                            if not FFlagLuaAppHomeMomentVideoFallback then
                                primaryWideVideoAssetId_2 = v1
                                    and v1.primaryMediaAsset
                                        and v1.primaryMediaAsset.wideVideoAssetId
                            else
                                v4 = getLayoutDataVideo(v1)
                                primaryWideVideoAssetId_2 = v4 and v4.assetId
                            end
                        else
                            primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                        end
                    elseif v2.primaryWideVideoAssetId then
                        primaryWideVideoAssetId_2 = v2.primaryWideVideoAssetId
                    elseif not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        v1 = getGameTileLayoutData(v2, v5)

                        if not FFlagLuaAppHomeMomentVideoFallback then
                            primaryWideVideoAssetId_2 = v1
                                and v1.primaryMediaAsset and v1.primaryMediaAsset.wideVideoAssetId
                        else
                            v4 = getLayoutDataVideo(v1)
                            primaryWideVideoAssetId_2 = v4 and v4.assetId
                        end
                    else
                        primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                    end
                else
                    local primaryVideoAssetId

                    if not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        local v6 = getGameTileLayoutData(v2, topicId)
                        local v7 = getLayoutDataVideo(v6, v2 and v2.primaryWideVideoAssetId)
                        primaryVideoAssetId = v7 and v7.assetId
                        v1 = false

                        if v7 ~= nil then
                            v1 = v7.isMoment == true
                        end
                    else
                        primaryVideoAssetId = v2.primaryVideoAssetId
                        v1 = false
                    end

                    primaryWideVideoAssetId_2 = primaryVideoAssetId
                    v3 = v1
                end

                if not primaryWideVideoAssetId_2 then
                    mutedError("reportVideoPlay requires a valid videoAssetId")
                end

                discoveryVideoPlayEvent(
                    a3,
                    {
                        videoAssetId = primaryWideVideoAssetId_2,
                        videoPlaybackSessionId = a2 or "INVALID_SESSION_ID",
                        universeId = v2.universeId,
                        rootPlaceId = v2.placeId,
                        gameSetTypeId = topicId,
                        sortPos = a4,
                        nativeAdData = v2.adId,
                        tileType = v2.componentType,
                        contentType = v2.contentType,
                        isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v3,
                    }
                )
            end
        end,
        v1
    )
    local v2 = {a3, a5, topicId, a4}
    local u29 = React.useCallback(
        function(a1, a2, a3_2, a4_2)
            -- Line: 120
            -- upvalues: a5 (val), mutedError (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval), topicId (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), getGameTileLayoutData (upval)
            -- upvalues: getLayoutDataVideo (upval), FFlagLuaAppHomeMomentVideoFallback (upval)
            -- upvalues: OmniRecommendationsContentType (upval), DiscoveryEventErrorLogger (upval), a3 (val)
            -- upvalues: discoveryVideoLoadEvent (upval), a4 (val), VideoLogger (upval), VideoActions (upval)
            -- types: a1: number?, a2: string?, a3_2: number, a4_2: number
            if a1 ~= nil and a5 ~= nil then
                local primaryWideVideoAssetId_2, v1, v2, v3
                local v4 = a5[a1]

                if not v4 then
                    mutedError("reportVideoLoad requires a valid entry")
                end

                local v5 = nil

                if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    local v6
                    v2 = topicId

                    if not v4 then
                        if not FFlagLuaAppEnableNxMRoduxApportioning
                            or not v4
                            or not v4.primaryVideoAssetId then
                            v3 = getGameTileLayoutData(v4, v2)

                            if not FFlagLuaAppHomeMomentVideoFallback then
                                primaryWideVideoAssetId_2 = v3
                                    and v3.primaryMediaAsset
                                        and v3.primaryMediaAsset.wideVideoAssetId
                            else
                                v6 = getLayoutDataVideo(v3)
                                primaryWideVideoAssetId_2 = v6 and v6.assetId
                            end
                        else
                            primaryWideVideoAssetId_2 = v4.primaryVideoAssetId
                        end
                    elseif v4.primaryWideVideoAssetId then
                        primaryWideVideoAssetId_2 = v4.primaryWideVideoAssetId
                    elseif not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v4
                        or not v4.primaryVideoAssetId then
                        v3 = getGameTileLayoutData(v4, v2)

                        if not FFlagLuaAppHomeMomentVideoFallback then
                            primaryWideVideoAssetId_2 = v3
                                and v3.primaryMediaAsset and v3.primaryMediaAsset.wideVideoAssetId
                        else
                            v6 = getLayoutDataVideo(v3)
                            primaryWideVideoAssetId_2 = v6 and v6.assetId
                        end
                    else
                        primaryWideVideoAssetId_2 = v4.primaryVideoAssetId
                    end
                else
                    local primaryVideoAssetId

                    if not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v4
                        or not v4.primaryVideoAssetId then
                        local v7 = getGameTileLayoutData(v4, topicId)
                        v1 = getLayoutDataVideo(v7, v4 and v4.primaryWideVideoAssetId)
                        primaryVideoAssetId = v1 and v1.assetId
                        v3 = false

                        if v1 ~= nil then
                            v3 = v1.isMoment == true
                        end
                    else
                        primaryVideoAssetId = v4.primaryVideoAssetId
                        v3 = false
                    end

                    primaryWideVideoAssetId_2 = primaryVideoAssetId
                    v5 = v3
                end

                if not primaryWideVideoAssetId_2 then
                    mutedError("reportVideoLoad requires a valid videoAssetId")
                end

                v2 = if not FFlagLuaAppEnableNxMRoduxApportioning then
                    nil
                else
                    v4.contentType == OmniRecommendationsContentType.AdLink

                if not v4.universeId and not v2 then
                    DiscoveryEventErrorLogger.reportError(
                        "UnifiedVideoEngagementEvent_MissingUniverseId",
                        ("reportVideoLoad: entry at index %* is missing universeId for unified \"load\" on page \"%*\""):format(a1, a3),
                        {
                            index = a1,
                            pageContext = a3,
                            gameSortId = topicId,
                            placeId = v4.placeId,
                            videoAssetId = primaryWideVideoAssetId_2,
                        }
                    )
                end

                discoveryVideoLoadEvent(
                    a3,
                    {
                        videoAssetId = primaryWideVideoAssetId_2,
                        videoPlaybackSessionId = a2 or "INVALID_SESSION_ID",
                        totalDuration = a3_2,
                        loadTime = a4_2,
                        universeId = v4.universeId,
                        rootPlaceId = v4.placeId,
                        gameSetTypeId = topicId,
                        sortPos = a4,
                        nativeAdData = v4.adId,
                        tileType = v4.componentType,
                        contentType = v4.contentType,
                        isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v5,
                    }
                )

                if not FFlagLuaAppEnableNxMRoduxApportioning then
                    if v4.universeId and primaryWideVideoAssetId_2 then
                        VideoLogger.reportVideoAction(
                            VideoActions.load,
                            a3,
                            {
                                source = "universe",
                                videoAssetId = primaryWideVideoAssetId_2,
                                sourceId = tostring(v4.universeId),
                                playbackSessionId = a2 or "INVALID_SESSION_ID",
                            },
                            {loadTime = a4_2}
                        )
                    end
                elseif primaryWideVideoAssetId_2 then
                    if not v2 and not v4.universeId then
                        return
                    end

                    local reportVideoAction = VideoLogger.reportVideoAction
                    local load = VideoActions.load
                    v1 = {
                        videoAssetId = primaryWideVideoAssetId_2,
                        source = if not v2 then "universe" else "adLink",
                    }
                    local v8 = if not v2 then
                        tostring(v4.universeId)
                    else
                        tostring(v4.clickoutUrl)
                    v1.sourceId = v8
                    v1.playbackSessionId = a2 or "INVALID_SESSION_ID"

                    reportVideoAction(
                        load,
                        a3,
                        v1,
                        {loadTime = a4_2}
                    )
                end
            end
        end,
        v2
    )
    local v3 = {a3, a5, topicId, a4}
    local u38 = React.useCallback(
        function(a1, a2)
            -- Line: 195
            -- upvalues: a5 (val), mutedError (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval), topicId (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), getGameTileLayoutData (upval)
            -- upvalues: getLayoutDataVideo (upval), FFlagLuaAppHomeMomentVideoFallback (upval)
            -- upvalues: discoveryVideoLoopEvent (upval), a3 (val), a4 (val)
            -- types: a1: number?, a2: string?
            if a1 ~= nil and a5 ~= nil then
                local primaryWideVideoAssetId_2, v1
                local v2 = a5[a1]

                if not v2 then
                    mutedError("reportVideoLoop requires a valid entry")
                end

                local v3 = nil

                if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    local v4
                    local v5 = topicId

                    if not v2 then
                        if not FFlagLuaAppEnableNxMRoduxApportioning
                            or not v2
                            or not v2.primaryVideoAssetId then
                            v1 = getGameTileLayoutData(v2, v5)

                            if not FFlagLuaAppHomeMomentVideoFallback then
                                primaryWideVideoAssetId_2 = v1
                                    and v1.primaryMediaAsset
                                        and v1.primaryMediaAsset.wideVideoAssetId
                            else
                                v4 = getLayoutDataVideo(v1)
                                primaryWideVideoAssetId_2 = v4 and v4.assetId
                            end
                        else
                            primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                        end
                    elseif v2.primaryWideVideoAssetId then
                        primaryWideVideoAssetId_2 = v2.primaryWideVideoAssetId
                    elseif not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        v1 = getGameTileLayoutData(v2, v5)

                        if not FFlagLuaAppHomeMomentVideoFallback then
                            primaryWideVideoAssetId_2 = v1
                                and v1.primaryMediaAsset and v1.primaryMediaAsset.wideVideoAssetId
                        else
                            v4 = getLayoutDataVideo(v1)
                            primaryWideVideoAssetId_2 = v4 and v4.assetId
                        end
                    else
                        primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                    end
                else
                    local primaryVideoAssetId

                    if not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        local v6 = getGameTileLayoutData(v2, topicId)
                        local v7 = getLayoutDataVideo(v6, v2 and v2.primaryWideVideoAssetId)
                        primaryVideoAssetId = v7 and v7.assetId
                        v1 = false

                        if v7 ~= nil then
                            v1 = v7.isMoment == true
                        end
                    else
                        primaryVideoAssetId = v2.primaryVideoAssetId
                        v1 = false
                    end

                    primaryWideVideoAssetId_2 = primaryVideoAssetId
                    v3 = v1
                end

                if not primaryWideVideoAssetId_2 then
                    mutedError("reportVideoLoop requires a valid videoAssetId")
                end

                discoveryVideoLoopEvent(
                    a3,
                    {
                        videoAssetId = primaryWideVideoAssetId_2,
                        videoPlaybackSessionId = a2 or "INVALID_SESSION_ID",
                        universeId = v2.universeId,
                        rootPlaceId = v2.placeId,
                        gameSetTypeId = topicId,
                        sortPos = a4,
                        nativeAdData = v2.adId,
                        tileType = v2.componentType,
                        contentType = v2.contentType,
                        isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v3,
                    }
                )
            end
        end,
        v3
    )
    local v4 = {a3, a5, topicId, a4}
    local u47 = React.useCallback(
        function(a1, a2, a3_2, a4_2, a5_2)
            -- Line: 228
            -- upvalues: a5 (val), mutedError (upval), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval), topicId (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), getGameTileLayoutData (upval)
            -- upvalues: getLayoutDataVideo (upval), FFlagLuaAppHomeMomentVideoFallback (upval)
            -- upvalues: discoveryVideoEndEvent (upval), a3 (val), a4 (val)
            -- types: a1: number?, a2: string, a3_2: string?, a4_2: number, a5_2: string?
            if a1 ~= nil and a5 ~= nil then
                local primaryWideVideoAssetId_2, v1
                local v2 = a5[a1]

                if not v2 then
                    mutedError("reportVideoEnd requires a valid entry")
                end

                local v3 = nil

                if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    local v4
                    local v5 = topicId

                    if not v2 then
                        if not FFlagLuaAppEnableNxMRoduxApportioning
                            or not v2
                            or not v2.primaryVideoAssetId then
                            v1 = getGameTileLayoutData(v2, v5)

                            if not FFlagLuaAppHomeMomentVideoFallback then
                                primaryWideVideoAssetId_2 = v1
                                    and v1.primaryMediaAsset
                                        and v1.primaryMediaAsset.wideVideoAssetId
                            else
                                v4 = getLayoutDataVideo(v1)
                                primaryWideVideoAssetId_2 = v4 and v4.assetId
                            end
                        else
                            primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                        end
                    elseif v2.primaryWideVideoAssetId then
                        primaryWideVideoAssetId_2 = v2.primaryWideVideoAssetId
                    elseif not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        v1 = getGameTileLayoutData(v2, v5)

                        if not FFlagLuaAppHomeMomentVideoFallback then
                            primaryWideVideoAssetId_2 = v1
                                and v1.primaryMediaAsset and v1.primaryMediaAsset.wideVideoAssetId
                        else
                            v4 = getLayoutDataVideo(v1)
                            primaryWideVideoAssetId_2 = v4 and v4.assetId
                        end
                    else
                        primaryWideVideoAssetId_2 = v2.primaryVideoAssetId
                    end
                else
                    local primaryVideoAssetId

                    if not FFlagLuaAppEnableNxMRoduxApportioning
                        or not v2
                        or not v2.primaryVideoAssetId then
                        local v6 = getGameTileLayoutData(v2, topicId)
                        local v7 = getLayoutDataVideo(v6, v2 and v2.primaryWideVideoAssetId)
                        primaryVideoAssetId = v7 and v7.assetId
                        v1 = false

                        if v7 ~= nil then
                            v1 = v7.isMoment == true
                        end
                    else
                        primaryVideoAssetId = v2.primaryVideoAssetId
                        v1 = false
                    end

                    primaryWideVideoAssetId_2 = primaryVideoAssetId
                    v3 = v1
                end

                if not primaryWideVideoAssetId_2 then
                    mutedError("reportVideoEnd requires a valid videoAssetId")
                end

                discoveryVideoEndEvent(
                    a3,
                    {
                        videoAssetId = primaryWideVideoAssetId_2,
                        videoPlaybackSessionId = a3_2 or "INVALID_SESSION_ID",
                        endReason = a2,
                        playbackTime = a4_2,
                        universeId = v2.universeId,
                        rootPlaceId = v2.placeId,
                        gameSetTypeId = topicId,
                        sortPos = a4,
                        targetUniverseId = a5_2,
                        nativeAdData = v2.adId,
                        tileType = v2.componentType,
                        contentType = v2.contentType,
                        isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else v3,
                    }
                )
            end
        end,
        v4
    )

    return (React.useMemo(
        function() -- Line: 270; upvalues: u20 (val), u29 (val), u38 (val), u47 (val)
            return {
                reportVideoPlay = u20,
                reportVideoLoad = u29,
                reportVideoLoop = u38,
                reportVideoEnd = u47,
            }
        end,
        {u20, u29, u38, u47}
    ))
end