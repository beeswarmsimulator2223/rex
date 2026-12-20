-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.MediaGalleryVideoItem
-- Decompile time: 9.09 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local useTokens = require(Parent.Foundation).Hooks.useTokens
local VideoUtils = require(Parent.VideoUtils)
local VideoPlaybackDetectionMethod = VideoUtils.VideoPlaybackDetectionMethod
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator
local VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector
local VideoPlayer = VideoUtils.VideoPlayer
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppGameTileSelectionVideoPlayback = require(Parent.SharedFlags).FFlagLuaAppGameTileSelectionVideoPlayback
local FFlagMediaGalleryVideoVisiblePercent = require(Parent.SharedFlags).FFlagMediaGalleryVideoVisiblePercent
local FFlagLuaAppEdpMomentVideo = require(Parent.SharedFlags).FFlagLuaAppEdpMomentVideo
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local getImageUri = require(MediaGallery.getImageUri)
local MediaGalleryConstants = require(MediaGallery.MediaGalleryConstants)
local FFlagLuaAppVideoLoadFailureFallback = require(Parent.SharedFlags).FFlagLuaAppVideoLoadFailureFallback
local FFlagFixNonVisibleEdpVideoPlayback = (require(Parent.SharedFlags)).FFlagFixNonVisibleEdpVideoPlayback

