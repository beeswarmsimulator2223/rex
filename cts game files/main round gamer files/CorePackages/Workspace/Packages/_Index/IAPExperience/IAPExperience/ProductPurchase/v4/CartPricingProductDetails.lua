-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.CartPricingProductDetails
-- Decompile time: 1.97 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local ProductDetailsContainer = require(Parent_2.Generic.ProductDetailsContainer)
local CartPricingLoading = require(script.Parent.CartPricingLoading)

require(script.Parent.useCartPricing)
require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)

local FFlagUnifiedPurchaseAddSkeleton = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseAddSkeleton
local FFlagLuaAppsEnablePromptVIPServerPurchase = (require(Parent_2.Parent.SharedFlags)).FFlagLuaAppsEnablePromptVIPServerPurchase

return function(a1)
    -- Line: 32
    -- upvalues: React (val), CartPricingLoading (val), View (val), ProductDetailsContainer (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), FFlagUnifiedPurchaseAddSkeleton (val)
    -- types: a1: table
    local cartPricing = a1.cartPricing
    local v1 = if not a1.isCartPricingLoading then
        nil
    else
        React.createElement(
            CartPricingLoading,
            {LayoutOrder = 2, isLoading = a1.isCartPricingLoading}
        )
    local createElement_2 = React.createElement
    local v2 = {}
    local createElement_3 = React.createElement
    local v3 = {
        purchaseModalType = a1.purchaseModalType,
        product = cartPricing.mergedProductForDetails,
        subtitleView = a1.subtitleView,
        priceSuffix = a1.priceSuffix,
    }
    v3.includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        a1.includePriceSuffixOnOriginal
    v3.priceText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else a1.priceText
    v3.isLoading = if not FFlagUnifiedPurchaseAddSkeleton then nil else a1.isLoading
    v3.subtotalItemCount = if not cartPricing.showCartOfferUi then
        nil
    else
        if not cartPricing.cartAggregate then nil else cartPricing.cartAggregate.itemCount
    v3.hideProductDetails = cartPricing.shouldHideLookProductDetails
    v3.hideDiscountSummary = a1.isCartPricingLoading
    v3.savingsSummary = cartPricing.cartPricingSavingsSummary
    v2.Details = createElement_3(ProductDetailsContainer, v3)
    v2.CartPricingLoading = v1

    return createElement_2(
        View,
        {tag = "col align-x-center align-y-center gap-medium size-full-0 auto-y", LayoutOrder = 1},
        v2
    )
end