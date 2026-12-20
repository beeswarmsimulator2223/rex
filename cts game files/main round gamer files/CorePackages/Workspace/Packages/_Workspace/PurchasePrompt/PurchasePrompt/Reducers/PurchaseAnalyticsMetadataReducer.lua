-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseAnalyticsMetadataReducer
-- Decompile time: 1.88 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPurchaseAnalyticsMetadata = require(PurchasePrompt.Actions.SetPurchaseAnalyticsMetadata)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local u18 = {}
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPurchaseAnalyticsMetadata.name] = function(a1, a2) -- Line: 15
    return {
        purchaseFlowUUID = a2.purchaseAnalyticsMetadata.purchaseFlowUUID,
        surface = a2.purchaseAnalyticsMetadata.surface,
        productId = a2.purchaseAnalyticsMetadata.productId,
        productType = a2.purchaseAnalyticsMetadata.productType,
        productTargetId = a2.purchaseAnalyticsMetadata.productTargetId,
        saleLocationUniverseId = a2.purchaseAnalyticsMetadata.saleLocationUniverseId,
        productUniverseId = a2.purchaseAnalyticsMetadata.productUniverseId,
        price = a2.purchaseAnalyticsMetadata.price,
        userRobuxBalance = a2.purchaseAnalyticsMetadata.userRobuxBalance,
        eventMetadata = a2.purchaseAnalyticsMetadata.eventMetadata,
    }
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 29; upvalues: u18 (val)
    return u18
end

return (createReducer(u18, v1))