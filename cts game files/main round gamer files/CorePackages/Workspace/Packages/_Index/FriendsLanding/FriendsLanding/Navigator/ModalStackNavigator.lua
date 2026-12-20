-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.ModalStackNavigator
-- Decompile time: 2.03 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Parent = FriendsLanding.Parent
local RoactNavigation = dependencies.RoactNavigation
local EnumScreens = require(FriendsLanding.EnumScreens)
local MainStackNavigatorConnector = require(FriendsLanding.Navigator.MainStackNavigatorConnector)
local FriendsLandingFilter = require(FriendsLanding.Components.FriendsLandingFilter)
local FriendsLandingContextualMenu = require(FriendsLanding.Components.FriendsLandingContextualMenu)
local DiscoverabilityOverlay = dependencies.DiscoverabilityOverlay
local Roact = dependencies.Roact

require(FriendsLanding.Parent.React)

local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local ProfileQRCodePageWrapper = require(FriendsLanding.Navigator.ProfileQRCodePageWrapper)
local v1 = Roact.PureComponent:extend("DiscoverabilityWrapped")

function v1.render(a1) -- Line: 18; upvalues: FriendsLandingContext (val), Roact (val), DiscoverabilityOverlay (val)
    return FriendsLandingContext.with(function(a1_2)
        -- Line: 19
        -- upvalues: Roact (upval), DiscoverabilityOverlay (upval), a1 (val)
        return Roact.createElement(
            DiscoverabilityOverlay,
            {navigation = a1.props.navigation, context = a1_2}
        )
    end)
end

local v2 = {}
local v3 = {[EnumScreens.FilterByModal] = {screen = FriendsLandingFilter}}
local v4 = {[EnumScreens.ContextualMenu] = FriendsLandingContextualMenu}
local v5 = {[EnumScreens.ProfileQRCodePage] = ProfileQRCodePageWrapper}
v2[1] = {
    MainStackNavigator = {screen = MainStackNavigatorConnector, navigationOptions = {overlayTransparency = 1}},
}
v2[2] = v3
v2[3] = v4
v2[4] = v5

return (RoactNavigation.createRobloxStackNavigator(
    v2,
    {
        defaultNavigationOptions = {overlayEnabled = true, absorbInput = true, absorbInputSelectable = false},
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
))