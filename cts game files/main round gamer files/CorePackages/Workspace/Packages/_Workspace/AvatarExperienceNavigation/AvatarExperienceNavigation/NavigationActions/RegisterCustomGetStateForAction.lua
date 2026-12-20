-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.NavigationActions.RegisterCustomGetStateForAction
-- Decompile time: 0.84 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent

require(Parent.Navigation)

local AvatarRootNavigationAction = require(AvatarExperienceNavigation.Enums.AvatarRootNavigationAction)
require(AvatarExperienceNavigation.Enums.CustomGetStateForAction)

return function(a1, a2) -- Line: 14; upvalues: AvatarRootNavigationAction (val); types: a2: function
    return {
        type = AvatarRootNavigationAction.RegisterCustomGetStateForAction,
        handlerId = a1,
        handler = a2,
    }
end