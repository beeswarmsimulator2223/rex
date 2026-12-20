-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.getSupportedActionsForProfileType
-- Decompile time: 0.58 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
require(ProfilePlatform.Common.Enums)

local SupportedProfileTypes = require(ProfilePlatform.Components.CTARow.ProfileActions.SupportedProfileTypes)

return function(a1) -- Line: 6; upvalues: SupportedProfileTypes (val)
    return SupportedProfileTypes[a1] or {}
end