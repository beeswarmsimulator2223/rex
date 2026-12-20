-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseFlowUUIDReducer
-- Decompile time: 0.69 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPurchaseFlowUUID = require(PurchasePrompt.Actions.SetPurchaseFlowUUID)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPurchaseFlowUUID.name] = function(a1, a2) -- Line: 10
    return a2.purchaseFlowUUID
end

return (createReducer("", v1))