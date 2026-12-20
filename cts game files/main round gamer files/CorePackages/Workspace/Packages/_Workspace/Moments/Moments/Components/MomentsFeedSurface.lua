-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsFeedSurface
-- Decompile time: 3.95 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Feed_2 = require(Moments.Components.Feed)
local Constants = require(Moments.Constants)
local MomentsHostContext = require(Moments.MomentsHostContext)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagProfileRenderAvatarMoments = (require(Parent.SharedFlags)).FFlagProfileRenderAvatarMoments
local Feed = Feed_2.Feed

return function(a1)
    -- Line: 56
    -- upvalues: FFlagProfileRenderAvatarMoments (val), MomentsHostContext (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), React (val), Feed (val), View (val), Constants (val)
    -- upvalues: FoundationProvider (val), ColorMode (val)
    -- types: a1: table
    local v1 = a1.bottomInset or 0
    local v2 = if not FFlagProfileRenderAvatarMoments then nil else MomentsHostContext.useMomentsHost()
    local v3 = true

    if v2 ~= nil then
        v3 = v2.isTopShell ~= false
    end

    local v4 = if not FFlagMomentsRenderAvatarPostsInFeed then nil else {Transparency = 1}
    local createElement = React.createElement
    local v5 = {source = a1.source}
    v5.active = if not FFlagProfileRenderAvatarMoments then
        a1.active
    else
        if v3 then a1.active else false
    v5.playbackActive = if not FFlagProfileRenderAvatarMoments then
        a1.playbackActive
    else
        if v3 then a1.playbackActive else false
    v5.telemetry = a1.telemetry
    v5.inactiveDestination = a1.inactiveDestination
    v5.controllerRef = a1.controllerRef
    v5.initialIndex = a1.initialIndex
    v5.trackSurfaceLoad = a1.trackSurfaceLoad
    v5.emptyState = a1.emptyState
    v5.caughtUpState = a1.caughtUpState
    v5.appNavBarHideAfterSwipes = a1.appNavBarHideAfterSwipes
    local v6 = createElement(Feed, v5)
    local renderFeedContainer = a1.renderFeedContainer

    if renderFeedContainer == nil then
        v5 = React.createElement(
            View,
            {
                tag = "size-full",
                backgroundStyle = v4,
                padding = if not (v1 > 0) then nil else {bottom = UDim.new(0, v1)},
                ZIndex = Constants.DisplayOrder.Feed,
            },
            {Feed = v6}
        )
    else
        v5 = renderFeedContainer(v6)
    end

    return React.createElement(
        View,
        {
            backgroundStyle = v4,
            tag = {
                ["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
                ["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed,
            },
        },
        {
            FoundationContainer = React.createElement(
                View,
                {tag = "size-full", backgroundStyle = v4},
                {
                    OnVideoUI = React.createElement(
                        FoundationProvider,
                        {colorMode = ColorMode.Dark},
                        {FeedContainer = v5, Header = a1.header}
                    ),
                }
            ),
        }
    )
end