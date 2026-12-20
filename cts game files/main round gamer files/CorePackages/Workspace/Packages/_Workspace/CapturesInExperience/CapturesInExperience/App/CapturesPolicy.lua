-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.App.CapturesPolicy
-- Decompile time: 1.29 ms

local Parent = script.Parent.Parent.Parent
local PolicyProvider = require(Parent.PolicyProvider)
local v1 = PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")
local v2 = PolicyProvider.withGetPolicyImplementation(v1)

function v2.Mapper(a1) -- Line: 9
    return {
        eligibleForCapturesFeature = function() -- Line: 11; upvalues: a1 (val)
            return a1.EligibleForCapturesFeature or false
        end,
        eligibleForVideoCapture = function() -- Line: 14; upvalues: a1 (val)
            return a1.EligibleForVideoCapture or false
        end,
        enableCapturesBulkManagement = function() -- Line: 17; upvalues: a1 (val)
            return a1.EnableCapturesBulkManagement or false
        end,
        enableShareCaptureCTA = function() -- Line: 20; upvalues: a1 (val)
            return a1.EnableShareCaptureCTA or false
        end,
        hasVideoCaptureCapability = function() -- Line: 23; upvalues: a1 (val)
            return a1.HasVideoCaptureCapability or false
        end,
    }
end

v2.PolicyImplementation = v1

return v2