-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator
-- Decompile time: 0.74 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local RoactNavigation = dependencies.RoactNavigation

return (RoactNavigation.createRobloxStackNavigator(
    {
        {
            ModalStackNavigator = {
                screen = require(FriendsLanding.Navigator.ModalStackNavigator),
                navigationOptions = {transparent = true, absorbInputSelectable = false},
            },
        },
        {
            [(require(FriendsLanding.EnumScreens)).GenericToast] = {
                screen = dependencies.SocialLibraries.Components.ToastScreen,
                navigationOptions = {overlayEnabled = true, overlayTransparency = 1, absorbInput = false},
            },
        },
    },
    {mode = RoactNavigation.StackPresentationStyle.Overlay}
))