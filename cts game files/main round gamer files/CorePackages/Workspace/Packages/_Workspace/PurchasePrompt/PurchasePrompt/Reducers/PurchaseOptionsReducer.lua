-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseOptionsReducer
-- Decompile time: 1.15 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPurchaseOptions = require(PurchasePrompt.Actions.SetPurchaseOptions)

require(PurchasePrompt.types)

local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPurchaseOptions.name] = function(a1, a2) -- Line: 16
    return a2.purchaseOptions
end

return (createReducer(
    {shouldSkipOwnershipCheck = false, shouldFetchCartPricing = false},
    v1
))