-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.UnifiedProductPurchaseModalV2
-- Decompile time: 11.64 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local BlackbirdUpsellBanner = require(Parent.RobloxSubscriptionPurchaseApp).Components.BlackbirdUpsellBanner
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local Checkbox = Foundation.Checkbox
local View = Foundation.View
local DialogSize = Foundation.Enums.DialogSize

require(Parent_2.Generic.ProductDetailsContainer)

local CartPricingProductDetails = require(script.Parent.CartPricingProductDetails)
local buildCartPricingOfferCheckboxes = require(script.Parent.buildCartPricingOfferCheckboxes)
local useCartPricing = require(script.Parent.useCartPricing)
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local SubtitleComponentMap = require(script.Parent.SubtitleComponentMap)

require(script.Parent.Parent.v3.UnifiedProductPurchaseModalTypes)

local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagUnifiedPurchaseAddSkeleton = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseAddSkeleton
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent_2.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagOffersOnlyAffordableLock = require(Parent_2.Parent.SharedFlags).FFlagOffersOnlyAffordableLock
local FFlagLuaAppAddTestIdsForArrow = require(Parent_2.Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow

require(script.Parent.cartPricingResponseLineItem)

local function UnifiedProductPurchaseModalV2(a1)
    -- Line: 100
    -- upvalues: useLocalization (val), FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), UrlBuilder (val), UnifiedPurchaseModalTypeEnum (val)
    -- upvalues: useCartPricing (val), React (val), useFocusNavigationRefs (val), FFlagUnifiedPurchaseAddSkeleton (val)
    -- upvalues: FFlagOffersOnlyAffordableLock (val), Checkbox (val), SubtitleComponentMap (val)
    -- upvalues: CartPricingProductDetails (val), buildCartPricingOfferCheckboxes (val), View (val), ButtonVariant (val)
    -- upvalues: Foundation (val), Dialog (val), DialogSize (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: BlackbirdUpsellBanner (val)
    -- types: a1: table
    local v1 = useLocalization({
        Buy = "IAPExperience.PurchasePrompt.Action.Buy",
        Subscribe = "Feature.Subscription.Action.Subscribe",
        BuyItem = "IAPExperience.PurchasePrompt.Title.BuyItem",
        GetSubscription = "IAPExperience.SubscriptionPurchasePrompt.Label.GetSubscription",
        BuyExperience = "IAPExperience.PurchasePrompt.Title.BuyExperience",
        BuyItems = "IAPExperience.PurchasePrompt.Title.BuyItems",
        TestPurchaseDisclaimer = "IAPExperience.PurchasePrompt.Text.TestPurchase",
        BuyItemV2 = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
            nil
        else
            "IAPExperience.PurchasePrompt.Title.BuyItemV2",
        BuyAvatar = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
            nil
        else
            "IAPExperience.PurchasePrompt.Header.BuyAvatar",
        PerMonth = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then nil else "Feature.Subscription.Text.PerMonth",
        SubscribeTermsAgreement = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
            nil
        else
            {
                "Feature.Subscription.Footer.PurchasePromptLegalText",
                SubscribeButtonTitle = "\"Subscribe\"",
                tosUrl = UrlBuilder.static.about.terms(),
            },
    })
    local PerMonth = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
            nil
        else
            v1.PerMonth
    local v2 = useCartPricing({
        product = a1.product,
        purchaseModalType = a1.purchaseModalType,
        cartPricingResponse = a1.cartPricingResponse,
        onCartOfferAppliedChanged = a1.onCartOfferAppliedChanged,
    })
    local u60, u61 = React.useState(
        a1.postPurchaseActions or {}
    )
    local purchaseModalType = a1.purchaseModalType
    local GetSubscription = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
            if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.Experience then
                v1.BuyItemV2
            else
                v1.BuyExperience
        else
            v1.BuyAvatar
    else
        if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
            if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
                if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.Experience then
                    v1.BuyItemV2
                else
                    v1.BuyExperience
            else
                v1.BuyAvatar
        else
            v1.GetSubscription
    local v3, v4 = useFocusNavigationRefs(a1.buttons.cancelActivated, a1.onBuyItemButtonMounted)
    local v5 = v3
    local useCallback = React.useCallback
    local v6 = {a1.buttons.buyItemActivated, u60}
    v3 = useCallback(
        function() -- Line: 155; upvalues: u60 (val), a1 (val)
            if u60 and a1.setPostPurchaseActions then
                a1.setPostPurchaseActions(u60)
            end

            a1.buttons.buyItemActivated()
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.postPurchaseActions}

    useEffect(
        function() -- Line: 163; upvalues: u61 (val), a1 (val)
            u61(
                a1.postPurchaseActions or {}
            )
        end,
        v7
    )

    local isDisabled = a1.buttons.isDisabled

    if not isDisabled then
        isDisabled = true

        if a1.isCartPricingLoading ~= true then
            isDisabled = FFlagUnifiedPurchaseAddSkeleton

            if isDisabled then
                isDisabled = a1.isLoading == true
            end
        end
    end

    local priceWithoutOffersDiscounts = v2.priceWithoutOffersDiscounts
    local priceAfterOffersDiscounts = v2.priceAfterOffersDiscounts
    local v8 = false

    if priceWithoutOffersDiscounts ~= nil then
        v8 = a1.robuxBalanceAmount < priceWithoutOffersDiscounts
    end

    local v9 = false

    if priceAfterOffersDiscounts ~= nil then
        v9 = priceAfterOffersDiscounts <= a1.robuxBalanceAmount
    end

    local u153 = if not v2.showCartOfferUi then 0 else #v2.cartPricingOffers
    local v10 = {u60, u153, isDisabled}
    local v11 = React.useMemo(
        function()
            -- Line: 191
            -- upvalues: u60 (val), React (upval), Checkbox (upval), u153 (val), isDisabled (val), u61 (val)
            local v1 = {}

            for i, j in u60 do
                v1[j.actionKey] = (React.createElement(
                    Checkbox,
                    {
                        size = "XSmall",
                        LayoutOrder = u153 + i,
                        label = j.label,
                        isChecked = j.isActionSelected,
                        isDisabled = isDisabled,
                        onActivated = function() -- Line: 200; upvalues: u61 (upval), i (val), j (val)
                            u61(function(a1) -- Line: 201; upvalues: i (upval), j (upval)
                                local v1 = table.clone(a1)
                                local v2 = i
                                v1[v2] = {
                                    label = j.label,
                                    isActionSelected = not j.isActionSelected,
                                    actionKey = j.actionKey,
                                }

                                return v1
                            end)
                        end,
                    }
                ))
            end

            return v1
        end,
        v10
    )
    local v12 = nil

    if a1.subtitleView then
        v10 = SubtitleComponentMap[a1.subtitleView.componentName]

        if v10 then
            v12 = React.createElement(v10, a1.subtitleView.props)
        end
    end

    v10 = React.createElement(
        CartPricingProductDetails,
        {
            cartPricing = v2,
            purchaseModalType = a1.purchaseModalType,
            subtitleView = v12,
            priceSuffix = PerMonth,
            isLoading = a1.isLoading,
            isCartPricingLoading = a1.isCartPricingLoading,
        }
    )
    local v13 = buildCartPricingOfferCheckboxes({
        cartPricing = v2,
        isDisabled = isDisabled or v8 and (not FFlagOffersOnlyAffordableLock or v9),
    })
    local v14 = table.clone(v13)

    for k, v in pairs(v11) do
        v14[k] = v
    end

    local v15 = if next(v13) then
        React.createElement(
            View,
            {tag = "col gap-medium auto-y size-full-0 align-x-start align-y-start", LayoutOrder = 1},
            v14
        )
    else
        if not next(v11) then
            nil
        else
            React.createElement(
                View,
                {tag = "col gap-medium auto-y size-full-0 align-x-start align-y-start", LayoutOrder = 1},
                v14
            )
    local Subscribe = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        v1.Buy
    else
        if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
            v1.Buy
        else
            v1.Subscribe
    local v16 = {}
    local v17 = {
        text = Subscribe,
        variant = ButtonVariant.Emphasis,
        onActivated = v3,
        isDisabled = isDisabled,
        ref = v4,
    }
    v17.inputDelay = if not a1.buttons.buyItemEnableInputDelayed then
        0
    else
        if a1.buttons.isDisabled then 0 else 2.5
    v16[1] = v17
    v17 = nil

    if FFlagEnableUnifiedPurchaseFlowForDevSubs
        and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
        local v18 = string.gsub(string.gsub(v1.SubscribeTermsAgreement or "", "<a.->(.-)</a>", "%1"), "<.->", "")
        v17 = React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 6,
                tag = "wrap size-full-0 auto-y text-caption-small text-wrap text-align-x-left",
                Text = v18,
            }
        )
    end

    local createElement_3 = React.createElement
    local Root = Dialog.Root
    local v19 = {
        disablePortal = false,
        size = DialogSize.Medium,
        onClose = a1.buttons.cancelActivated,
        ref = v5,
    }
    v19.testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-purchase"
    local v20 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = GetSubscription}
        ),
    }
    v20.DialogContent = React.createElement(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-center", LayoutOrder = 1},
        {ProductDetailsContainer = v10}
    )
    local createElement_6 = React.createElement
    local v21 = {PostPurchaseActions = v15}
    local createElement_7 = React.createElement
    local v22 = {
        DialogActions = React.createElement(
            Dialog.Actions,
            {
                LayoutOrder = 1,
                orientation = Foundation.Enums.Orientation.Horizontal,
                actions = v16,
            }
        ),
    }
    v22.BlackbirdUpsellBanner = if not a1.BlackbirdUpsellBannerProductInfo
        or not a1.onBlackbirdUpsellActivated then
        nil
    else
        React.createElement(
            BlackbirdUpsellBanner,
            {
                LayoutOrder = 2,
                productInfo = a1.BlackbirdUpsellBannerProductInfo,
                onActivated = a1.onBlackbirdUpsellActivated,
            }
        )
    v21.BuyAndUpsell = createElement_7(
        View,
        {tag = "col size-full-0 auto-y gap-medium", LayoutOrder = 2},
        v22
    )
    v20.ActionsSection = createElement_6(
        View,
        {tag = "col size-full-0 auto-y gap-xlarge", LayoutOrder = 3},
        v21
    )
    v20.TestDisclaimer = if not a1.isTestPurchase then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 5,
                tag = "auto-y size-full-0 text-caption-small text-align-x-center text-wrap wrap",
                Text = v1.TestPurchaseDisclaimer,
            }
        )
    v20.SubscribeTerms = v17

    return createElement_3(Root, v19, v20)
end

return function(a1)
    -- Line: 340
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedProductPurchaseModalV2 (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {ProductPurchaseModal = React.createElement(UnifiedProductPurchaseModalV2, a1)}
    )
end