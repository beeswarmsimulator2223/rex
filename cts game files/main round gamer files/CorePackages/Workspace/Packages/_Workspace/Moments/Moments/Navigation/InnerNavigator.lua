-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Navigation.InnerNavigator
-- Decompile time: 0.79 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local Routes = require(Moments.Navigation.Routes)
local TrendingScreen = require(Moments.Components.TrendingScreen)
local MomentsFeed = Routes.MomentsFeed

return (RoactNavigation.createRobloxSwitchNavigator(
    {{[MomentsFeed] = {screen = TrendingScreen}}},
    {
        keepVisitedScreensMounted = true,
        initialRouteName = MomentsFeed,
        backBehavior = RoactNavigation.BackBehavior.History,
    }
))