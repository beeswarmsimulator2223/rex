-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.UnifiedPurchaseEligibilityReducer
-- Decompile time: 1.34 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetIsUserEligibleForUnifiedPurchaseFlow = require(PurchasePrompt.Actions.SetIsUserEligibleForUnifiedPurchaseFlow)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetIsUserEligibleForUnifiedPurchaseFlow.name] = function(a1, a2) -- Line: 10
    return a2.isUserEligibleForUnifiedPurchaseFlow
end

return (createReducer(false, v1))