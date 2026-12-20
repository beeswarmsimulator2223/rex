-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v4.UnifiedRobuxUpsellModalV2
-- Decompile time: 22.44 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Checkbox = Foundation.Checkbox
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonGroup = Foundation.ButtonGroup
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local Enums = Foundation.Enums
local getIconRichText = Foundation.Utility.getIconRichText
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local UnifiedProductDetails = require(Parent_2.Generic.UnifiedProductDetails)
local YellowBadge = require(Parent_2.Generic.YellowBadge)
local GrayBadge = require(Parent_2.Generic.GrayBadge)
local PriceSummary = require(Parent_2.Generic.PriceSummary)
local ProductDetailsContainer = require(Parent_2.Generic.ProductDetailsContainer)
local CartPricingLoading = require(Parent_2.ProductPurchase.v4.CartPricingLoading)
local buildCartPricingOfferCheckboxes = require(Parent_2.ProductPurchase.v4.buildCartPricingOfferCheckboxes)
local useCartPricing = require(Parent_2.ProductPurchase.v4.useCartPricing)
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)
local useManageRecommendationsMenuViewModel = require(Parent_2.Generic.ManageRecommendationsMenu.useManageRecommendationsMenuViewModel)

require(Parent_2.Generic.ManageRecommendationsMenu.ManageRecommendationsMenuView)

local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
require(Parent_2.ProductPurchase.v4.cartPricingResponseLineItem)

local formatNumber = require(Parent_2.Utility.formatNumber)
local getUpsellBadgeInfo = require(Parent_2.Utility.getUpsellBadgeInfo)
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagEnableRobuxUpsellPlusButtonExperiment = require(Parent_2.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local u125 = game:DefineFastInt("CompactUpsellModalBreakpoint", 400)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent_2.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagShouldFixDevSubsFlashingTitle = require(Parent_2.Flags.FFlagShouldFixDevSubsFlashingTitle)
local GetFFlagIAPExperienceEnableMultiDisplayUpsell = require(Parent_2.Flags.GetFFlagIAPExperienceEnableMultiDisplayUpsell)
local GetFFlagIAPExperienceUseUpsellBadgeHelper = require(Parent_2.Flags.GetFFlagIAPExperienceUseUpsellBadgeHelper)
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(Parent_2.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

require(Parent_2.Api.PaymentsGateway.GetUpsellSuggestionsTypes)

local BadgeType = require(Parent_2.Enums.BadgeType)
require(Parent_2.Enums.VirtualItemBadgeType)
require(Parent_2.ProductPurchase.v3.UnifiedProductPurchaseModalTypes)

local function UpsellProductDetailsLegacyImpl(a1, a2)
    -- Line: 102
    -- upvalues: BadgeType (val), React (val), View (val), Text (val), formatNumber (val), LocalizationService (val)
    -- upvalues: YellowBadge (val)
    -- types: a1: table, a2: table
    local Popular = if a1.badgeType ~= BadgeType.Popular then
        if a1.badgeType ~= BadgeType.LastPurchased then nil else a2.LastPurchased
    else
        a2.Popular
    local v1 = if a1.badgeType ~= BadgeType.Popular then nil else "icons/menu/fire_fill"
    local v2 = "size-full-1400 radius-medium padding-x-large row"
    v2 = if not a1.selected then
        v2 .. " bg-surface-300 stroke-emphasis stroke-standard"
    else
        v2 .. " bg-surface-200 stroke-system-contrast stroke-thick"
    local v3 = if not a1.isCompact then
        "auto-xy text-title-large content-emphasis text-align-x-left"
    else
        "auto-xy text-title-small content-emphasis text-align-x-left"
    local v4 = if not a1.isCompact then
        "auto-xy text-title-large content-muted text-align-x-left"
    else
        "auto-xy text-title-small content-muted text-align-x-left"
    local v5 = if not a1.isCompact then
        "auto-xy text-title-large content-emphasis text-align-x-right"
    else
        "auto-xy text-title-small content-emphasis text-align-x-right"
    local createElement = React.createElement
    local v6 = {
        LayoutOrder = a1.layoutOrder,
        onActivated = a1.onSelected,
        tag = v2,
        Size = if not a1.isCompact then nil else UDim2.new(1, 0, 0, 40),
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        tag = "row gap-small align-y-center align-x-start",
        Size = UDim2.new(0.5, 0, 1, 0),
    }
    local v9 = {
        RobuxAmount = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                Text = (utf8.char(57346))
                    .. " "
                        .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmount),
                tag = v3,
            }
        ),
    }
    local robuxAmountBeforeBonus = a1.product.robuxAmountBeforeBonus
        and React.createElement(
            Text,
            {
                LayoutOrder = 2,
                RichText = true,
                Text = "<s>"
                    .. (utf8.char(57346))
                        .. (formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmountBeforeBonus))
                            .. "</s>",
                tag = v4,
            }
        )
    v9.RobuxAmountBonus = robuxAmountBeforeBonus
    v7.LeftSide = createElement_2(View, v8, v9)
    v7.RightSide = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "row align-y-center align-x-right gap-large",
            Size = UDim2.new(0.5, 0, 1, 0),
        },
        {
            Badge = if not Popular then
                nil
            else
                React.createElement(
                    YellowBadge,
                    {LayoutOrder = 1, Text = Popular, Icon = v1}
                ),
            RobuxPrice = React.createElement(
                Text,
                {LayoutOrder = 2, Text = a1.product.price or "", tag = v5}
            ),
        }
    )

    return createElement(View, v6, v7)
