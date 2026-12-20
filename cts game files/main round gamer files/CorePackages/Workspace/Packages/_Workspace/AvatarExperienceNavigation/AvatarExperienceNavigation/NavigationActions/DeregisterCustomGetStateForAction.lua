-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.NavigationActions.DeregisterCustomGetStateForAction
-- Decompile time: 0.97 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarRootNavigationAction = require(AvatarExperienceNavigation.Enums.AvatarRootNavigationAction)

require(AvatarExperienceNavigation.Enums.CustomGetStateForAction)

return function(a1) -- Line: 6; upvalues: AvatarRootNavigationAction (val)
    return {type = AvatarRootNavigationAction.DeregisterCustomGetStateForAction, handlerId = a1}
end