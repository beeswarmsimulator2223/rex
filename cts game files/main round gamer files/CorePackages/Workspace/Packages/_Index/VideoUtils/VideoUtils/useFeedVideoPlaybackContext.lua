-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.useFeedVideoPlaybackContext
-- Decompile time: 14.53 ms

local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local FeedVideoPlaybackContext = require(script.Parent.FeedVideoPlaybackContext)
local VideoPlaybackCoordinator = require(script.Parent.VideoPlaybackCoordinator)

require(script.Parent.VideoPlaybackDetectionMethod)
require(script.Parent.ViewportVideoAutoplayController)

local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FFlagLuaAppVideoAutoplayPause = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayPause
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    require(Parent.RobloxAppNavigation).useIsRouteOnScreen

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 33
    -- upvalues: FFlagEnableOnScreenAPIIntegration (val), useIsRouteOnScreen (val), useNavigationFocus (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val), Responsive (val), React (val)
    -- upvalues: FFlagLuaAppVideoAutoplayPause (val), FeedVideoPlaybackContext (val)
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppVideoAutoplayFeedElection (val)
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val), FFlagPromptsVideoSheetSupport (val)
    -- upvalues: VideoPlaybackCoordinator (val), VideoEndReason (val), AppLifecycleObserverService (val)
    -- upvalues: ExperienceService (val)
    -- types: a1: boolean?, a2: boolean?, a5: boolean?, a6: boolean?
    local v1, v2, v3
    local u10 = if not FFlagEnableOnScreenAPIIntegration then
        useNavigationFocus()
    else
        useIsRouteOnScreen()
    local u19 = if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
        nil
    else
        Responsive.usePreferredInput() == Responsive.Input.Touch
    local v4 = nil
    local u30 = nil

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        local v5
        v1, v5 = React.useState(false)
        v4 = v1
        u30 = v5
    end

    v1 = if not FFlagLuaAppVideoAutoplayPause then nil else if a5 ~= true then nil else true
    local u48 = if not FFlagLuaAppVideoAutoplayPause then
        not u10
    else
        if not v1 then not u10 else false
    local u56 = FFlagLuaAppSuppressVideoDetectorDuringScroll

    if u56 then
        u56 = v4 == true
    end

    local v6 = {
        if not FFlagLuaAppOneByTwoHoverIdleAutoplay then a1 else a3,
        if not FFlagLuaAppVideoAutoplayFeedElection then nil else a2,
        if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a4,
    }
    local u124 = React.useMemo(
        function()
            -- Line: 60
            -- upvalues: FeedVideoPlaybackContext (upval), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), a1 (val)
            -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (upval), a2 (val), a3 (val)
            -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (upval), a4 (val)
            return FeedVideoPlaybackContext.new(if not FFlagLuaAppOneByTwoHoverIdleAutoplay then a1 else nil, if not FFlagLuaAppVideoAutoplayFeedElection then nil else a2, if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else a3, if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a4)
        end,
        v6
    )
    local v7 = {u124, u48, if not FFlagLuaAppSuppressVideoDetectorDuringScroll then nil else u56}
    local u149 = React.useMemo(
        function()
            -- Line: 76
            -- upvalues: u48 (val), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), u56 (val), u124 (val)
            -- upvalues: FeedVideoPlaybackContext (upval)
            if u48 then
                return (setmetatable(
                    {
                        videoPlaybackCoordinator = u124.videoPlaybackCoordinator,
                        viewportVideoAutoplayController = u124.viewportVideoAutoplayController,
                        disablePlayback = if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
                            true
                        else
                            if u48 then true else nil,
                        disableDetectors = if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
                            nil
                        else
                            if not u56 then nil else true,
                    },
                    FeedVideoPlaybackContext
                ))
            end

            if FFlagLuaAppSuppressVideoDetectorDuringScroll and u56 then
                local v1 = {
                    videoPlaybackCoordinator = u124.videoPlaybackCoordinator,
                    viewportVideoAutoplayController = u124.viewportVideoAutoplayController,
                }
                v1.disablePlayback = if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
                    true
                else
                    if u48 then true else nil
                v1.disableDetectors = if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
                    nil
                else
                    if not u56 then nil else true

                return (setmetatable(v1, FeedVideoPlaybackContext))
            end

            return u124
        end,
        v7
    )

    if FFlagLuaAppVideoAutoplayPause then
        local u179 = true

        if a6 ~= true then
            u179 = false

            if v1 == true then
                u179 = not u10
            end
        end

        local u186 = if not FFlagPromptsVideoSheetSupport then nil else React.useRef(u179)

        if FFlagPromptsVideoSheetSupport and u186 then
            u186.current = u179
        end

        local useEffect = React.useEffect
        v3 = {u124.viewportVideoAutoplayController, u179}

        useEffect(
            function()
                -- Line: 108
                -- upvalues: u124 (val), FFlagPromptsVideoSheetSupport (upval), u179 (val)
                -- upvalues: VideoPlaybackCoordinator (upval)
                local viewportVideoAutoplayController = u124.viewportVideoAutoplayController

                if viewportVideoAutoplayController then
                    viewportVideoAutoplayController:setPaused(if not FFlagPromptsVideoSheetSupport then u179 else u179 or VideoPlaybackCoordinator.isExclusiveHeld())
                end
            end,
            v3
        )

        if FFlagPromptsVideoSheetSupport then
            v3 = {u124}
            React.useEffect(
                function()
                    -- Line: 119
                    -- upvalues: u124 (val), u186 (val), VideoPlaybackCoordinator (upval), VideoEndReason (upval)
                    local viewportVideoAutoplayController = u124.viewportVideoAutoplayController
                    local u2 = u186

                    return VideoPlaybackCoordinator.registerFeedPauseHandler(function(a1)
                        -- Line: 122
                        -- upvalues: u2 (val), viewportVideoAutoplayController (val), u124 (upval)
                        -- upvalues: VideoEndReason (upval)
                        -- types: a1: boolean
                        local v1 = u2.current or a1

                        if viewportVideoAutoplayController then
                            viewportVideoAutoplayController:setPaused(v1)
                            return
                        end

                        if v1 then
                            u124.videoPlaybackCoordinator:reset(VideoEndReason.OverlayTakeover)
                        end
                    end)
                end,
                v3
            )
        end
    end

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        local useEffect_3 = React.useEffect
        v2 = {u124.viewportVideoAutoplayController, u10}

        useEffect_3(
            function() -- Line: 135; upvalues: u124 (val), u10 (val)
                local viewportVideoAutoplayController = u124.viewportVideoAutoplayController

                if u10
                    and viewportVideoAutoplayController
                    and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
                    viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
                end
            end,
            v2
        )
    end

    local useCallback = React.useCallback
    v2 = {
        u149.viewportVideoAutoplayController,
        if not FFlagLuaAppSuppressVideoDetectorDuringScroll then nil else u19,
    }
    v6 = useCallback(
        function()
            -- Line: 144
            -- upvalues: u149 (val), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), u19 (val), u30 (ref)
            if u149.viewportVideoAutoplayController then
                if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                    u149.viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(u19 == true)
                end

                u149.viewportVideoAutoplayController:onScrollStart()
            end

            if FFlagLuaAppSuppressVideoDetectorDuringScroll and u19 and u30 then
                u30(true)
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v8 = {u149.viewportVideoAutoplayController}
    v7 = useCallback_2(
        function(a1)
            -- Line: 164
            -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), u30 (ref), u149 (val)
            -- types: a1: number
            if FFlagLuaAppSuppressVideoDetectorDuringScroll and u30 then
                u30(false)
            end

            if u149.viewportVideoAutoplayController then
                u149.viewportVideoAutoplayController:onScrollSettled("Y", a1, nil)
            end
        end,
        v8
    )

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        local useEffect_4 = React.useEffect
        v3 = {u149.viewportVideoAutoplayController, u19}

        useEffect_4(
            function()
                -- Line: 174
                -- upvalues: u149 (val), u19 (val), AppLifecycleObserverService (upval), VideoEndReason (upval)
                -- upvalues: ExperienceService (upval)
                local viewportVideoAutoplayController = u149.viewportVideoAutoplayController

                if viewportVideoAutoplayController and u19 then
                    local u8 = AppLifecycleObserverService.OnHide:Connect(function()
                        -- Line: 180
                        -- upvalues: viewportVideoAutoplayController (val), VideoEndReason (upval)
                        viewportVideoAutoplayController:reset(VideoEndReason.AppBackgrounded)
                    end)
                    local u13 = ExperienceService:RegisterForExperienceJoin(function()
                        -- Line: 183
                        -- upvalues: viewportVideoAutoplayController (val), VideoEndReason (upval)
                        viewportVideoAutoplayController:reset(VideoEndReason.ExperienceLaunched)
                    end)

                    return function() -- Line: 187; upvalues: u8 (val), u13 (val)
                        u8:Disconnect()
                        u13:Disconnect()
                    end
                end
            end,
            v3
        )
    end

    return u149, v6, v7
end