end

local function UpsellProductDetailsMultiDisplayImpl(a1, a2)
    -- Line: 175
    -- upvalues: GetFFlagIAPExperienceUseUpsellBadgeHelper (val), getUpsellBadgeInfo (val), BadgeType (val), Enums (val)
    -- upvalues: React (val), View (val), Text (val), getIconRichText (val), formatNumber (val)
    -- upvalues: LocalizationService (val), GrayBadge (val)
    -- types: a1: table, a2: table
    local icon, text, v1

    if not GetFFlagIAPExperienceUseUpsellBadgeHelper() then
        text = if a1.badgeType ~= BadgeType.Popular then
            if a1.badgeType ~= BadgeType.LastPurchased then
                if a1.badgeType ~= BadgeType.ForYou then
                    if a1.badgeType ~= BadgeType.BetterValue then nil else a2.BetterValue
                else
                    a2.ForYouItem
            else
                a2.LastPurchased
        else
            a2.Popular
        icon = if a1.badgeType ~= BadgeType.Popular then
            if a1.badgeType ~= BadgeType.ForYou then
                if a1.badgeType ~= BadgeType.BetterValue then nil else Enums.IconName.Tag
            else
                Enums.IconName.CircleStar
        else
            Enums.IconName.Flame
    else
        v1 = getUpsellBadgeInfo(a1.badgeType, a2)
        text = v1.text
        icon = v1.icon
    end

    v1 = "size-full-1400 radius-medium padding-x-large row"
    v1 = if not a1.selected then
        v1 .. " bg-surface-300 stroke-emphasis stroke-standard"
    else
        v1 .. " bg-surface-200 stroke-system-contrast stroke-thick"
    local v2 = if not a1.isCompact then
        "auto-xy text-title-large content-emphasis text-align-x-left"
    else
        "auto-xy text-title-small content-emphasis text-align-x-left"
    local v3 = if not a1.isCompact then
        "auto-xy text-title-large content-muted text-align-x-left"
    else
        "auto-xy text-title-small content-muted text-align-x-left"
    local v4 = if not a1.isCompact then
        "auto-xy text-title-large content-emphasis text-align-x-right"
    else
        "auto-xy text-title-small content-emphasis text-align-x-right"
    local createElement = React.createElement
    local v5 = {
        LayoutOrder = a1.layoutOrder,
        onActivated = a1.onSelected,
        tag = v1,
        Size = if not a1.isCompact then nil else UDim2.new(1, 0, 0, 40),
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        tag = "row gap-small align-y-center align-x-start",
        Size = UDim2.new(0.5, 0, 1, 0),
    }
    local v8 = {
        RobuxAmount = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                RichText = true,
                Text = (getIconRichText(Enums.IconName.Robux))
                    .. " "
                        .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmount),
                tag = v2,
            }
        ),
    }
    local robuxAmountBeforeBonus = a1.product.robuxAmountBeforeBonus
        and React.createElement(
            Text,
            {
                LayoutOrder = 2,
                RichText = true,
                Text = "<s>"
                    .. (getIconRichText(Enums.IconName.Robux))
                        .. (formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmountBeforeBonus))
                            .. "</s>",
                tag = v3,
            }
        )
    v8.RobuxAmountBonus = robuxAmountBeforeBonus
    v8.Badge = if not text then
        nil
    else
        React.createElement(
            GrayBadge,
            {LayoutOrder = 3, Text = text, iconName = icon}
        )
    v6.LeftSide = createElement_2(View, v7, v8)
    v6.RightSide = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "row align-y-center align-x-right gap-large",
            Size = UDim2.new(0.5, 0, 1, 0),
        },
        {
            RobuxPrice = React.createElement(
                Text,
                {LayoutOrder = 2, Text = a1.product.price or "", tag = v4}
            ),
        }
    )

    return createElement(View, v5, v6)
