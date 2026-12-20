-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoViewportPlaybackDetector
-- Decompile time: 21.63 ms

local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason

require(VideoUtils.VideoPlaybackCoordinator)
require(VideoUtils.ViewportVideoAutoplayController)

local useTargetedWinner = require(VideoUtils.useTargetedWinner)
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FIntVideoPlaybackDetectorScanDebounceInMilliseconds = require(Parent.SharedFlags).FIntVideoPlaybackDetectorScanDebounceInMilliseconds
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local FFlagLuaAppVideoViewportTargetedWinnerSubscription = require(Parent.SharedFlags).FFlagLuaAppVideoViewportTargetedWinnerSubscription
local u89 = Signals.createSignal({
    shouldUseDwell = true,
    isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else false,
})
local u92 = FIntVideoPlaybackDetectorScanDebounceInMilliseconds / 1000

return function(a1)
    -- Line: 68
    -- upvalues: FFlagEnableOnScreenAPIIntegration (val), useIsRouteOnScreen (val), useNavigationFocus (val)
    -- upvalues: useSelector (val), React (val), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- upvalues: FFlagLuaAppVideoViewportTargetedWinnerSubscription (val), useTargetedWinner (val), SignalsReact (val)
    -- upvalues: u89 (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppEdpMediaGalleryFullScreen (val)
    -- upvalues: VideoEndReason (val), AppLifecycleObserverService (val), ExperienceService (val), u92 (val)
    -- types: a1: table
    local u33, v1
    local u5 = if not FFlagEnableOnScreenAPIIntegration then useNavigationFocus() else useIsRouteOnScreen()
    local u8 = useSelector(function(a1) -- Line: 71
        return a1.ScreenSize
    end)
    local u11 = useSelector(function(a1) -- Line: 75
        return a1.TopBar.topBarHeight
    end)
    local u14 = useSelector(function(a1) -- Line: 79
        return a1.GlobalGuiInset
    end)
    local v2 = {u11, u8, u14}
    local u22 = React.useMemo(
        function() -- Line: 83; upvalues: u11 (val), u8 (val), u14 (val)
            return {
                min = Vector2.new(0, u11),
                max = Vector2.new(u8.X, u8.Y - u14.bottom),
            }
        end,
        v2
    )

    if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        u33 = nil
    else
        u33 = false

        if a1.viewportVideoAutoplayController ~= nil then
            u33 = (a1.viewportVideoAutoplayController:getAdsPlaybackCoordinator())
                == a1.videoPlaybackCoordinator
        end
    end

    if FFlagLuaAppVideoViewportTargetedWinnerSubscription then
        useTargetedWinner(a1, u5, u33)
    end

    local u69 = SignalsReact.useSignalState(if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback or not a1.viewportVideoAutoplayController or FFlagLuaAppVideoViewportTargetedWinnerSubscription then if not a1.viewportVideoAutoplayController then u89 else if FFlagLuaAppVideoViewportTargetedWinnerSubscription then u89 else a1.viewportVideoAutoplayController.getWinnerState else a1.viewportVideoAutoplayController:getWinnerStateForCoordinator(a1.videoPlaybackCoordinator))

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        local useEffect = React.useEffect
        v1 = {
            a1.viewportVideoAutoplayController,
            a1.itemFrameRef,
            a1.hasVideoPlaybackUserIntent,
        }

        useEffect(
            function() -- Line: 112; upvalues: a1 (val)
                local viewportVideoAutoplayController = a1.viewportVideoAutoplayController
                local current = a1.itemFrameRef.current

                if viewportVideoAutoplayController
                    and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
                    and current then
                    viewportVideoAutoplayController:setCandidateUserIntent(current, a1.hasVideoPlaybackUserIntent == true)
                    return function() -- Line: 121; upvalues: viewportVideoAutoplayController (val), current (val)
                        viewportVideoAutoplayController:setCandidateUserIntent(current, false)
                    end
                end
            end,
            v1
        )
    end

    local useEffect_2 = React.useEffect
    v1 = {}
    local viewportVideoAutoplayController_2 = a1.viewportVideoAutoplayController
    local itemFrameRef = a1.itemFrameRef
    local requestVideoPlayback = a1.requestVideoPlayback
    local cancelVideoPlayback = a1.cancelVideoPlayback
    local videoPlaybackCoordinator_2 = a1.videoPlaybackCoordinator
    local videoKey = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else a1.videoKey
    local isItemOccluded = if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded
    v1[1] = viewportVideoAutoplayController_2
    v1[2] = itemFrameRef
    v1[3] = requestVideoPlayback
    v1[4] = cancelVideoPlayback
    v1[5] = videoPlaybackCoordinator_2
    v1[6] = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then nil else u33
    v1[7] = videoKey
    v1[8] = u5
    v1[9] = u69
    v1[10] = isItemOccluded

    useEffect_2(
        function()
            -- Line: 134
            -- upvalues: a1 (val), FFlagLuaAppVideoViewportTargetedWinnerSubscription (upval), u69 (val), u5 (val)
            -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (upval)
            -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval), u33 (val)
            -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), VideoEndReason (upval)
            local viewportVideoAutoplayController = a1.viewportVideoAutoplayController

            if not FFlagLuaAppVideoViewportTargetedWinnerSubscription and viewportVideoAutoplayController then
                local current = a1.itemFrameRef.current
                local v1 = false

                if current ~= nil then
                    v1 = u69.instance == current
                end

                if not v1 then
                    if FFlagLuaAppOneByTwoHoverIdleAutoplay
                        and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
                        and a1.videoPlaybackCoordinator.playingVideoKey == a1.videoKey then
                        a1.cancelVideoPlayback(VideoEndReason.ExitViewport)
                    end

                    return
                end

                local videoPlaybackCoordinator = a1.videoPlaybackCoordinator

                if not videoPlaybackCoordinator:isPlaybackAllowed(u5, if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded) then
                    a1.cancelVideoPlayback(VideoEndReason.ExitViewport)
                    return
                end

                if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and u33 then
                    a1.requestVideoPlayback(u69.shouldUseDwell)
                    return
                end

                if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                    viewportVideoAutoplayController:requestWinnerPlayback(current, a1.requestVideoPlayback)
                    return
                end

                a1.requestVideoPlayback(u69.shouldUseDwell)
            end
        end,
        v1
    )

    local useEffect_3 = React.useEffect
    v1 = {a1.viewportVideoAutoplayController}

    useEffect_3(
        function() -- Line: 182; upvalues: a1 (val), AppLifecycleObserverService (upval), ExperienceService (upval)
            local viewportVideoAutoplayController = a1.viewportVideoAutoplayController

            if not viewportVideoAutoplayController then
                return
            end

            local u7 = AppLifecycleObserverService.OnUnhide:Connect(function()
                -- Line: 188
                -- upvalues: viewportVideoAutoplayController (val)
                viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
            end)
            local u12 = ExperienceService:RegisterForExperienceLeave(function()
                -- Line: 193
                -- upvalues: viewportVideoAutoplayController (val)
                viewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
            end)

            return function() -- Line: 198; upvalues: u7 (val), u12 (val)
                u7:Disconnect()
                u12:Disconnect()
            end
        end,
        v1
    )

    local useEffect_4 = React.useEffect
    v1 = {
        if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded,
        a1.itemFrameRef,
        a1.videoVisiblePercent,
        u5,
        u22,
        a1.videoPlaybackCoordinator,
        a1.requestVideoPlayback,
        a1.cancelVideoPlayback,
        a1.viewportVideoAutoplayController,
    }

    useEffect_4(
        function()
            -- Line: 207
            -- upvalues: a1 (val), u5 (val), FFlagLuaAppEdpMediaGalleryFullScreen (upval), u22 (val)
            -- upvalues: VideoEndReason (upval), u92 (upval), AppLifecycleObserverService (upval)
            -- upvalues: ExperienceService (upval)
            if a1.viewportVideoAutoplayController ~= nil then
                return
            end

            local u44 = {}
            local u3 = nil

            if a1.itemFrameRef.current ~= nil then
                local current = a1.itemFrameRef.current
                local u10 = nil
                local u11 = nil

                local function requestPlaybackIfEligible()
                    -- Line: 220
                    -- upvalues: u10 (ref), a1 (upval), u5 (upval), FFlagLuaAppEdpMediaGalleryFullScreen (upval)
                    -- upvalues: u22 (upval), VideoEndReason (upval)
                    u10 = tick()
                    local v1 = u5

                    if a1.videoPlaybackCoordinator:isPlaybackCandidate(v1, if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded, a1.itemFrameRef, u22, a1.videoVisiblePercent) then
                        a1.requestVideoPlayback(true)
                        return
                    end

                    a1.cancelVideoPlayback(VideoEndReason.ExitViewport)
                end

                local function onItemFrameLayoutChange()
                    -- Line: 238
                    -- upvalues: u11 (ref), u10 (ref), u92 (upval), requestPlaybackIfEligible (val), u3 (ref)
                    if u11 ~= nil then
                        return
                    end

                    local v1 = 0

                    if u10 ~= nil then
                        u11 = u10 + u92
                        v1 = u11 - tick()
                    end

                    if v1 > 0 then
                        u3 = task.delay(
                            v1,
                            function() -- Line: 251; upvalues: u11 (upval), requestPlaybackIfEligible (upval)
                                u11 = nil
                                requestPlaybackIfEligible()
                            end
                        )
                        return
                    end

                    u11 = nil
                    requestPlaybackIfEligible()
                end

                requestPlaybackIfEligible()

                local v1 = AppLifecycleObserverService.OnUnhide:Connect(function()
                    -- Line: 265
                    -- upvalues: requestPlaybackIfEligible (val)
                    requestPlaybackIfEligible()
                end)
                local v2 = ExperienceService:RegisterForExperienceLeave(function()
                    -- Line: 271
                    -- upvalues: requestPlaybackIfEligible (val)
                    requestPlaybackIfEligible()
                end)
                u44 = {
                    (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(onItemFrameLayoutChange),
                    ((current:GetPropertyChangedSignal("AbsoluteSize")):Connect(onItemFrameLayoutChange)),
                }

                table.insert(u44, v1)
                table.insert(u44, v2)
            end

            return function() -- Line: 284; upvalues: u3 (ref), u44 (ref)
                if u3 then
                    task.cancel(u3)

                    u3 = nil
                end

                for i, j in u44 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )

    return nil
end