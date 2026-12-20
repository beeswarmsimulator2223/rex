-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useIsMeTab
-- Decompile time: 0.93 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local Enums = require(ProfilePlatform.Common.Enums)

return function() -- Line: 10; upvalues: useProfileWrapperContext (val), Enums (val)
    return useProfileWrapperContext().headerVariant == Enums.ProfileTabVariants.MeTab
end