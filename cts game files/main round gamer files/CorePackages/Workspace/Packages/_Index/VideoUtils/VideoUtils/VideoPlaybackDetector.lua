-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoPlaybackDetector
-- Decompile time: 16.49 ms

local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent

require(Parent.AppCommonLib)

local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useLastInput = Responsive.useLastInput
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay

require(VideoUtils.Analytics.VideoAnalyticsTypes)

local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local VideoPlaybackCoordinator = require(VideoUtils.VideoPlaybackCoordinator)
local VideoHoverPlaybackDetector = require(VideoUtils.VideoHoverPlaybackDetector)
local VideoPlaybackDetectionMethod = require(VideoUtils.VideoPlaybackDetectionMethod)
local VideoSelectionPlaybackDetector = require(VideoUtils.VideoSelectionPlaybackDetector)
local VideoViewportPlaybackDetector = require(VideoUtils.VideoViewportPlaybackDetector)

require(VideoUtils.ViewportVideoAutoplayController)

local FFlagLuaAppEdpMediaGalleryVideoPreview = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryVideoPreview
local FFlagLuaAppGameTileSelectionVideoPlayback = require(Parent.SharedFlags).FFlagLuaAppGameTileSelectionVideoPlayback
local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = (require(Parent.SharedFlags)).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll

