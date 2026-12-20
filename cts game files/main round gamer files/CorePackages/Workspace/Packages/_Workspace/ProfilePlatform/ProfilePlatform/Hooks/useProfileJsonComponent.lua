-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileJsonComponent
-- Decompile time: 1.26 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
require(ProfilePlatform.Common.Enums)

local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useProfileJson = require(ProfilePlatform.Hooks.useProfileJson)

return function(a1) -- Line: 7; upvalues: useProfileJson (val), getDeepValue (val)
    return getDeepValue(useProfileJson(), (("components.%*"):format(a1))) or {}
end