end

local function UpsellProductDetails(a1)
    -- Line: 266
    -- upvalues: useLocalization (val), GetFFlagIAPExperienceEnableMultiDisplayUpsell (val)
    -- upvalues: UpsellProductDetailsMultiDisplayImpl (val), UpsellProductDetailsLegacyImpl (val)
    -- types: a1: table
    local v1 = useLocalization({
        Popular = "IAPExperience.RobuxUpsell.Text.PopularItem",
        LastPurchased = "IAPExperience.RobuxUpsell.Text.LastPurchased",
        ForYouItem = "IAPExperience.RobuxUpsell.Text.ForYou",
        BetterValue = "IAPExperience.RobuxUpsell.Text.BetterValue",
        BestValue = "IAPExperience.RobuxUpsell.Text.BestValue",
    })

    if GetFFlagIAPExperienceEnableMultiDisplayUpsell() then
        return UpsellProductDetailsMultiDisplayImpl(a1, v1)
    end

    return UpsellProductDetailsLegacyImpl(a1, v1)
end

local function getFocusRootFocusable(a1) -- Line: 321
    if a1 then
        return not a1.isActive
    end

    return nil
end

local function getManageRecommendationsMenuProps(a1) -- Line: 325
    if a1 then
        return a1.viewProps
    end

    return nil
end

