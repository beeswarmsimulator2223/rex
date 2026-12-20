-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseFlowReducer
-- Decompile time: 1.14 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPurchaseFlow = require(PurchasePrompt.Actions.SetPurchaseFlow)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CompleteRequest.name] = function(a1, a2) -- Line: 12; upvalues: PurchaseFlow (val)
    return PurchaseFlow.None
end

v1[SetPurchaseFlow.name] = function(a1, a2) -- Line: 15
    return a2.purchaseFlow
end

return createReducer(false, v1)