-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PurchaseCallbacksReducer
-- Decompile time: 3.86 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local SetPurchaseCallbacks = require(PurchasePrompt.Actions.SetPurchaseCallbacks)
local FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal = (require(PurchasePrompt.Parent.SharedFlags)).FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPurchaseCallbacks.name] = function(a1, a2)
    -- Line: 12
    -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (val)
    return {
        onFlowComplete = a2.purchaseCallbacks.onFlowComplete,
        onPurchaseSuccess = a2.purchaseCallbacks.onPurchaseSuccess,
        onBuyItemButtonMounted = a2.purchaseCallbacks.onBuyItemButtonMounted,
        onPurchaseAttempt = a2.purchaseCallbacks.onPurchaseAttempt,
        onRobloxSubscriptionUpsellSuccess = if not FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal then
            nil
        else
            a2.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess,
        fetchProductInfo = a2.purchaseCallbacks.fetchProductInfo,
        onLaunchAfterPurchase = a2.purchaseCallbacks.onLaunchAfterPurchase,
    }
end

return (createReducer(
    {},
    v1
))