return React.memo(function(a1)
    -- Line: 79
    -- upvalues: useTokens (val), getImageUri (val), VideoPlaybackCoordinator (val), MediaGalleryConstants (val)
    -- upvalues: FFlagMediaGalleryVideoVisiblePercent (val), FFlagLuaAppMediaGalleryGamepadSupport (val), React (val)
    -- upvalues: VideoPlayer (val), FFlagLuaAppEdpMomentVideo (val), FFlagLuaAppVideoPlayerTrimAndMusic (val)
    -- upvalues: FFlagFixNonVisibleEdpVideoPlayback (val), FFlagLuaAppVideoLoadFailureFallback (val)
    -- upvalues: VideoPlaybackDetector (val), FFlagLuaAppGameTileSelectionVideoPlayback (val)
    -- upvalues: VideoPlaybackDetectionMethod (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = ("rbxassetid://%*"):format(a1.videoId)
    local v3 = getImageUri(a1.thumbnail or "")
    local videoPlaybackCoordinator = a1.videoPlaybackCoordinator

    if not videoPlaybackCoordinator then
        videoPlaybackCoordinator = VideoPlaybackCoordinator.default
    end

    local videoAnalytics = a1.videoAnalytics
    local u22 = true

    if a1.currentIndex ~= nil then
        u22 = a1.itemIndex == a1.currentIndex
    end

    local setIsVideoActive = a1.setIsVideoActive
    local cornerRadius = a1.cornerRadius or v1.Radius.Medium
    local isFullscreen = a1.isFullscreen
    local videoDwellTimeHundredthsSec = a1.videoDwellTimeHundredthsSec
        or MediaGalleryConstants.VIDEO_DWELL_TIME_HUNDREDTHS_SEC
    local v4 = videoDwellTimeHundredthsSec / 100
    local videoVisiblePercent = a1.videoVisiblePercent
        or (if not FFlagMediaGalleryVideoVisiblePercent then
            MediaGalleryConstants.VIDEO_VISIBLE_PERCENT
        else
            MediaGalleryConstants.VIDEO_PLAYBACK_VISIBLE_PERCENT)
    local v5 = if not isFullscreen then "" else "_fullscreen"
    local v6 = ("media_gallery_item_%*_video_%*%*"):format(a1.itemIndex or "0", a1.videoId or "0", v5)
    local toggleVideoPlaybackSignal = if not u22 then nil else a1.toggleVideoPlaybackSignal
    local toggleMuteSignal = if not u22 then nil else a1.toggleMuteSignal
    local onVideoEnded = if not u22 then nil else a1.onVideoEnded
    local onVideoProgressChanged = if not u22 then nil else a1.onVideoProgressChanged
    local onMutedChanged = if not u22 then nil else a1.onMutedChanged
    local onPlayingChanged = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not u22 then nil else a1.onPlayingChanged
    local onVideoReadyChanged = if not FFlagLuaAppMediaGalleryGamepadSupport then
        nil
    else
        if not u22 then nil else a1.onVideoReadyChanged
    local v7, v8 = React.useState(false)
    local v9 = React.useRef(nil)
    local v10 = {u22, setIsVideoActive}

    React.useEffect(
        function() -- Line: 119; upvalues: u22 (val), setIsVideoActive (val)
            if u22 and setIsVideoActive then
                setIsVideoActive(true)
                return function() -- Line: 122; upvalues: setIsVideoActive (upval)
                    setIsVideoActive(false)
                end
            end

            return nil
        end,
        v10
    )

    local useCallback = React.useCallback
    v10 = {
        a1.itemIndex,
        a1.onMediaResolved,
        videoAnalytics,
        videoPlaybackCoordinator.currentPlaybackSessionId,
    }
    local v11 = useCallback(
        function(a1_2, a2)
            -- Line: 130
            -- upvalues: videoAnalytics (val), a1 (val), videoPlaybackCoordinator (val)
            -- types: a1_2: number, a2: number
            if videoAnalytics then
                videoAnalytics.reportVideoLoad(a1.itemIndex, videoPlaybackCoordinator.currentPlaybackSessionId, a1_2, a2)
            end

            if a1.onMediaResolved then
                a1.onMediaResolved(true)
            end
        end,
        v10
    )
    local useCallback_2 = React.useCallback
    local v12 = {a1.itemIndex, videoAnalytics, videoPlaybackCoordinator.currentPlaybackSessionId}
    local v13 = useCallback_2(
        function(a1_2)
            -- Line: 152
            -- upvalues: videoAnalytics (val), a1 (val), videoPlaybackCoordinator (val)
            -- types: a1_2: boolean
            if videoAnalytics and videoAnalytics.reportVideoMute then
                videoAnalytics.reportVideoMute(a1.itemIndex, videoPlaybackCoordinator.currentPlaybackSessionId, a1_2)
            end
        end,
        v12
    )
    local createElement = React.createElement
    local v14 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = a1.Size,
        ZIndex = a1.ZIndex,
        ref = v9,
    }
    local v15 = {}
    local createElement_2 = React.createElement
    local v16 = {showMuteButton = true, video = v2}
    v16.accessContext = if not FFlagLuaAppEdpMomentVideo then nil else a1.videoAccessContext
    v16.trimStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.trimStartTime
    v16.trimEndTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.trimEndTime
    v16.musicAssetId = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.musicAssetId
    v16.musicStartTime = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.musicStartTime
    v16.thumbnail = v3
    v16.shouldStartPlayback = if not FFlagFixNonVisibleEdpVideoPlayback then
        v7
    else
        v7 and u22 and not a1.isMediaGalleryOccluded
    v16.muted = if a1.muted == nil then true else a1.muted
    v16.looped = if a1.looped == nil then false else a1.looped
    v16.Size = UDim2.fromScale(1, 1)
    v16.cornerRadius = cornerRadius
    v16.onMuteButtonActivated = v13
    v16.showPlayButton = if a1.showPlayButton == nil then isFullscreen else a1.showPlayButton
    v16.showProgressBar = if a1.showProgressBar == nil then isFullscreen else a1.showProgressBar
    v16.videoAnalyticsContext = a1.videoAnalyticsContext
    v16.onVideoLoaded = v11
    v16.onVideoProgressChanged = onVideoProgressChanged
    v16.onVideoEnded = onVideoEnded
    v16.onVideoLoadFailed = if not FFlagLuaAppVideoLoadFailureFallback then
        nil
    else
        if not u22 then nil else if a1.isMediaGalleryOccluded then nil else a1.onVideoLoadFailed
    v16.toggleVideoPlaybackSignal = toggleVideoPlaybackSignal
    v16.toggleMuteSignal = toggleMuteSignal
    v16.onMutedChanged = onMutedChanged
    v16.onPlayingChanged = onPlayingChanged
    v16.onVideoLoadedChanged = onVideoReadyChanged
    v15.VideoPlayer = createElement_2(VideoPlayer, v16)
    local createElement_3 = React.createElement
    v16 = {
        isVideoEligible = true,
        videoKey = v6,
        itemIndex = a1.itemIndex,
        itemFrameRef = v9,
        isItemOccluded = a1.isMediaGalleryOccluded,
    }
    v16.playbackDetectionMethod = if not FFlagLuaAppGameTileSelectionVideoPlayback then
        nil
    else
        if not (if a1.autoplay == nil then true else a1.autoplay) then
            nil
        else
            VideoPlaybackDetectionMethod.Viewport
    v16.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then
        if a1.autoplay == nil then true else a1.autoplay
    else
        nil
    v16.videoPlaybackCoordinator = videoPlaybackCoordinator
    v16.onPlaybackChange = v8
    v16.videoDwellTimeInSec = v4
    v16.videoVisiblePercent = videoVisiblePercent
    v16.videoAnalytics = videoAnalytics
    v15.VideoPlaybackDetector = createElement_3(VideoPlaybackDetector, v16)
    v15.ItemOverlay = if not a1.overlay then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 5, Size = UDim2.fromScale(1, 1)},
            {Overlay = a1.overlay}
        )
    v15.Attribution = if not FFlagLuaAppEdpMomentVideo or not a1.attributionComponent then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 6, Size = UDim2.fromScale(1, 1)},
            {AttributionContent = a1.attributionComponent}
        )

    return createElement("Frame", v14, v15)
end)