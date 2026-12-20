-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.MainStackNavigator
-- Decompile time: 1.18 ms

local FriendsLanding_2 = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding_2.Parent
local dependencies = require(FriendsLanding_2.dependencies)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RoactNavigation = dependencies.RoactNavigation

return (RoactNavigation.createRobloxStackNavigator(
    {
        {
            [(require(FriendsLanding_2.EnumScreens)).FriendsLanding] = {
                screen = require(FriendsLanding_2.Components.FriendsLandingScreen),
                navigationOptions = require(FriendsLanding_2.Components.FriendsLandingScreen.NavigationOptions),
            },
        },
    },
    {
        transitionConfig = function() -- Line: 13; upvalues: UserGameSettings (val), RoactNavigation (val)
            if UserGameSettings.ReducedMotion then
                return RoactNavigation.StackViewTransitionConfigs.FadeInPlace
            end

            return RoactNavigation.StackViewTransitionConfigs.SlideFromRight
        end,
    }
))