local function UnifiedRobuxUpsellModalV2(a1)
    -- Line: 331
    -- upvalues: FFlagEnableRobuxUpsellPlusButtonExperiment (val), useCartPricing (val), React (val)
    -- upvalues: useLocalization (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), UnifiedPurchaseModalTypeEnum (val), u125 (val)
    -- upvalues: FFlagShouldFixDevSubsFlashingTitle (val), FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val)
    -- upvalues: useManageRecommendationsMenuViewModel (val), useFocusNavigationRefs (val)
    -- upvalues: buildCartPricingOfferCheckboxes (val), ButtonVariant (val), Checkbox (val), View (val)
    -- upvalues: ProductDetailsContainer (val), Dialog (val), DialogSize (val), PriceSummary (val)
    -- upvalues: UnifiedProductDetails (val), CartPricingLoading (val)
    -- upvalues: GetFFlagIAPExperienceEnableMultiDisplayUpsell (val), UpsellProductDetails (val), ButtonGroup (val)
    -- upvalues: Orientation (val), Enums (val), Text (val)
    -- types: a1: table
    local robloxPlusDiscountPercentage_2, u123, v1, v2
    local onRobloxPlusButtonActivated = if (if not FFlagEnableRobuxUpsellPlusButtonExperiment then
        nil
    else
        if type(a1.robloxPlusDiscountPercentage) ~= "number" then
            nil
        else
            a1.robloxPlusDiscountPercentage)
        == nil then
        nil
    else
        a1.onRobloxPlusButtonActivated
    local u19 = useCartPricing({
        product = a1.product,
        purchaseModalType = a1.purchaseModalType,
        cartPricingResponse = a1.cartPricingResponse,
        onCartOfferAppliedChanged = a1.onCartOfferAppliedChanged,
    })
    local u26, u27 = React.useState(
        a1.postPurchaseActions or {}
    )
    local useCallback = React.useCallback
    local v3 = {a1.buttons.buyItemActivated, a1.setPostPurchaseActions, u26}
    local v4 = useCallback(
        function() -- Line: 349; upvalues: u26 (val), a1 (val)
            if u26 and a1.setPostPurchaseActions then
                a1.setPostPurchaseActions(u26)
            end

            a1.buttons.buyItemActivated()
        end,
        v3
    )
    local useMemo = React.useMemo
    local v5 = {a1.product, u19.showCartOfferUi, u19.mergedProductForDetails}
    local v6 = useMemo(
        function() -- Line: 357; upvalues: u19 (val), a1 (val)
            if u19.showCartOfferUi then
                return u19.mergedProductForDetails
            end

            return a1.product
        end,
        v5
    )
    v5 = {
        Buy = "IAPExperience.PurchasePrompt.Action.Buy",
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        DisclosureTermsURL = "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL",
        TermsOfUse = "IAPExperience.RobuxUpsell.Text.TermsOfUse",
        BuyRobuxAndExperience = "IAPExperience.PurchasePrompt.BuyRobuxAndExperience",
        BuyRobuxAndItem = "IAPExperience.PurchasePrompt.Title.BuyRobuxAndItem",
        BuyRobuxAndItems = "IAPExperience.PurchasePrompt.Title.BuyRobuxAndItems",
    }
    local v7 = if robloxPlusDiscountPercentage_2 == nil then
        nil
    else
        {
            "IAPExperience.RobuxUpsell.Action.GetPercentOff",
            discountPercentage = robloxPlusDiscountPercentage_2,
        }
    v5.GetTenPercentOff = v7
    v5.Subscribe = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        "Feature.Subscription.Action.Subscribe"
    v5.BuyRobuxOnly = if not FFlagAXMISWithBlackbird then
        nil
    else
        "IAPExperience.PurchasePrompt.Title.BuyRobuxOnly"
    v5.BuyRobuxAndAvatar = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        nil
    else
        "IAPExperience.PurchasePrompt.Header.BuyRobuxAndAvatar"
    v5.BuyRobuxAndSubscription = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        "IAPExperience.PurchasePrompt.BuyRobuxAndSubscription"
    v5.PerMonth = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        "Feature.Subscription.Text.PerMonth"
    local u771 = useLocalization(v5)

    if not FFlagEnableUnifiedPurchaseFlowForDevSubs
        or a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
        v5 = a1.screenSize.Y < u125
    else
        v7 = false

        if 0 < a1.screenSize.Y then
            v7 = a1.screenSize.Y < u125
        end

        v5 = v7
    end

    v7, u123 = React.useState(u771.BuyRobuxAndItem)
    local useEffect = React.useEffect
    local v8 = {
        a1.purchaseModalType,
        u771.BuyRobuxAndAvatar,
        u771.BuyRobuxAndExperience,
        u771.BuyRobuxAndItem,
        u771.BuyRobuxAndItems,
        u771.BuyRobuxAndSubscription,
        if not FFlagAXMISWithBlackbird then nil else a1.product.itemName,
        if not FFlagAXMISWithBlackbird then nil else u771.BuyRobuxOnly,
    }

    useEffect(
        function()
            -- Line: 401
            -- upvalues: a1 (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: UnifiedPurchaseModalTypeEnum (upval), u771 (val), FFlagShouldFixDevSubsFlashingTitle (upval)
            -- upvalues: u123 (val), FFlagAXMISWithBlackbird (upval)
            -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (upval)
            local purchaseModalType = a1.purchaseModalType

            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                and purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
                local BuyRobuxAndItem = u771.BuyRobuxAndItem

                if FFlagShouldFixDevSubsFlashingTitle
                    and u771.BuyRobuxAndSubscription
                    and u771.BuyRobuxAndSubscription ~= "" then
                    BuyRobuxAndItem = u771.BuyRobuxAndSubscription
                end

                u123(BuyRobuxAndItem)

                return
            end

            if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
                if purchaseModalType == UnifiedPurchaseModalTypeEnum.Experience then
                    u123(u771.BuyRobuxAndExperience)
                    return
                end

                u123(u771.BuyRobuxAndItem)

                return
            end

            if not FFlagAXMISWithBlackbird then
                if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                    u123(u771.BuyRobuxAndAvatar)
                    return
                end

                u123(u771.BuyRobuxAndItems)

                return
            end

            if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements and a1.product.itemName ~= "RobuxUpsell" then
                u123(u771.BuyRobuxAndAvatar)
                return
            end

            u123(u771.BuyRobuxOnly)
        end,
        v8
    )

    local v9 = if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
        nil
    else
        useManageRecommendationsMenuViewModel(a1.isMarketplacePurchase)
    local v10, v11 = useFocusNavigationRefs(a1.buttons.cancelPurchaseActivated, a1.onBuyItemButtonMounted, if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then nil else if not v9 then nil else not v9.isActive)
    local v12 = v10
    v8 = v11
    local useEffect_2 = React.useEffect
    local v13 = {a1.upsellSuggestions}

    useEffect_2(
        function() -- Line: 465
        end,
        v13
    )

    function v10(a1_2) -- Line: 467; upvalues: a1 (val); types: a1_2: number
        a1.onUpsellSuggestionsSelected(a1_2)
    end

    v11 = string.split(u771.DisclosureTermsURL, " {termsofuse} ")
    local TermsOfUse = u771.TermsOfUse

    if a1.termsOfUseActivated then
        TermsOfUse = "<u>" .. TermsOfUse .. "</u>"
    end

    local v14 = FFlagEnableUnifiedPurchaseFlowForDevSubs
        and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription
    local PerMonth = if not v14 then nil else u771.PerMonth
    local Subscribe = if not v14 then u771.Buy else u771.Subscribe
    local u239 = true

    if a1.buttons.buyItemDisabled ~= true then
        u239 = a1.isCartPricingLoading == true
    end

    local v15 = buildCartPricingOfferCheckboxes({cartPricing = u19, isDisabled = u239})
    local v16 = {
        text = Subscribe,
        variant = ButtonVariant.Emphasis,
        onActivated = v4,
        isDisabled = u239,
        ref = v8,
    }
    v16.inputDelay = if not a1.buttons.buyItemEnableInputDelayed then 0 else if u239 then 0 else 2.5
    local v17 = {v16}
    local u305 = if not u19.showCartOfferUi then 0 else #u19.cartPricingOffers
    local v18 = {u26, u239, u305}
    local v19 = React.useMemo(
        function()
            -- Line: 503
            -- upvalues: u26 (val), React (upval), Checkbox (upval), u305 (val), u239 (val), u27 (val)
            local v1 = {}

            for i, j in u26 do
                v1[j.actionKey] = (React.createElement(
                    Checkbox,
                    {
                        size = "XSmall",
                        LayoutOrder = u305 + i,
                        label = j.label,
                        isChecked = j.isActionSelected,
                        isDisabled = u239,
                        onActivated = function() -- Line: 512; upvalues: u27 (upval), i (val), j (val)
                            u27(function(a1) -- Line: 513; upvalues: i (upval), j (upval)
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
        v18
    )
    local v20 = table.clone(v15)

    for k, v in pairs(v19) do
        v20[k] = v
    end

    v18 = if not next(v20) then
        nil
    else
        React.createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 3},
            v20
        )
    local cartPricingSavingsSummary = u19.cartPricingSavingsSummary

    if a1.product.itemPrice and a1.product.itemPrice.savingsSummaryOverride then
        cartPricingSavingsSummary = a1.product.itemPrice.savingsSummaryOverride
    end

    local v21 = React.createElement(
        ProductDetailsContainer,
        {
            purchaseModalType = a1.purchaseModalType,
            product = v6,
            isCompact = v5,
            model = v6.model,
            priceSuffix = PerMonth,
            hideProductDetails = a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.MultiItem,
            hideDiscountSummary = a1.isCartPricingLoading,
            savingsSummary = cartPricingSavingsSummary,
            manageRecommendationsMenu = if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                nil
            else
                if not v9 then nil else v9.viewProps,
        }
    )
    local createElement_2 = React.createElement
    local Root = Dialog.Root
    local v22 = {
        disablePortal = false,
        size = DialogSize.Medium,
        onClose = a1.buttons.cancelPurchaseActivated,
        ref = v12,
    }
    local v23 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = v7}
        ),
    }
    local createElement_4 = React.createElement
    local Content = Dialog.Content
    local v24 = {}
    local createElement_5 = React.createElement
    local v25 = {}

    if not v21 then
        local createElement_6 = React.createElement
        v2 = {}
        local v26 = if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
            React.createElement(
                UnifiedProductDetails,
                {
                    isPortrait = false,
                    isCompact = v5,
                    itemIcon = v6.itemIcon,
                    itemName = v6.itemName,
                    itemRobuxCost = v6.itemRobuxCost,
                    itemPrice = v6.itemPrice,
                    model = v6.model,
                    priceSuffix = PerMonth,
                }
            )
        else
            React.createElement(
                PriceSummary,
                {amount = v6.itemRobuxCost, itemPrice = v6.itemPrice}
            )
        v2.ProductDetails = v26
        v1 = createElement_6(
            View,
            {tag = "col align-x-center align-y-center gap-medium size-full-0", LayoutOrder = 1},
            v2
        )
    else
        v1 = v21
    end

    v25.ProductDetailsContainer = v1
    v25.CartPricingLoading = React.createElement(
        CartPricingLoading,
        {isLoading = a1.isCartPricingLoading}
    )
    v25.PostPurchaseActions = v18
    local createElement_10 = React.createElement

    if not GetFFlagIAPExperienceEnableMultiDisplayUpsell() then
        v2 = {
            UpsellPackage1 = React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = 1,
                    product = a1.upsellSuggestions[1],
                    selected = a1.selectedUpsellIndex == 1,
                    isCompact = v5,
                    onSelected = function() -- Line: 630; upvalues: a1 (val)
                        a1.onUpsellSuggestionsSelected(1)
                    end,
                }
            ),
        }
        v2.UpsellPackage2 = if not (#a1.upsellSuggestions > 1) then
            nil
        else
            React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = 2,
                    product = a1.upsellSuggestions[2],
                    selected = a1.selectedUpsellIndex == 2,
                    isCompact = v5,
                    onSelected = function() -- Line: 640; upvalues: a1 (val)
                        a1.onUpsellSuggestionsSelected(2)
                    end,
                    badgeType = a1.upsellSuggestions[2].badgeType,
                }
            )
    else
        local v27
        v2 = {}

        for i, i2 in ipairs(a1.upsellSuggestions) do
            v27 = "UpsellPackage" .. tostring(i)
            v2[v27] = (React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = i,
                    product = i2,
                    selected = a1.selectedUpsellIndex == i,
                    isCompact = v5,
                    onSelected = function() -- Line: 616; upvalues: i (val), a1 (val)
                        a1.onUpsellSuggestionsSelected(i)
                    end,
                    badgeType = i2.badgeType,
                }
            ))
        end
    end

    v25.UpsellSuggestions = createElement_10(
        View,
        {
            LayoutOrder = 3,
            tag = "col align-x-center align-y-center gap-medium size-full-0 auto-y padding-x-xsmall padding-bottom-xxlarge padding-top-small",
        },
        v2
    )
    v24.ContentView = createElement_5(
        View,
        {tag = "col align-x-center align-y-top gap-medium size-full-0 auto-y"},
        v25
    )
    v23.DialogContent = createElement_4(Content, nil, v24)
    local v28 = if not onRobloxPlusButtonActivated then
        React.createElement(
            Dialog.Actions,
            {LayoutOrder = 4, orientation = Orientation.Horizontal, actions = v17}
        )
    else
        React.createElement(
            ButtonGroup,
            {
                LayoutOrder = 4,
                orientation = Orientation.Vertical,
                buttons = {
                    v16,
                    {
                        text = u771.GetTenPercentOff,
                        variant = ButtonVariant.Standard,
                        onActivated = onRobloxPlusButtonActivated,
                        isDisabled = v16.isDisabled,
                        icon = Enums.IconName.RobloxPlus,
                    },
                },
            }
        )
    v23.DialogActions = v28
    v23.DisclosureTerms = React.createElement(
        View,
        {LayoutOrder = 5, tag = "row wrap align-x-center align-y-center gap-xxsmall size-full-0 auto-y"},
        {
            DisclosurePayment = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = u771.DisclosurePayment,
                }
            ),
            BeforeText = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = v11[1],
                }
            ),
            TextLink = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    RichText = true,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = TermsOfUse,
                    onActivated = a1.termsOfUseActivated,
                }
            ),
            AfterText = React.createElement(
                Text,
                {
                    LayoutOrder = 4,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = v11[2],
                }
            ),
        }
    )

    return (createElement_2(Root, v22, v23))
end

return function(a1)
    -- Line: 702
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedRobuxUpsellModalV2 (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {UnifiedRobuxUpsellModalV2 = React.createElement(UnifiedRobuxUpsellModalV2, a1)}
    )
end