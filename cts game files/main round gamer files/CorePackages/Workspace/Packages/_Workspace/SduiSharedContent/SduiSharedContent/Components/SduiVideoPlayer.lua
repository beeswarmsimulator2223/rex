-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiVideoPlayer
-- Decompile time: 12.56 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local VideoUtils = require(Parent.VideoUtils)
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local u28 = {PlayWhenReady = "PlayWhenReady"}

local function resolvePlaybackState(a1, a2) -- Line: 24; types: a1: string?, a2: boolean?
    if a2 ~= nil then
        return a2, true
    end

    if (a1 or "PlayWhenReady") ~= "PlayWhenReady" then
        return false, false
    end

    return true, true
end

local function asString(a1) -- Line: 78
    if a1 == nil then
        return ""
    end

    return (tostring(a1))
end

local function normalizeAssetId(a1) -- Line: 82; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        if string.find(a1, "://", 1, true) then
            return a1
        end

        return (("rbxassetid://%*"):format(a1))
    end

    return nil
end

local function SduiVideoPlayer(a1)
    -- Line: 92
    -- upvalues: u28 (val), FFlagPromptsVideoSheetSupport (val), findAnalyticsFieldInAncestors (val), React (val)
    -- upvalues: SduiCoreSystem (val), VideoUtils (val), FFlagLuaAppHomeMomentVideoFallback (val)
    -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (val)
    -- types: a1: table
    local u46, v1
    local videoAssetId = a1.videoAssetId
    local u14 = if videoAssetId == nil then
        nil
    else
        if videoAssetId ~= "" then
            if not string.find(videoAssetId, "://", 1, true) then
                ("rbxassetid://%*"):format(videoAssetId)
            else
                videoAssetId
        else
            nil
    local loop = if a1.loop ~= nil then a1.loop else false
    local muted = if a1.muted ~= nil then a1.muted else true
    local disableControls = if a1.disableControls ~= nil then a1.disableControls else true
    local scaleType = a1.scaleType or Enum.ScaleType.Crop
    local playbackBehavior = a1.playbackBehavior
    local isPlaybackEnabledByClient = a1.isPlaybackEnabledByClient

    if isPlaybackEnabledByClient ~= nil then
        v1 = isPlaybackEnabledByClient
        u46 = true
    elseif (playbackBehavior or u28.PlayWhenReady) == u28.PlayWhenReady then
        v1 = true
        u46 = true
    else
        v1 = false
        u46 = false
    end

    local v2 = if not FFlagPromptsVideoSheetSupport then nil else a1
    local exclusivePlaybackEnabled = if not FFlagPromptsVideoSheetSupport then
        v1
    else
        if v2 == nil then
            v1
        else
            if v2.exclusivePlaybackEnabled == nil then v1 else v2.exclusivePlaybackEnabled
    local v3 = findAnalyticsFieldInAncestors("source", a1.analyticsContext)
    local u71 = if v3 ~= nil then tostring(v3) else ""
    local v4 = findAnalyticsFieldInAncestors("sourceId", a1.analyticsContext)
    local u81 = if v4 ~= nil then tostring(v4) else ""
    local videoPlaybackContext = a1.sduiContext.videoPlaybackContext
    local v5 = {u71, u81, videoPlaybackContext}
    local v6 = React.useMemo(
        function() -- Line: 113; upvalues: u71 (val), u81 (val), videoPlaybackContext (val)
            return {
                videoAnalyticsData = {source = u71, sourceId = u81},
                getPlaybackSessionId = function() -- Line: 119; upvalues: videoPlaybackContext (upval)
                    if videoPlaybackContext then
                        return videoPlaybackContext.videoPlaybackCoordinator.currentPlaybackSessionId
                    end

                    return nil
                end,
            }
        end,
        v5
    )
    local defaultLoadingImageComponent = if a1.loadingImage == nil then
        a1.defaultLoadingImageComponent
    else
        if a1.loadingImage ~= "" then nil else a1.defaultLoadingImageComponent
    local useEffect = React.useEffect
    local v7 = {
        u46,
        a1.playbackBehavior,
        a1.sduiContext,
        a1.videoAssetId,
        u71,
        u81,
        u14,
    }

    useEffect(
        function()
            -- Line: 133
            -- upvalues: u14 (val), a1 (val), SduiCoreSystem (upval), u46 (val), u71 (val), u81 (val)
            if not u14 then
                a1.sduiContext.dependencies.logger.reportError(
                    SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
                    {
                        propName = "videoAssetId",
                        message = "Missing videoAssetId for video player",
                        componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
                        value = a1.videoAssetId or "",
                    },
                    a1.sduiContext.appPage
                )
            end

            if not u46 then
                a1.sduiContext.dependencies.logger.reportError(
                    SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
                    {
                        propName = "playbackBehavior",
                        message = "Unsupported playbackBehavior for video player",
                        componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
                        value = a1.playbackBehavior,
                    },
                    a1.sduiContext.appPage
                )
            end

            if u71 == "" or u81 == "" then
                a1.sduiContext.dependencies.logger.reportError(
                    SduiCoreSystem.SduiErrors.SduiErrorType.InvalidProps,
                    {
                        propName = "analyticsData",
                        value = "",
                        message = "Missing source or sourceId for video player analytics",
                        componentType = SduiCoreSystem.SduiComponentType.VideoPlayer,
                    },
                    a1.sduiContext.appPage
                )
            end
        end,
        v7
    )

    if not u14 then
        return nil
    end

    local createElement = React.createElement
    local VideoPlayer = VideoUtils.VideoPlayer
    v7 = {video = u14}
    v7.accessContext = if not FFlagLuaAppHomeMomentVideoFallback then nil else a1.accessContext
    v7.trimStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.trimStartTime
    v7.trimEndTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.trimEndTime
    v7.musicAssetId = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.musicAssetId
    v7.musicStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.musicStartTime
    v7.thumbnail = a1.loadingImage
    v7.thumbnailComponentOverride = defaultLoadingImageComponent
    v7.shouldStartPlayback = exclusivePlaybackEnabled
    v7.muted = muted
    v7.looped = loop
    v7.disableActivation = disableControls
    v7.hideCenterPlayButton = disableControls
    v7.Size = UDim2.fromScale(1, 1)
    v7.ScaleType = scaleType
    v7.cornerRadius = a1.cornerRadius
    v7.onVideoLoaded = a1.onVideoLoaded
    v7.onVideoLooped = a1.onVideoLooped
    v7.onExclusiveVideoEnded = if not FFlagPromptsVideoSheetSupport then
        nil
    else
        if v2 == nil then nil else v2.onExclusiveVideoEnded
    v7.onVideoLoadFailed = if not FFlagPromptsVideoSheetSupport then
        nil
    else
        if v2 == nil then nil else v2.onExclusiveVideoLoadFailed
    v7.videoAnalyticsContext = v6

    return createElement(VideoPlayer, v7)
