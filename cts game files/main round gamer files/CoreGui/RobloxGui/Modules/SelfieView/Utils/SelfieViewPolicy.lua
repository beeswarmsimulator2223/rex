-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.SelfieViewPolicy
-- Decompile time: 0.92 ms

local CorePackages = game:GetService("CorePackages")
local PolicyProvider = require(CorePackages.Packages.PolicyProvider)
local v1 = PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")
local v2 = PolicyProvider.withGetPolicyImplementation(v1)

function v2.Mapper(a1) -- Line: 7
    return {
        eligibleForSelfieViewFeature = function() -- Line: 9; upvalues: a1 (val)
            return a1.EligibleForSelfieViewFeature or false
        end,
    }
end

v2.PolicyImplementation = v1

return v2