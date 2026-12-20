-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.getAvailableContactComponents
-- Decompile time: 1.02 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
require(ProfilePlatform.Types.Component)

local Enums = require(ProfilePlatform.Common.Enums)
local getSupportedActionsForProfileType = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)

return function() -- Line: 7; upvalues: Enums (val), getSupportedActionsForProfileType (val)
    return {
        {component = Enums.Components.ContactProfileHeader},
        {component = Enums.Components.ContactDescription},
        {
            isActionsV2Supported = true,
            component = Enums.Components.Actions,
            supportedActions = getSupportedActionsForProfileType(Enums.ProfileTypes.Contact),
        },
    }
end