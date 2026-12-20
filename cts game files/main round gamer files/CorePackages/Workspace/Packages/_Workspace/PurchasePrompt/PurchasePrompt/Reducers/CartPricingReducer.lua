-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.CartPricingReducer
-- Decompile time: 4.49 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux

require(Parent.IAPExperience)

local SetCartPricingResponse = require(PurchasePrompt.Actions.SetCartPricingResponse)
local SetCartPricingFetching = require(PurchasePrompt.Actions.SetCartPricingFetching)
local SetCartPricingFetchFailed = require(PurchasePrompt.Actions.SetCartPricingFetchFailed)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local RequestAssetPurchase = require(PurchasePrompt.Actions.RequestAssetPurchase)
local RequestBundlePurchase = require(PurchasePrompt.Actions.RequestBundlePurchase)
local RequestGamepassPurchase = require(PurchasePrompt.Actions.RequestGamepassPurchase)
local RequestProductPurchase = require(PurchasePrompt.Actions.RequestProductPurchase)
local RequestSubscriptionPurchase = require(PurchasePrompt.Actions.RequestSubscriptionPurchase)
local RequestAvatarCreationFeePurchase = require(PurchasePrompt.Actions.RequestAvatarCreationFeePurchase)
local RequestExperiencePurchase = require(PurchasePrompt.Actions.RequestExperiencePurchase)
local RequestLookPurchase = require(PurchasePrompt.Actions.RequestLookPurchase)
local RequestRobuxUpsellPurchase = require(PurchasePrompt.Actions.RequestRobuxUpsellPurchase)
local RequestDeveloperSubscriptionPurchase = require(PurchasePrompt.Actions.RequestDeveloperSubscriptionPurchase)
local u69 = {isFetching = false}

local function clear() -- Line: 51; upvalues: u69 (val)
    return u69
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[SetCartPricingFetching.name] = function(a1, a2) -- Line: 56; types: a1: table
    return {isFetching = true, response = a1.response, requestId = a2.requestId}
end

v1[SetCartPricingResponse.name] = function(a1, a2) -- Line: 59; types: a1: table
    return {isFetching = false, response = a2.response, requestId = a1.requestId}
end

v1[SetCartPricingFetchFailed.name] = clear
v1[CompleteRequest.name] = clear
v1[RequestAssetPurchase.name] = clear
v1[RequestBundlePurchase.name] = clear
v1[RequestGamepassPurchase.name] = clear
v1[RequestProductPurchase.name] = clear
v1[RequestSubscriptionPurchase.name] = clear
v1[RequestAvatarCreationFeePurchase.name] = clear
v1[RequestExperiencePurchase.name] = clear
v1[RequestLookPurchase.name] = clear
v1[RequestRobuxUpsellPurchase.name] = clear
v1[RequestDeveloperSubscriptionPurchase.name] = clear

return (createReducer(u69, v1))