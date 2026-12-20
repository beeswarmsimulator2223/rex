-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.HeaderBarRightView
-- Decompile time: 5.95 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local SocialLibraries = dependencies.SocialLibraries
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local EnumScreens = require(FriendsLanding.EnumScreens)
local FriendsLandingAnalytics = require(FriendsLanding.FriendsLandingAnalytics)
local AddFriendsIcon = require(FriendsLanding.Components.AddFriendsIcon)
local memoize = dependencies.memoize
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local ButtonClickEvents = require(FriendsLanding.FriendsLandingAnalytics.ButtonClickEvents)
local compose = SocialLibraries.RoduxTools.compose
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local FFlagConnectionManagementChips = require(Parent.SharedFlags).FFlagConnectionManagementChips

local function u52(a1) -- Line: 27; upvalues: Roact (val), IconButton (val), Images (val)
    return Roact.createElement(
        IconButton,
        {
            size = UDim2.fromOffset(0, 0),
            icon = Images["icons/common/search"],
            layoutOrder = a1.layoutOrder,
            onActivated = a1.goToSearchFriendsPage,
        }
    )
end

local u53 = {}
u53.SHOW_ADDFRIENDS_ICON = {[EnumScreens.FriendsLanding] = true, [EnumScreens.SearchFriends] = true}
u53.SHOW_SEARCHFRIENDS_ICON = {
    [EnumScreens.FriendsLanding] = true,
    [EnumScreens.SearchFriends] = true,
    [EnumScreens.AddFriends] = true,
}
local v1 = Roact.PureComponent:extend("HeaderBarRightView")
v1.defaultProps = {layoutOrder = 1}

function v1.init(a1)
    -- Line: 55
    -- upvalues: memoize (val), ButtonClickEvents (val), EnumScreens (val), AppPage (val), Sources (val)
    a1.goToFriendRequestsPage = memoize(function(a1_2, a2)
        -- Line: 57
        -- upvalues: ButtonClickEvents (upval), a1 (val), EnumScreens (upval), AppPage (upval)
        return function()
            -- Line: 58
            -- upvalues: a2 (val), ButtonClickEvents (upval), a1 (upval), EnumScreens (upval), AppPage (upval)
            local AddFriendsNoFriends = not (a2 ~= 0) and ButtonClickEvents.AddFriendsNoFriends
                or ButtonClickEvents.AddFriends
            a1.props.analytics:buttonClick(AddFriendsNoFriends)
            a1.props.analytics:navigate(EnumScreens.AddFriends)

            return a1.props.navigation.navigate(AppPage.AddFriendsPage)
        end
    end)
    a1.goToSearchFriendsPage = memoize(function() -- Line: 68; upvalues: a1 (val), AppPage (upval), Sources (upval)
        return function() -- Line: 69; upvalues: a1 (upval), AppPage (upval), Sources (upval)
            a1.props.navigation.navigate(
                AppPage.UserSearch,
                {shouldShowUserSearchLandingPage = true, entryPoint = Sources.FriendsLanding}
            )
        end
    end)
end

function v1.render(a1)
    -- Line: 78
    -- upvalues: u53 (val), EnumScreens (val), Roact (val), u52 (val), AddFriendsIcon (val)
    -- upvalues: FFlagConnectionManagementChips (val)
    local navigation = a1.props.navigation
    local v1 = nil
    local v2 = nil

    if a1.props.addFriendsPageSearchbarEnabled then
        u53.SHOW_ADDFRIENDS_ICON[EnumScreens.SearchFriends] = false
    end

    if navigation and navigation.state then
        local routeName = navigation.state.routeName
        v1 = u53.SHOW_SEARCHFRIENDS_ICON[routeName]
        v2 = u53.SHOW_ADDFRIENDS_ICON[routeName]
    end

    local createElement = Roact.createElement
    local v3 = {BackgroundTransparency = 1, Size = UDim2.new(0, 72, 0, 36)}
    local v4 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v4.SearchFriendsIcon = v1
        and u52({layoutOrder = 1, goToSearchFriendsPage = a1.goToSearchFriendsPage()})
    v4.Padding = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(0, 0, 0, 0)}
    )
    v4.AddFriendsIcon = v2
        and Roact.createElement(
            AddFriendsIcon,
            {
                layoutOrder = 3,
                onActivated = a1.goToFriendRequestsPage(a1.props.navigateToLuaAppPages, a1.props.totalFriendCount),
                friendRequestCount = a1.props.friendRequestCount,
                showTooltip = if not FFlagConnectionManagementChips then a1.props.totalFriendCount == 0 else false,
            }
        )

    return createElement("Frame", v3, v4)
end

return compose(
    FriendsLandingAnalytics.connect(function(a1) -- Line: 121
        return {analytics = a1}
    end),
    FriendsLandingContext.connect(function(a1, a2) -- Line: 126
        return {
            navigateToLuaAppPages = a1.navigateToLuaAppPages,
            friendRequestCount = a1.friendRequestCount,
            totalFriendCount = a1.totalFriendCount,
            luaAddFriendsPageEnabled = a1.luaAddFriendsPageEnabled,
            addFriendsPageSearchbarEnabled = a1.addFriendsPageSearchbarEnabled,
        }
    end)
)(v1)