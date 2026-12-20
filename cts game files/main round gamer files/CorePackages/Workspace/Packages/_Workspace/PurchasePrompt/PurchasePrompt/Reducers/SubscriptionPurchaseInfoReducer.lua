-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.SubscriptionPurchaseInfoReducer
-- Decompile time: 1.63 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local SubscriptionPurchaseInfoReceived = require(PurchasePrompt.Actions.SubscriptionPurchaseInfoReceived)
local getPreviewImageUrl = require(PurchasePrompt.getPreviewImageUrl)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SubscriptionPurchaseInfoReceived.name] = function(a1, a2) -- Line: 12; upvalues: getPreviewImageUrl (val)
    a2.subscriptionPurchaseInfo.ImageUrl = getPreviewImageUrl(a2.subscriptionPurchaseInfo)
    return a2.subscriptionPurchaseInfo
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 16
    return {}
end

return (createReducer(
    {},
    v1
))