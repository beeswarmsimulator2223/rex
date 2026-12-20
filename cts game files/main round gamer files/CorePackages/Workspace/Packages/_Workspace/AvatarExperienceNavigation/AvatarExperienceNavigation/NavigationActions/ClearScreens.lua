-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.NavigationActions.ClearScreens
-- Decompile time: 0.86 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarMainStackNavigationAction = require(AvatarExperienceNavigation.Enums.AvatarMainStackNavigationAction)

return function(a1) -- Line: 5; upvalues: AvatarMainStackNavigationAction (val); types: a1: table
    return {type = AvatarMainStackNavigationAction.ClearScreens, routeNames = a1}
end