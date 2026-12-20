-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PostPurchaseActionsReducer
-- Decompile time: 1.01 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux

require(PurchasePrompt.types)

local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPostPurchaseActions.name] = function(a1, a2) -- Line: 14
    return a2.postPurchaseActions
end

return (createReducer(
    {},
    v1
))