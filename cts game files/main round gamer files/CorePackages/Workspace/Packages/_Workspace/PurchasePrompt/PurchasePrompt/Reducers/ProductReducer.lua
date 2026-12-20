-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.ProductReducer
-- Decompile time: 1.91 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetProduct = require(PurchasePrompt.Actions.SetProduct)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetProduct.name] = function(a1, a2) -- Line: 11
    return {id = a2.id, infoType = a2.infoType, equipIfPurchased = a2.equipIfPurchased}
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 18
    return {}
end

return (createReducer(
    {},
    v1
))