end

local function StandaloneSduiVideoPlayer(a1)
    -- Line: 219
    -- upvalues: u28 (val), VideoUtils (val), React (val), SduiVideoPlayer (val)
    -- types: a1: table
    local v1
    local videoAssetId = a1.videoAssetId
    local v2 = if videoAssetId == nil then
        nil
    else
        if videoAssetId ~= "" then
            if not string.find(videoAssetId, "://", 1, true) then
                ("rbxassetid://%*"):format(videoAssetId)
            else
                videoAssetId
        else
            nil
    local disableControls = if a1.disableControls ~= nil then a1.disableControls else true
    local playbackBehavior = a1.playbackBehavior
    local isPlaybackEnabledByClient = a1.isPlaybackEnabledByClient
    local v3 = if isPlaybackEnabledByClient == nil then
        (playbackBehavior or u28.PlayWhenReady) == u28.PlayWhenReady
    else
        isPlaybackEnabledByClient

    if a1.loadingImage == nil then
        v1 = a1.defaultLoadingImageComponent ~= nil
    else
        v1 = true

        if a1.loadingImage == "" then
            v1 = a1.defaultLoadingImageComponent ~= nil
        end
    end

    local v4, v5 = VideoUtils.useExclusiveVideoPlayback(v3 and v2 ~= nil, a1.sduiContext.appPage, v1, v2)
    local v6 = table.clone(a1)
    v6.exclusivePlaybackEnabled = v4
    v6.onExclusiveVideoEnded = if not disableControls then nil else v5
    v6.onExclusiveVideoLoadFailed = v5

    return React.createElement(SduiVideoPlayer, v6)
end

if FFlagPromptsVideoSheetSupport then
    return function(a1)
        -- Line: 241
        -- upvalues: React (val), StandaloneSduiVideoPlayer (val), SduiVideoPlayer (val)
        -- types: a1: table
        if a1.isPlaybackEnabledByClient == nil then
            return React.createElement(StandaloneSduiVideoPlayer, a1)
        end

        return React.createElement(SduiVideoPlayer, a1)
    end
end

return SduiVideoPlayer