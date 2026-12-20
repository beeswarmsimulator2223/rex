-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.TrustAndSafetyAppPolicy
-- Decompile time: 0.50 ms

local CorePackages = game:GetService("CorePackages")
local PolicyProvider = require(CorePackages.Packages.PolicyProvider)
local v1 = PolicyProvider.withGetPolicyImplementation((PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")))

function v1.Mapper(a1) -- Line: 7
    return {}
end

return v1