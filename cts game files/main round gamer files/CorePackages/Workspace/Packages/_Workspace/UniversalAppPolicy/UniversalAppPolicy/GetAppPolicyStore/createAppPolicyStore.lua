-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy.GetAppPolicyStore.createAppPolicyStore
-- Decompile time: 9.03 ms

local UniversalAppPolicy = script:FindFirstAncestor("UniversalAppPolicy")
local Parent = UniversalAppPolicy.Parent
local Signals = require(Parent.Signals)
local AppFeaturePolicies = require(UniversalAppPolicy.AppFeaturePolicies)
local UniversalAppGetPolicy = require(UniversalAppPolicy.UniversalAppGetPolicy)

return function() -- Line: 19; upvalues: Signals (val), AppFeaturePolicies (val), UniversalAppGetPolicy (val)
    local createSignal = Signals.createSignal
    local v1 = UniversalAppGetPolicy.read() or {}
    local v2, u12 = createSignal(AppFeaturePolicies(v1))

    UniversalAppGetPolicy.onPolicyChanged(function(a1) -- Line: 22; upvalues: u12 (val), AppFeaturePolicies (upval)
        u12(
            AppFeaturePolicies(
                a1 or {}
            )
        )
    end)

    return {getAppPolicy = v2}
end