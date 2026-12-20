-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiVideoThumbnail
-- Decompile time: 17.20 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VideoUtils = require(Parent.VideoUtils)
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagLuaAppSduiFullBleedHero = require(Parent.SharedFlags).FFlagLuaAppSduiFullBleedHero
local useTokens = Foundation.Hooks.useTokens
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local getPlaybackDetectionMethod = VideoUtils.getPlaybackDetectionMethod
local VideoPlaybackDetectionMethod = VideoUtils.VideoPlaybackDetectionMethod
local useTagAsViewportAutoplayCandidate = VideoUtils.useTagAsViewportAutoplayCandidate
local u47 = Signals.createSignal(false)

return function(a1)
    -- Line: 54
    -- upvalues: useTokens (val), React (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: useTagAsViewportAutoplayCandidate (val), SduiCoreSystem (val), FFlagLuaAppSduiFullBleedHero (val)
    -- upvalues: Responsive (val), getPlaybackDetectionMethod (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), SignalsReact (val), u47 (val)
    -- upvalues: getSduiComponentWrapper (val), VideoUtils (val), VideoPlaybackDetectionMethod (val)
    -- types: a1: table
    local u134, v1, v2, v3
    local v4 = useTokens()
    local cornerRadius = a1.cornerRadius or v4.Radius.Medium
    local v5 = React.useRef(nil)
    local v6 = a1.playbackCandidateRef or v5

    if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        useTagAsViewportAutoplayCandidate(v6, if not a1.videoPlayer then nil else a1.videoPlaybackContext, a1.videoPlayer ~= nil, nil)
    end

    local current_2 = ("SduiVideoThumbnail_%*"):format((SduiCoreSystem.useUidRefString()).current)

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        current_2 = React.useRef(current_2).current
    end

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        local videoPlaybackContext_2 = if not a1.videoPlayer then nil else a1.videoPlaybackContext
        v1 = a1.videoPlayer ~= nil

        if not a1.videoPlayer then
            v2 = nil
        else
            v2 = {videoKey = current_2}
            v2.isUserIntentModeAutoplayCandidate = if not FFlagLuaAppSduiFullBleedHero then
                false
            else
                a1.isUserIntentModeAutoplayCandidate == true
        end

        useTagAsViewportAutoplayCandidate(v6, videoPlaybackContext_2, v1, nil, nil, nil, nil, v2)
    end

    local v7 = Responsive.usePreferredInput()
    local v8 = getPlaybackDetectionMethod(v7, v7 == Responsive.Input.Pointer)
    v1, u134 = React.useState(false)
    local v9 = React.useCallback(
        function(a1) -- Line: 103; upvalues: u134 (val); types: a1: boolean
            u134(a1)
        end,
        {}
    )
    local videoPlaybackCoordinator = if not a1.videoPlaybackContext then
        nil
    else
        a1.videoPlaybackContext.videoPlaybackCoordinator
    local useCallback_2 = React.useCallback
    local v10 = {a1.videoAnalytics, videoPlaybackCoordinator}
    local v11 = useCallback_2(
        function(a1_2, a2)
            -- Line: 111
            -- upvalues: videoPlaybackCoordinator (val), a1 (val)
            -- types: a1_2: number, a2: number
            if videoPlaybackCoordinator and a1.videoAnalytics then
                a1.videoAnalytics.reportVideoLoad(nil, videoPlaybackCoordinator.currentPlaybackSessionId, a1_2, a2)
            end
        end,
        v10
    )
    local useCallback_3 = React.useCallback
    local v12 = {a1.videoAnalytics, videoPlaybackCoordinator}
    v2 = useCallback_3(
        function() -- Line: 122; upvalues: videoPlaybackCoordinator (val), a1 (val)
            if videoPlaybackCoordinator
                and a1.videoAnalytics
                and a1.videoAnalytics.reportVideoLoop then
                a1.videoAnalytics.reportVideoLoop(nil, videoPlaybackCoordinator.currentPlaybackSessionId)
            end
        end,
        v12
    )
    local viewportVideoAutoplayController = if not a1.videoPlaybackContext then
        nil
    else
        a1.videoPlaybackContext.viewportVideoAutoplayController
    v12 = false

    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        v12 = SignalsReact.useSignalState((if not viewportVideoAutoplayController then nil else viewportVideoAutoplayController.getDetectorsUnmounted) or u47)
    end

    local imageComponent = if not a1.videoPlayer then
        a1.imageComponent
    else
        React.createElement(
            getSduiComponentWrapper(a1.videoPlayer),
            {
                debugName = "SduiVideoThumbnail.VideoPlayer",
                componentConfig = a1.videoPlayer,
                sduiContext = a1.sduiContext,
                extraLocalProps = {
                    defaultLoadingImageComponent = a1.imageComponent,
                    isPlaybackEnabledByClient = v1,
                    cornerRadius = cornerRadius,
                    onVideoLoaded = v11,
                    onVideoLooped = v2,
                },
            }
        )
    local createElement_2 = React.createElement
    local v13 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ref = if not a1.playbackCandidateRef then v5 else nil,
        Size = UDim2.fromScale(1, 1),
    }
    local v14 = {MediaContent = imageComponent}

    if not a1.videoPlayer then
        v3 = nil
    else
        local VideoPlaybackDetector, createElement_3, v15, v16

        if not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
            createElement_3 = React.createElement
            VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector
            v15 = {
                videoKey = current_2,
                itemFrameRef = v6,
                playbackDetectionMethod = v8,
                isHoverSupported = v16,
                isHovered = a1.isHovered,
                isSelected = a1.isSelected,
            }
            v15.hasVideoPlaybackUserIntent = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
                nil
            else
                if v8 ~= VideoPlaybackDetectionMethod.Hover then nil else a1.isHovered
            v15.autoplay = v7 == Responsive.Input.Touch
            v15.videoPlaybackCoordinator = if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.videoPlaybackCoordinator
            v15.onPlaybackChange = v9
            v15.videoAnalytics = a1.videoAnalytics
            v15.videoDwellTimeInSec = a1.videoDwellTimeInSec
            v15.videoVisiblePercent = a1.videoVisiblePercent
            v15.isVideoEligible = a1.isVideoEligible
            v15.onVideoIneligible = a1.onVideoIneligible
            v15.onPlaybackCandidate = a1.onPlaybackCandidate
            v15.viewportVideoAutoplayController = viewportVideoAutoplayController
            v3 = createElement_3(VideoPlaybackDetector, v15)
        elseif v12 then
            v3 = nil
        else
            createElement_3 = React.createElement
            VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector
            v15 = {
                videoKey = current_2,
                itemFrameRef = v6,
                playbackDetectionMethod = v8,
                isHoverSupported = v16,
                isHovered = a1.isHovered,
                isSelected = a1.isSelected,
            }
            v15.hasVideoPlaybackUserIntent = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
                nil
            else
                if v8 ~= VideoPlaybackDetectionMethod.Hover then nil else a1.isHovered
            v15.autoplay = v7 == Responsive.Input.Touch
            v15.videoPlaybackCoordinator = if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.videoPlaybackCoordinator
            v15.onPlaybackChange = v9
            v15.videoAnalytics = a1.videoAnalytics
            v15.videoDwellTimeInSec = a1.videoDwellTimeInSec
            v15.videoVisiblePercent = a1.videoVisiblePercent
            v15.isVideoEligible = a1.isVideoEligible
            v15.onVideoIneligible = a1.onVideoIneligible
            v15.onPlaybackCandidate = a1.onPlaybackCandidate
            v15.viewportVideoAutoplayController = viewportVideoAutoplayController
            v3 = createElement_3(VideoPlaybackDetector, v15)
        end
    end

    v14.PlaybackDetector = v3

    return createElement_2("Frame", v13, v14)
end