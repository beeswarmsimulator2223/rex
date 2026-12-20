-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.UnavailableMoment.MomentUnavailableItem
-- Decompile time: 3.40 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useFeed = require(Moments.Components.Feed.FeedContext).useFeed
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local MomentUnavailableView = require(script.Parent.MomentUnavailableView)
local useIsPagerItemActive = require(Moments.Components.VerticalPager).useIsPagerItemActive
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local usePreferences = Foundation.Hooks.usePreferences

return function(a1)
    -- Line: 33
    -- upvalues: useFeed (val), usePreferences (val), MomentOverlayInsetContext (val)
    -- upvalues: FFlagMomentsHideNavBarOnScroll (val), FFlagMomentsFeedAboveNavBar (val), useIsPagerItemActive (val)
    -- upvalues: React (val), MomentUnavailableView (val)
    -- types: a1: table
    local v1 = useFeed()
    local reducedMotion = usePreferences().reducedMotion
    local v2 = MomentOverlayInsetContext.useMomentOverlayInset()
    local v3 = if not FFlagMomentsHideNavBarOnScroll then
        nil
    else
        MomentOverlayInsetContext.useMomentOverlayInsetRatio()
    local v4 = if not FFlagMomentsFeedAboveNavBar then v2 else 0

    if v3 ~= nil then
        v4 = v2
    end

    local v5 = useIsPagerItemActive()
    local scrollToNext = v1.scrollToNext
    local v6 = {scrollToNext}
    local v7 = React.useCallback(
        function() -- Line: 49; upvalues: scrollToNext (val)
            if scrollToNext ~= nil then
                scrollToNext()
            end
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {LayoutOrder = a1.LayoutOrder, isModerated = a1.isModerated, onNext = v7}
    local isActiveFeed = v1.isActiveFeed and v1.isPlaybackActive and v5 and not reducedMotion
    v8.animate = isActiveFeed
    v8.bottomInset = v4
    v8.bottomInsetRatio = v3

    return createElement(MomentUnavailableView, v8)
end