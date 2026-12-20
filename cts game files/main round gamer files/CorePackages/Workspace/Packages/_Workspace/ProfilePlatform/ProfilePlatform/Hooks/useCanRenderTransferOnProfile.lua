-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useCanRenderTransferOnProfile
-- Decompile time: 3.08 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy
local FFlagProfilePlatformEnableCurrencyTransfer = (require(Parent.SharedFlags)).FFlagProfilePlatformEnableCurrencyTransfer

return function() -- Line: 9; upvalues: useAppPolicy (val), FFlagProfilePlatformEnableCurrencyTransfer (val)
    return useAppPolicy(function(a1) -- Line: 10; upvalues: FFlagProfilePlatformEnableCurrencyTransfer (upval)
        if FFlagProfilePlatformEnableCurrencyTransfer then
            return (a1.getCanRenderTransferOnProfile())
        end

        return false
    end)
end