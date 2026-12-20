-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.AddFriendsTile.AddFriendsTileContainer
-- Decompile time: 2.58 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Navigation = require(Parent.Navigation)
local SocialStopwatch = require(Parent.SocialStopwatch)
local AppPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local AddFriendsTile = require(script.Parent.AddFriendsTile)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Constants = require(SocialCarousel.Common.Constants)
local useNewFriendRequestsCount = require(SocialCarousel.Hooks.useNewFriendRequestsCount)

return function(a1)
    -- Line: 21
    -- upvalues: useNavigation (val), useSocialCarouselAnalytics (val), useSocialCarouselContext (val)
    -- upvalues: useNewFriendRequestsCount (val), React (val), SocialStopwatch (val), AppPage (val), Constants (val)
    -- upvalues: AddFriendsTile (val), Cryo (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u4 = useSocialCarouselAnalytics()
    local u6 = useSocialCarouselContext()
    local v1 = useNewFriendRequestsCount()
    local v2 = {u2}
    local v3 = React.useCallback(
        function() -- Line: 26; upvalues: u4 (val), a1 (val), SocialStopwatch (upval), u2 (val), AppPage (upval)
            u4.addFriendsPressed(a1.index)
            SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.AFPUserTileLoadFromHomeCarousel)
            u2.navigate(AppPage.CoHubAddConnections)
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 32; upvalues: u6 (val), Constants (upval)
            u6.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.ADD_FRIENDS)
        end,
        {}
    )

    return React.createElement(
        AddFriendsTile,
        Cryo.Dictionary.join(
            a1,
            {onActivated = v3, badge = v1}
        )
    )
end