-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useIsProfileQrCodeEnabled
-- Decompile time: 1.15 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

return function() -- Line: 6; upvalues: useAppPolicy (val)
    return useAppPolicy(function(a1) -- Line: 7
        return a1.getEnableProfileQrCode()
    end)
end