return function(a1)
    -- Line: 59
    -- upvalues: VideoPlaybackCoordinator (val), React (val), FFlagLuaAppEdpMediaGalleryVideoPreview (val)
    -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (val), useLastInput (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), AppLifecycleObserverService (val)
    -- upvalues: VideoEndReason (val), ExperienceService (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: VideoPlaybackDetectionMethod (val), VideoViewportPlaybackDetector (val)
    -- upvalues: VideoHoverPlaybackDetector (val), VideoSelectionPlaybackDetector (val), Responsive (val)
    -- types: a1: table
    local suppressDetectorsDuringScroll
    local videoPlaybackCoordinator = a1.videoPlaybackCoordinator

    if not videoPlaybackCoordinator then
        videoPlaybackCoordinator = VideoPlaybackCoordinator.default
    end

    local u7, u8 = React.useState(false)
    local v1 = if FFlagLuaAppEdpMediaGalleryVideoPreview then
        nil
    else
        if not FFlagLuaAppGameTileSelectionVideoPlayback then useLastInput() else nil
    local useCallback = React.useCallback
    local v2 = {
        a1.videoKey,
        a1.itemIndex,
        a1.videoAnalytics,
        a1.isVideoEligible,
        a1.onVideoIneligible,
        a1.onPlaybackCandidate,
        a1.videoDwellTimeInSec,
        videoPlaybackCoordinator,
    }
    local v3 = useCallback(
        function(a1_2) -- Line: 70; upvalues: a1 (val), videoPlaybackCoordinator (val); types: a1_2: boolean
            if a1.onPlaybackCandidate then
                a1.onPlaybackCandidate()
            end

            if a1.isVideoEligible then
                videoPlaybackCoordinator:requestPlayback(a1.videoKey, a1_2, a1.videoDwellTimeInSec, a1.itemIndex, a1.videoAnalytics)
                return
            end

            if a1.onVideoIneligible then
                a1.onVideoIneligible(videoPlaybackCoordinator.currentPlaybackSessionId)
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.videoKey, a1.itemIndex, a1.videoAnalytics, videoPlaybackCoordinator}
    local u41 = useCallback_2(
        function(a1_2) -- Line: 100; upvalues: videoPlaybackCoordinator (val), a1 (val); types: a1_2: string
            videoPlaybackCoordinator:cancelPlayback(a1.videoKey, a1_2, a1.itemIndex, a1.videoAnalytics)
        end,
        v4
    )

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        suppressDetectorsDuringScroll = false

        if a1.viewportVideoAutoplayController ~= nil then
            suppressDetectorsDuringScroll = a1.viewportVideoAutoplayController.suppressDetectorsDuringScroll
        end
    elseif not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        suppressDetectorsDuringScroll = nil
    else
        suppressDetectorsDuringScroll = false

        if a1.viewportVideoAutoplayController ~= nil then
            suppressDetectorsDuringScroll = a1.viewportVideoAutoplayController.suppressDetectorsDuringScroll
        end
    end

    React.useEffect(
        function()
            -- Line: 119
            -- upvalues: a1 (val), u7 (val), u8 (val), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval)
            -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval), suppressDetectorsDuringScroll (val)
            -- upvalues: videoPlaybackCoordinator (val)
            local function checkAndUpdateState(a1_2)
                -- Line: 120
                -- upvalues: a1 (upval), u7 (upval), u8 (upval)
                -- types: a1_2: string?
                local v1 = a1_2 == a1.videoKey

                if v1 ~= u7 then
                    a1.onPlaybackChange(v1)
                    u8(v1)
                end
            end

            if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                if suppressDetectorsDuringScroll
                    and videoPlaybackCoordinator.playingVideoKey ~= a1.videoKey then
                    a1.onPlaybackChange(false)
                end
            elseif FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
                and suppressDetectorsDuringScroll
                and videoPlaybackCoordinator.playingVideoKey ~= a1.videoKey then
                a1.onPlaybackChange(false)
            end

            local v1 = videoPlaybackCoordinator.playingVideoKey == a1.videoKey

            if v1 ~= u7 then
                a1.onPlaybackChange(v1)
                u8(v1)
            end

            local u32 = videoPlaybackCoordinator.changed:connect(function(a1_2)
                -- Line: 139
                -- upvalues: a1 (upval), u7 (upval), u8 (upval)
                local v1 = a1_2 == a1.videoKey

                if v1 ~= u7 then
                    a1.onPlaybackChange(v1)
                    u8(v1)
                end
            end)

            return function() -- Line: 143; upvalues: u32 (ref)
                if u32 ~= nil then
                    u32:disconnect()

                    u32 = nil
                end
            end
        end,
        {
            a1.videoKey,
            a1.onPlaybackChange,
            videoPlaybackCoordinator,
            u7,
            if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                suppressDetectorsDuringScroll
            else
                if not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
                    nil
                else
                    suppressDetectorsDuringScroll,
        }
    )

    local useEffect_2 = React.useEffect
    local v5 = {u41, a1.viewportVideoAutoplayController, a1.itemFrameRef}

    useEffect_2(
        function()
            -- Line: 163
            -- upvalues: a1 (val), AppLifecycleObserverService (upval), VideoEndReason (upval), u41 (val)
            -- upvalues: ExperienceService (upval), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval)
            -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval)
            local viewportVideoAutoplayController = a1.viewportVideoAutoplayController
            local current = a1.itemFrameRef.current
            local u10 = AppLifecycleObserverService.OnHide:Connect(function()
                -- Line: 168
                -- upvalues: viewportVideoAutoplayController (val), VideoEndReason (upval), u41 (upval)
                if viewportVideoAutoplayController then
                    viewportVideoAutoplayController:reset(VideoEndReason.AppBackgrounded)
                    return
                end

                u41(VideoEndReason.AppBackgrounded)
            end)
            local u15 = ExperienceService:RegisterForExperienceJoin(function()
                -- Line: 178
                -- upvalues: viewportVideoAutoplayController (val), VideoEndReason (upval), u41 (upval)
                if viewportVideoAutoplayController then
                    viewportVideoAutoplayController:reset(VideoEndReason.ExperienceLaunched)
                    return
                end

                u41(VideoEndReason.ExperienceLaunched)
            end)

            return function()
                -- Line: 187
                -- upvalues: viewportVideoAutoplayController (val), current (val)
                -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (upval)
                -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval), VideoEndReason (upval)
                -- upvalues: u41 (upval), u15 (ref), u10 (ref)
                if not viewportVideoAutoplayController or not current then
                    u41(VideoEndReason.Unmounted)
                elseif not (if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                    viewportVideoAutoplayController.suppressDetectorsDuringScroll
                        and viewportVideoAutoplayController.isScrolling
                else
                    FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
                        and viewportVideoAutoplayController.suppressDetectorsDuringScroll
                            and viewportVideoAutoplayController.isScrolling) then
                    viewportVideoAutoplayController:resetIfActiveInstance(current, VideoEndReason.Unmounted)
                end

                if u15 then
                    u15:Disconnect()

                    u15 = nil
                end

                if u10 then
                    u10:Disconnect()

                    u10 = nil
                end
            end
        end,
        v5
    )

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Hover then
            if a1.viewportVideoAutoplayController ~= nil
                and a1.viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
                return React.createElement(
                    VideoViewportPlaybackDetector,
                    {
                        videoKey = a1.videoKey,
                        videoPlaybackCoordinator = videoPlaybackCoordinator,
                        requestVideoPlayback = v3,
                        cancelVideoPlayback = u41,
                        itemFrameRef = a1.itemFrameRef,
                        isItemOccluded = a1.isItemOccluded,
                        videoVisiblePercent = a1.videoVisiblePercent,
                        viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
                        hasVideoPlaybackUserIntent = a1.hasVideoPlaybackUserIntent,
                    }
                )
            end

            return React.createElement(
                VideoHoverPlaybackDetector,
                {
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    isHovered = a1.isHovered,
                }
            )
        end

        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Viewport then
            return React.createElement(
                VideoViewportPlaybackDetector,
                {
                    videoKey = a1.videoKey,
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    itemFrameRef = a1.itemFrameRef,
                    isItemOccluded = a1.isItemOccluded,
                    videoVisiblePercent = a1.videoVisiblePercent,
                    viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
                }
            )
        end

        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Selection then
            return React.createElement(
                VideoSelectionPlaybackDetector,
                {
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    isSelected = a1.isSelected,
                }
            )
        end

        if FFlagLuaAppEdpMediaGalleryVideoPreview and a1.autoplay then
            return React.createElement(
                VideoViewportPlaybackDetector,
                {
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    itemFrameRef = a1.itemFrameRef,
                    isItemOccluded = a1.isItemOccluded,
                    videoVisiblePercent = a1.videoVisiblePercent,
                    viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
                }
            )
        end

        if v1 == Responsive.Input.Touch then
            return React.createElement(
                VideoViewportPlaybackDetector,
                {
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    itemFrameRef = a1.itemFrameRef,
                    isItemOccluded = a1.isItemOccluded,
                    videoVisiblePercent = a1.videoVisiblePercent,
                    viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
                }
            )
        end

        return nil
    end

    if FFlagLuaAppGameTileSelectionVideoPlayback then
        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Hover then
            return React.createElement(
                VideoHoverPlaybackDetector,
                {
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    isHovered = a1.isHovered,
                }
            )
        end

        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Viewport then
            return React.createElement(
                VideoViewportPlaybackDetector,
                {
                    videoPlaybackCoordinator = videoPlaybackCoordinator,
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    itemFrameRef = a1.itemFrameRef,
                    isItemOccluded = a1.isItemOccluded,
                    videoVisiblePercent = a1.videoVisiblePercent,
                    viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
                }
            )
        end

        if a1.playbackDetectionMethod == VideoPlaybackDetectionMethod.Selection then
            return React.createElement(
                VideoSelectionPlaybackDetector,
                {
                    requestVideoPlayback = v3,
                    cancelVideoPlayback = u41,
                    isSelected = a1.isSelected,
                }
            )
        end

        return nil
    end

    if a1.isHoverSupported then
        return React.createElement(
            VideoHoverPlaybackDetector,
            {
                videoPlaybackCoordinator = videoPlaybackCoordinator,
                requestVideoPlayback = v3,
                cancelVideoPlayback = u41,
                isHovered = a1.isHovered,
            }
        )
    end

    if FFlagLuaAppEdpMediaGalleryVideoPreview and a1.autoplay then
        return React.createElement(
            VideoViewportPlaybackDetector,
            {
                videoPlaybackCoordinator = videoPlaybackCoordinator,
                requestVideoPlayback = v3,
                cancelVideoPlayback = u41,
                itemFrameRef = a1.itemFrameRef,
                isItemOccluded = a1.isItemOccluded,
                videoVisiblePercent = a1.videoVisiblePercent,
                viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
            }
        )
    end

    if v1 == Responsive.Input.Touch then
        return React.createElement(
            VideoViewportPlaybackDetector,
            {
                videoPlaybackCoordinator = videoPlaybackCoordinator,
                requestVideoPlayback = v3,
                cancelVideoPlayback = u41,
                itemFrameRef = a1.itemFrameRef,
                isItemOccluded = a1.isItemOccluded,
                videoVisiblePercent = a1.videoVisiblePercent,
                viewportVideoAutoplayController = a1.viewportVideoAutoplayController,
            }
        )
    end

    return nil
end