-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v3.UnifiedProductPurchaseModal
-- Decompile time: 15.28 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Checkbox = Foundation.Checkbox
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local View = Foundation.View
local Text = Foundation.Text
local FillBehavior = Foundation.Enums.FillBehavior
local UnifiedProductDetails = require(Parent_2.Generic.UnifiedProductDetails)
local PriceSummary = require(Parent_2.Generic.PriceSummary)
local UnifiedPurchaseModalHeader = require(Parent_2.Generic.UnifiedPurchaseModalHeader)

require(Parent_2.Generic.ProductDetailsContainer)

local useCartPricing = require(Parent_2.ProductPurchase.v4.useCartPricing)
local buildCartPricingOfferCheckboxes = require(Parent_2.ProductPurchase.v4.buildCartPricingOfferCheckboxes)

require(Parent_2.ProductPurchase.v4.cartPricingResponseLineItem)

local CartPricingProductDetails = require(Parent_2.ProductPurchase.v4.CartPricingProductDetails)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local useInitialButtonDisableDelay = require(Parent_2.Generic.Hooks.useInitialButtonDisableDelay)
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization

require(script.Parent.UnifiedProductPurchaseModalTypes)

local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent_2.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local FFlagOffersOnlyAffordableLock = require(Parent_2.Parent.SharedFlags).FFlagOffersOnlyAffordableLock
local FFlagLuaAppAddTestIdsForArrow = require(Parent_2.Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent_2.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase

require(Parent_2.ProductPurchase.PricingTypes)

local BlackbirdUpsellBanner = (require(Parent.RobloxSubscriptionPurchaseApp)).Components.BlackbirdUpsellBanner

local function UnifiedProductPurchaseModal(a1)
    -- Line: 101
    -- upvalues: useLocalization (val), FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: UrlBuilder (val), UnifiedPurchaseModalTypeEnum (val), React (val), useInitialButtonDisableDelay (val)
    -- upvalues: useCartPricing (val), FFlagOffersOnlyAffordableLock (val), useFocusNavigationRefs (val), Checkbox (val)
    -- upvalues: buildCartPricingOfferCheckboxes (val), View (val), Text (val), CartPricingProductDetails (val)
    -- upvalues: Sheet (val), UnifiedPurchaseModalHeader (val), FFlagLuaAppAddTestIdsForArrow (val), PriceSummary (val)
    -- upvalues: UnifiedProductDetails (val), Button (val), FillBehavior (val), ButtonVariant (val)
    -- upvalues: BlackbirdUpsellBanner (val)
    -- types: a1: table
    local v1, v2
    local v3 = {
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
    }
    v3.BuyAvatar = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        nil
    else
        "IAPExperience.PurchasePrompt.Header.BuyAvatar"
    v3.PerMonth = if FFlagEnableUnifiedPurchaseFlowForDevSubs then
        "Feature.Subscription.Text.PerMonth"
    else
        if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else "Feature.Subscription.Text.PerMonth"
    v3.Free = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else "Feature.Catalog.LabelFree"
    v3.FreeWithPlus = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        "Feature.PrivateServers.Action.FreeWithBlackbird"
    v3.CreatePrivateServer = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        "Feature.PrivateServers.Action.CreatePrivateServer"
    v3.SubscribeTermsAgreement = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        {
            "Feature.Subscription.Footer.PurchasePromptLegalText",
            SubscribeButtonTitle = "\"Subscribe\"",
            tosUrl = UrlBuilder.static.about.terms(),
        }
    local u55 = useLocalization(v3)
    local PerMonth = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            if not a1.isMonthlyPrice then nil else u55.PerMonth
    else
        if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
            if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                nil
            else
                if not a1.isMonthlyPrice then nil else u55.PerMonth
        else
            u55.PerMonth
    local u83, u84 = React.useState(
        a1.postPurchaseActions or {}
    )
    local v4, u92 = React.useState(u55.BuyItem)
    local v5 = useInitialButtonDisableDelay(a1.buttons.isDisabled)
    local v6 = useCartPricing({
        product = a1.product,
        purchaseModalType = a1.purchaseModalType,
        cartPricingResponse = a1.cartPricingResponse,
        onCartOfferAppliedChanged = a1.onCartOfferAppliedChanged,
    })
    local isDisabled = a1.buttons.isDisabled

    if not isDisabled then
        isDisabled = true

        if a1.isCartPricingLoading ~= true then
            isDisabled = v5 == true
        end
    end

    local priceWithoutOffersDiscounts = v6.priceWithoutOffersDiscounts
    local priceAfterOffersDiscounts = v6.priceAfterOffersDiscounts
    local v7 = false

    if priceWithoutOffersDiscounts ~= nil then
        v7 = a1.robuxBalanceAmount < priceWithoutOffersDiscounts
    end

    local v8 = false

    if priceAfterOffersDiscounts ~= nil then
        v8 = priceAfterOffersDiscounts <= a1.robuxBalanceAmount
    end

    local u142 = if not v6.showCartOfferUi then 0 else #v6.cartPricingOffers
    local useEffect = React.useEffect
    local v9 = {a1.purchaseModalType}

    useEffect(
        function()
            -- Line: 178
            -- upvalues: a1 (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: UnifiedPurchaseModalTypeEnum (upval), u92 (val), u55 (val)
            -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (upval)
            -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval)
            local purchaseModalType = a1.purchaseModalType

            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                and purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
                u92(u55.GetSubscription)
                return
            end

            if purchaseModalType == UnifiedPurchaseModalTypeEnum.MultiItem then
                if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                    u92(u55.BuyAvatar)
                    return
                end

                u92(u55.BuyItems)

                return
            end

            if purchaseModalType == UnifiedPurchaseModalTypeEnum.Experience then
                u92(u55.BuyExperience)
                return
            end

            if FFlagLuaAppsEnablePromptVIPServerPurchase
                and purchaseModalType == UnifiedPurchaseModalTypeEnum.VIPServer then
                u92(u55.CreatePrivateServer)
                return
            end

            if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                u92(u55.BuyItemV2)
                return
            end

            u92(u55.BuyItem)
        end,
        v9
    )

    local v10, v11 = useFocusNavigationRefs(a1.buttons.cancelActivated, a1.onBuyItemButtonMounted)
    local useCallback = React.useCallback
    local v12 = {a1.buttons.buyItemActivated, u83}
    v9 = useCallback(
        function() -- Line: 206; upvalues: u83 (val), a1 (val)
            if u83 and a1.setPostPurchaseActions then
                a1.setPostPurchaseActions(u83)
            end

            a1.buttons.buyItemActivated()
        end,
        v12
    )
    local useEffect_2 = React.useEffect
    local v13 = {a1.postPurchaseActions}

    useEffect_2(
        function() -- Line: 214; upvalues: u84 (val), a1 (val)
            u84(
                a1.postPurchaseActions or {}
            )
        end,
        v13
    )

    local Subscribe = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        u55.Buy
    else
        if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
            u55.Buy
        else
            u55.Subscribe
    local v14 = {u83, u142, isDisabled}
    v12 = React.useMemo(
        function()
            -- Line: 224
            -- upvalues: u83 (val), React (upval), Checkbox (upval), u142 (val), isDisabled (val), u84 (val)
            local v1 = {}

            for i, j in u83 do
                v1[j.actionKey] = (React.createElement(
                    Checkbox,
                    {
                        size = "XSmall",
                        LayoutOrder = u142 + i,
                        label = j.label,
                        isChecked = j.isActionSelected,
                        isDisabled = isDisabled,
                        onActivated = function() -- Line: 233; upvalues: u84 (upval), i (val), j (val)
                            u84(function(a1) -- Line: 234; upvalues: i (upval), j (upval)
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
        v14
    )
    v14 = table.clone(
        (buildCartPricingOfferCheckboxes({
            cartPricing = v6,
            isDisabled = isDisabled or v7 and (not FFlagOffersOnlyAffordableLock or v8),
        }))
    )

    for k, v in pairs(v12) do
        v14[k] = v
    end

    local v15 = React.createElement(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-start align-y-start", LayoutOrder = 2},
        v14
    )
    local itemPrice = a1.product.itemPrice
    local priceInRobux = if not itemPrice then
        a1.product.itemRobuxCost
    else
        itemPrice.priceInRobux
    local FreeWithPlus = nil

    if FFlagLuaAppsEnablePromptVIPServerPurchase then
        FreeWithPlus = if priceInRobux == 0 then
            if not a1.isFreeWithRobloxPlus then
                if not a1.isMonthlyPrice then nil else u55.Free
            else
                u55.FreeWithPlus
        else
            nil
    end

    local v16 = FFlagEnableUnifiedPurchaseFlowForDevSubs
        and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription
    local v17 = nil

    if v16 then
        v1 = string.gsub(string.gsub(u55.SubscribeTermsAgreement or "", "<a.->(.-)</a>", "%1"), "<.->", "")
        v17 = React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "wrap size-full-0 auto-y text-caption-small text-wrap text-align-x-left",
                Text = v1,
            }
        )
    end

    v1 = React.createElement(
        CartPricingProductDetails,
        {
            cartPricing = v6,
            purchaseModalType = a1.purchaseModalType,
            priceSuffix = PerMonth,
            priceText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else FreeWithPlus,
            includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else a1.isMonthlyPrice,
            isCartPricingLoading = a1.isCartPricingLoading,
        }
    )
    local createElement_3 = React.createElement
    local Root = Sheet.Root
    local v18 = {preferCenterSheet = true, onClose = a1.buttons.cancelActivated}
    v18.ref = if not v5 then v10 else nil
    local v19 = {
        Header = React.createElement(
            Sheet.Header,
            {
                hasCloseAffordance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                    nil
                else
                    if not a1.hideUserRobuxBalance then nil else true,
            },
            {
                ModalHeader = React.createElement(
                    UnifiedPurchaseModalHeader,
                    {
                        titleText = v4,
                        robuxBalanceAmount = a1.robuxBalanceAmount,
                        hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                            nil
                        else
                            a1.hideUserRobuxBalance,
                        titleTestId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--iap-product-purchase--title",
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local Content = Sheet.Content
    local v20 = {}
    local createElement_7 = React.createElement
    local v21 = {}

    if not v1 then
        local createElement_8 = React.createElement
        local v22 = {}
        local v23 = if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
            React.createElement(
                UnifiedProductDetails,
                {
                    isPortrait = false,
                    itemIcon = a1.product.itemIcon,
                    itemName = a1.product.itemName,
                    itemRobuxCost = priceInRobux,
                    itemPrice = itemPrice,
                    itemDisplayPrice = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
                        nil
                    else
                        a1.product.itemDisplayPrice,
                    priceSuffix = PerMonth,
                    model = a1.product.model,
                }
            )
        else
            React.createElement(
                PriceSummary,
                {amount = priceInRobux, itemPrice = itemPrice}
            )
        v22.ProductDetails = v23
        v2 = createElement_8(
            View,
            {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-center", LayoutOrder = 1},
            v22
        )
    else
        v2 = v1
    end

    v21.ProductDetailsContainer = v2
    v21.PostPurchaseActions = v15
    v20.SheetContentContainer = createElement_7(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-center"},
        v21
    )
    v19.Content = createElement_6(
        Content,
        {LayoutOrder = 2},
        v20
    )
    local createElement_11 = React.createElement
    local Actions = Sheet.Actions
    v20 = {}
    local createElement_12 = React.createElement
    v21 = {}
    local createElement_13 = React.createElement
    local v24 = {LayoutOrder = 1, text = Subscribe, onActivated = v9}
    v24.inputDelay = if not a1.buttons.buyItemEnableInputDelayed then 0 else if v5 then 0 else 2.5
    v24.isDisabled = isDisabled
    v24.ref = v11
    v24.fillBehavior = FillBehavior.Fill
    v24.variant = ButtonVariant.Emphasis
    v21.BuyButton = createElement_13(Button, v24)

    if not a1.BlackbirdUpsellBannerProductInfo or not a1.onBlackbirdUpsellActivated then
        v2 = nil
    else
        local createElement_14 = React.createElement
        v24 = {
            LayoutOrder = 2,
            productInfo = a1.BlackbirdUpsellBannerProductInfo,
            onActivated = a1.onBlackbirdUpsellActivated,
        }
        v24.bannerText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.VIPServer then
                nil
            else
                u55.FreeWithPlus
        v2 = createElement_14(BlackbirdUpsellBanner, v24)
    end

    v21.BlackbirdUpsellBanner = v2
    v21.TestPurchaseDisclaimer = if not a1.isTestPurchase then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-y size-full-0 text-caption-small text-align-x-center text-wrap wrap",
                LayoutOrder = 3,
                Text = u55.TestPurchaseDisclaimer,
            }
        )
    v21.SubscribeTerms = v17
    v20[1] = createElement_12(
        View,
        {tag = "row wrap auto-xy align-y-center align-x-center size-full-0 gap-medium", LayoutOrder = 1},
        v21
    )
    v19.Actions = createElement_11(
        Actions,
        {LayoutOrder = 3},
        v20
    )

    return createElement_3(Root, v18, v19)
end

return function(a1)
    -- Line: 403
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedProductPurchaseModal (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {ProductPurchaseModal = React.createElement(UnifiedProductPurchaseModal, a1)}
    )
end