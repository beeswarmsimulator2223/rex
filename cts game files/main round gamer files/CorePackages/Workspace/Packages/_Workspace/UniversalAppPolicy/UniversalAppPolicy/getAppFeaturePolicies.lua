-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy.getAppFeaturePolicies
-- Decompile time: 2.94 ms

local UniversalAppGetPolicy = require(script.Parent.UniversalAppGetPolicy)
local AppFeaturePolicies = require(script.Parent.AppFeaturePolicies)

return function() -- Line: 8; upvalues: UniversalAppGetPolicy (val), AppFeaturePolicies (val)
    return AppFeaturePolicies(
        UniversalAppGetPolicy.read() or {}
    )
end