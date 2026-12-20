-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.Reducer
-- Decompile time: 5.00 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent

return ((require(Parent.PurchasePromptDeps)).Rodux.combineReducers({
    promptRequest = require(script.Parent.PromptRequestReducer),
    purchaseFlow = require(script.Parent.PurchaseFlowReducer),
    productInfo = require(script.Parent.ProductInfoReducer),
    robuxUpsellSuggestions = require(script.Parent.NativeUpsellSuggestionsReducer),
    promptState = require(script.Parent.PromptStateReducer),
    purchaseFlowUUID = require(script.Parent.PurchaseFlowUUIDReducer),
    purchaseError = require(script.Parent.PurchaseErrorReducer),
    economicRestrictionError = require(script.Parent.EconomicRestrictionErrorReducer),
    accountInfo = require(script.Parent.AccountInfoReducer),
    purchasingStartTime = require(script.Parent.PurchasingStartTimeReducer),
    hasCompletedPurchase = require(script.Parent.HasCompletedPurchaseReducer),
    gamepadEnabled = require(script.Parent.GamepadEnabledReducer),
    abVariations = require(script.Parent.ABVariationReducer),
    windowState = require(script.Parent.WindowStateReducer),
    buttonState = require(script.Parent.ButtonStateReducer),
    subscriptionPurchaseInfo = require(script.Parent.SubscriptionPurchaseInfoReducer),
    currentToastMessages = if not require(PurchasePrompt.Flags.GetFFlagEnableToastLiteRender)() then
        nil
    else
        (require(Parent.ToastLite)).Reducers.CurrentToastMessagesReducer,
    purchaseCallbacks = require(script.Parent.PurchaseCallbacksReducer),
    postPurchaseActions = require(script.Parent.PostPurchaseActionsReducer),
    productPayload = require(script.Parent.ProductPayloadReducer),
    isUserEligibleForUnifiedPurchaseFlow = require(script.Parent.UnifiedPurchaseEligibilityReducer),
    purchaseAnalyticsMetadata = require(script.Parent.PurchaseAnalyticsMetadataReducer),
    purchaseOptions = if not require(PurchasePrompt.Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
        nil
    else
        (require(script.Parent.PurchaseOptionsReducer)),
    robloxSubscriptionProducts = require(script.Parent.RobloxSubscriptionProductsReducer),
    cartPricing = require(script.Parent.CartPricingReducer),
}))