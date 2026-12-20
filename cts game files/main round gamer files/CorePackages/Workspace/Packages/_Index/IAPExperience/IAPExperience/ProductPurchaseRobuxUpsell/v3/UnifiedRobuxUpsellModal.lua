-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v3.UnifiedRobuxUpsellModal
-- Decompile time: 36.10 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonGroup = Foundation.ButtonGroup
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local Orientation = Foundation.Enums.Orientation
local Sheet = Foundation.Sheet
local useScaledValue = Foundation.Hooks.useScaledValue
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
local UnifiedPurchaseModalHeader = require(Parent_2.Generic.UnifiedPurchaseModalHeader)
local ProductDetailsContainer = require(Parent_2.Generic.ProductDetailsContainer)
local CartPricingLoading = require(Parent_2.ProductPurchase.v4.CartPricingLoading)
local buildCartPricingOfferCheckboxes = require(Parent_2.ProductPurchase.v4.buildCartPricingOfferCheckboxes)
local useCartPricing = require(Parent_2.ProductPurchase.v4.useCartPricing)
local useInitialButtonDisableDelay = require(Parent_2.Generic.Hooks.useInitialButtonDisableDelay)
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)
local useManageRecommendationsMenuViewModel = require(Parent_2.Generic.ManageRecommendationsMenu.useManageRecommendationsMenuViewModel)

require(Parent_2.Generic.ManageRecommendationsMenu.ManageRecommendationsMenuView)

local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
require(Parent_2.ProductPurchase.v4.cartPricingResponseLineItem)

local formatNumber = require(Parent_2.Utility.formatNumber)
local getUpsellBadgeInfo = require(Parent_2.Utility.getUpsellBadgeInfo)
local Constants = require(Parent_2.Generic.Constants)
local UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_SINGLE_PACKAGE = Constants.UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_SINGLE_PACKAGE
local UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT = Constants.UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT
local UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES = Constants.UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagEnableRobuxUpsellPlusButtonExperiment = require(Parent_2.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local u142 = game:DefineFastInt("CompactUpsellModalBreakpoint", 400)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent_2.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagShouldFixDevSubsFlashingTitle = require(Parent_2.Flags.FFlagShouldFixDevSubsFlashingTitle)
local GetFFlagIAPExperienceEnableMultiDisplayUpsell = require(Parent_2.Flags.GetFFlagIAPExperienceEnableMultiDisplayUpsell)
local GetFFlagIAPExperienceUseUpsellBadgeHelper = require(Parent_2.Flags.GetFFlagIAPExperienceUseUpsellBadgeHelper)
local FFlagFixUpsellModalUnevenLayout = require(Parent_2.Flags.FFlagFixUpsellModalUnevenLayout)
local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(Parent_2.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(Parent_2.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent_2.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase

require(Parent_2.Api.PaymentsGateway.GetUpsellSuggestionsTypes)

local BadgeType = require(Parent_2.Enums.BadgeType)
require(Parent_2.Enums.VirtualItemBadgeType)
require(Parent_2.ProductPurchase.PricingTypes)

local function UpsellProductDetailsLegacyImpl(a1, a2)
    -- Line: 119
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
        tag = {["row align-y-center gap-small"] = true, ["align-x-start"] = true},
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
            tag = "row align-x-right align-y-center gap-large",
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

local function UpsellProductDetailsMultiDisplayFixedImpl(a1, a2)
    -- Line: 198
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

    v1 = if not a1.isCompact then
        "size-full-1400 radius-medium padding-x-large row"
    else
        "size-full-1000 radius-medium padding-small row"
    v1 = if not a1.selected then
        v1 .. " bg-surface-300 stroke-default stroke-standard"
    else
        v1 .. " bg-surface-200 stroke-system-contrast stroke-thick"
    local v2 = if not a1.isCompact then
        "auto-xy text-heading-small content-emphasis text-align-x-left"
    else
        "auto-xy text-title-small content-emphasis text-align-x-left"
    local v3 = if not a1.isCompact then
        "auto-xy text-title-medium content-muted text-align-x-left"
    else
        "auto-xy text-title-small content-muted text-align-x-left"
    local v4 = if not a1.isCompact then
        "auto-xy text-title-large content-emphasis text-align-x-right"
    else
        "auto-xy text-title-small content-emphasis text-align-x-right"
    local createElement = React.createElement
    local v5 = {LayoutOrder = a1.layoutOrder, onActivated = a1.onSelected, tag = v1}
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        tag = "row align-x-left align-y-center gap-small",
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
            tag = "row align-x-right align-y-center gap-large",
            Size = UDim2.new(0.5, 0, 1, 0),
        },
        {
            RobuxPrice = React.createElement(
                Text,
                {LayoutOrder = 1, Text = a1.product.price or "", tag = v4}
            ),
        }
    )

    return createElement(View, v5, v6)
end

local function UpsellProductDetailsMultiDisplayImpl(a1, a2)
    -- Line: 290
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

    v1 = if not a1.isCompact then
        "col align-x-left gap-medium size-full-0 auto-y padding-medium radius-medium"
    else
        "size-full-0 auto-y radius-medium padding-small row"
    v1 = if not a1.selected then
        v1 .. " bg-surface-300 stroke-default stroke-standard"
    else
        v1 .. " bg-surface-200 stroke-system-contrast stroke-thick"
    local v2 = if not a1.isCompact then
        "auto-xy text-heading-small content-emphasis text-align-x-left"
    else
        "auto-xy text-title-small content-emphasis text-align-x-left"
    local v3 = if not a1.isCompact then
        "auto-xy text-title-medium content-muted text-align-x-left"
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
        tag = {
            ["row align-x-left align-y-center gap-small"] = true,
            ["size-full-0 auto-y"] = not a1.isCompact,
        },
        Size = if not a1.isCompact then nil else UDim2.new(0.65, 0, 1, 0),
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
            tag = {
                ["row align-x-right align-y-center gap-large"] = true,
                ["size-full-0 auto-y"] = not a1.isCompact,
            },
            Size = if not a1.isCompact then nil else UDim2.new(0.35, 0, 1, 0),
        },
        {
            RobuxPrice = React.createElement(
                Text,
                {LayoutOrder = 1, Text = a1.product.price or "", tag = v4}
            ),
        }
    )

    return createElement(View, v5, v6)
end

local function UpsellProductDetails(a1)
    -- Line: 389
    -- upvalues: useLocalization (val), GetFFlagIAPExperienceEnableMultiDisplayUpsell (val)
    -- upvalues: FFlagFixUpsellModalUnevenLayout (val), UpsellProductDetailsMultiDisplayFixedImpl (val)
    -- upvalues: UpsellProductDetailsMultiDisplayImpl (val), UpsellProductDetailsLegacyImpl (val)
    -- types: a1: table
    local v1 = useLocalization({
        Popular = "IAPExperience.RobuxUpsell.Text.PopularItem",
        LastPurchased = "IAPExperience.RobuxUpsell.Text.LastPurchased",
        ForYouItem = "IAPExperience.RobuxUpsell.Text.ForYou",
        BetterValue = "IAPExperience.RobuxUpsell.Text.BetterValue",
        BestValue = "IAPExperience.RobuxUpsell.Text.BestValue",
    })

    if not GetFFlagIAPExperienceEnableMultiDisplayUpsell() then
        return UpsellProductDetailsLegacyImpl(a1, v1)
    end

    if FFlagFixUpsellModalUnevenLayout then
        return UpsellProductDetailsMultiDisplayFixedImpl(a1, v1)
    end

    return UpsellProductDetailsMultiDisplayImpl(a1, v1)
end

local function resolveRobloxPlusCta(a1) -- Line: 444; types: a1: table
    local robloxPlusDiscountPercentage = a1.robloxPlusDiscountPercentage

    if type(robloxPlusDiscountPercentage) ~= "number" then
        return nil, nil
    end

    return robloxPlusDiscountPercentage, a1.onRobloxPlusButtonActivated
end

local function getFocusRootFocusable(a1) -- Line: 454
    if a1 then
        return not a1.isActive
    end

    return nil
end

local function getManageRecommendationsMenuProps(a1) -- Line: 458
    if a1 then
        return a1.viewProps
    end

    return nil
end

local function UnifiedRobuxUpsellModal(a1)
    -- Line: 464
    -- upvalues: FFlagEnableRobuxUpsellPlusButtonExperiment (val), useCartPricing (val), React (val)
    -- upvalues: useLocalization (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), UnifiedPurchaseModalTypeEnum (val), u142 (val)
    -- upvalues: useInitialButtonDisableDelay (val), UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT (val)
    -- upvalues: GetFFlagIAPExperienceEnableMultiDisplayUpsell (val), FFlagFixUpsellModalUnevenLayout (val)
    -- upvalues: UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES (val)
    -- upvalues: UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_SINGLE_PACKAGE (val), useScaledValue (val)
    -- upvalues: FFlagShouldFixDevSubsFlashingTitle (val), FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), useManageRecommendationsMenuViewModel (val)
    -- upvalues: useFocusNavigationRefs (val), buildCartPricingOfferCheckboxes (val), View (val)
    -- upvalues: ProductDetailsContainer (val), FillBehavior (val), ButtonVariant (val), Sheet (val)
    -- upvalues: UnifiedPurchaseModalHeader (val), PriceSummary (val), UnifiedProductDetails (val)
    -- upvalues: CartPricingLoading (val), UpsellProductDetails (val), ButtonGroup (val), Orientation (val), Enums (val)
    -- upvalues: Foundation (val), Text (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil

    if FFlagEnableRobuxUpsellPlusButtonExperiment then
        local onRobloxPlusButtonActivated, v6
        local robloxPlusDiscountPercentage = a1.robloxPlusDiscountPercentage

        if type(robloxPlusDiscountPercentage) == "number" then
            v6 = robloxPlusDiscountPercentage
            onRobloxPlusButtonActivated = a1.onRobloxPlusButtonActivated
        else
            v6 = nil
            onRobloxPlusButtonActivated = nil
        end

        v4 = v6
        v5 = onRobloxPlusButtonActivated
    end

    local u24 = useCartPricing({
        product = a1.product,
        purchaseModalType = a1.purchaseModalType,
        cartPricingResponse = a1.cartPricingResponse,
        onCartOfferAppliedChanged = a1.onCartOfferAppliedChanged,
    })
    local useMemo = React.useMemo
    local v7 = {a1.product, u24.showCartOfferUi, u24.mergedProductForDetails}
    local v8 = useMemo(
        function() -- Line: 477; upvalues: u24 (val), a1 (val)
            if u24.showCartOfferUi then
                return u24.mergedProductForDetails
            end

            return a1.product
        end,
        v7
    )
    v7 = {
        Buy = "IAPExperience.PurchasePrompt.Action.Buy",
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        DisclosureTermsURL = "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL",
        TermsOfUse = "IAPExperience.RobuxUpsell.Text.TermsOfUse",
        BuyRobuxAndExperience = "IAPExperience.PurchasePrompt.BuyRobuxAndExperience",
        BuyRobuxAndItem = "IAPExperience.PurchasePrompt.Title.BuyRobuxAndItem",
        BuyRobuxAndItems = "IAPExperience.PurchasePrompt.Title.BuyRobuxAndItems",
    }
    local v9 = if v4 == nil then
        nil
    else
        {"IAPExperience.RobuxUpsell.Action.GetPercentOff", discountPercentage = v4}
    v7.GetTenPercentOff = v9
    v7.Subscribe = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        "Feature.Subscription.Action.Subscribe"
    v7.BuyRobuxOnly = if not FFlagAXMISWithBlackbird then
        nil
    else
        "IAPExperience.PurchasePrompt.Title.BuyRobuxOnly"
    v7.BuyRobuxAndAvatar = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        nil
    else
        "IAPExperience.PurchasePrompt.Header.BuyRobuxAndAvatar"
    v7.BuyRobuxAndSubscription = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        "IAPExperience.PurchasePrompt.BuyRobuxAndSubscription"
    v7.PerMonth = if FFlagEnableUnifiedPurchaseFlowForDevSubs then
        "Feature.Subscription.Text.PerMonth"
    else
        if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else "Feature.Subscription.Text.PerMonth"
    local u1163 = useLocalization(v7)

    if not FFlagEnableUnifiedPurchaseFlowForDevSubs
        or a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
        v7 = a1.screenSize.Y < u142
    else
        v9 = false

        if 0 < a1.screenSize.Y then
            v9 = a1.screenSize.Y < u142
        end

        v7 = v9
    end

    v9 = useInitialButtonDisableDelay(false)
    local v10, u112 = React.useState(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT)
    local useEffect = React.useEffect
    local v11 = {a1.upsellSuggestions, a1.purchaseModalType}

    useEffect(
        function()
            -- Line: 530
            -- upvalues: GetFFlagIAPExperienceEnableMultiDisplayUpsell (upval), FFlagFixUpsellModalUnevenLayout (upval)
            -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (upval), a1 (val)
            -- upvalues: UnifiedPurchaseModalTypeEnum (upval), u112 (val)
            -- upvalues: UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES (upval)
            -- upvalues: UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_SINGLE_PACKAGE (upval)
            -- upvalues: UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT (upval)
            if GetFFlagIAPExperienceEnableMultiDisplayUpsell() and not FFlagFixUpsellModalUnevenLayout then
                if FFlagEnableUnifiedPurchaseFlowForDevSubs
                    and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
                    u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES)
                    return
                end

                local v1 = #a1.upsellSuggestions

                if v1 == 1 then
                    u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_SINGLE_PACKAGE)
                    return
                end

                if v1 == 2 then
                    u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_DEFAULT)
                    return
                end

                u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES)

                return
            end

            if #a1.upsellSuggestions > 1 then
                u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES)
            end

            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
                u112(UNIFIED_ROBUX_UPSELL_MODAL_MIN_HEIGHT_PIXELS_WITH_MULTIPLE_PACKAGES)
            end
        end,
        v11
    )

    local v12 = useScaledValue(v10 or 0)
    local v13, u132 = React.useState(u1163.BuyRobuxAndItem)
    local useEffect_2 = React.useEffect
    local v14 = {
        a1.purchaseModalType,
        u1163.BuyRobuxAndAvatar,
        u1163.BuyRobuxAndExperience,
        u1163.BuyRobuxAndItem,
        u1163.BuyRobuxAndItems,
        u1163.BuyRobuxAndSubscription,
        if not FFlagAXMISWithBlackbird then nil else a1.product.itemName,
        if not FFlagAXMISWithBlackbird then nil else u1163.BuyRobuxOnly,
    }

    useEffect_2(
        function()
            -- Line: 563
            -- upvalues: a1 (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: UnifiedPurchaseModalTypeEnum (upval), u1163 (val), FFlagShouldFixDevSubsFlashingTitle (upval)
            -- upvalues: u132 (val), FFlagAXMISWithBlackbird (upval)
            -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (upval)
            local purchaseModalType = a1.purchaseModalType

            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                and purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription then
                local BuyRobuxAndItem = u1163.BuyRobuxAndItem

                if FFlagShouldFixDevSubsFlashingTitle
                    and u1163.BuyRobuxAndSubscription
                    and u1163.BuyRobuxAndSubscription ~= "" then
                    BuyRobuxAndItem = u1163.BuyRobuxAndSubscription
                end

                u132(BuyRobuxAndItem)

                return
            end

            if purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
                if purchaseModalType == UnifiedPurchaseModalTypeEnum.Experience then
                    u132(u1163.BuyRobuxAndExperience)
                    return
                end

                u132(u1163.BuyRobuxAndItem)

                return
            end

            if not FFlagAXMISWithBlackbird then
                if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                    u132(u1163.BuyRobuxAndAvatar)
                    return
                end

                u132(u1163.BuyRobuxAndItems)

                return
            end

            if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements and a1.product.itemName ~= "RobuxUpsell" then
                u132(u1163.BuyRobuxAndAvatar)
                return
            end

            u132(u1163.BuyRobuxOnly)
        end,
        v14
    )

    local v15 = if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
        useManageRecommendationsMenuViewModel(if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then nil else a1.isMarketplacePurchase)
    else
        if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
            nil
        else
            useManageRecommendationsMenuViewModel(if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then nil else a1.isMarketplacePurchase)
    v1, v14 = useFocusNavigationRefs(a1.buttons.cancelPurchaseActivated, a1.onBuyItemButtonMounted, if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then if not v15 then nil else not v15.isActive else if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then nil else if not v15 then nil else not v15.isActive)
    local useEffect_3 = React.useEffect
    local v16 = {a1.upsellSuggestions}

    useEffect_3(
        function() -- Line: 628
        end,
        v16
    )

    local function v17(a1_2) -- Line: 631; upvalues: a1 (val); types: a1_2: number
        a1.onUpsellSuggestionsSelected(a1_2)
    end

    local v18 = string.split(u1163.DisclosureTermsURL, " {termsofuse} ")
    local TermsOfUse = u1163.TermsOfUse

    if a1.termsOfUseActivated then
        TermsOfUse = "<u>" .. TermsOfUse .. "</u>"
    end

    local v19 = FFlagEnableUnifiedPurchaseFlowForDevSubs
        and a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.DeveloperSubscription
    local PerMonth = if not v19 then
        if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            if not a1.isMonthlyPrice then nil else u1163.PerMonth
    else
        u1163.PerMonth
    local Subscribe = if not v19 then u1163.Buy else u1163.Subscribe
    local v20 = true

    if a1.isCartPricingLoading ~= true then
        v20 = v9
    end

    local v21 = buildCartPricingOfferCheckboxes({cartPricing = u24, isDisabled = v20})
    local v22 = if not next(v21) then
        nil
    else
        React.createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 3},
            v21
        )
    local createElement = React.createElement
    local v23 = {
        purchaseModalType = a1.purchaseModalType,
        product = v8,
        isCompact = v7,
        model = v8.model,
        priceSuffix = PerMonth,
    }
    v23.includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        a1.isMonthlyPrice
    v23.hideDiscountSummary = a1.isCartPricingLoading
    v23.savingsSummary = u24.cartPricingSavingsSummary
    v23.manageRecommendationsMenu = if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
        if not v15 then nil else v15.viewProps
    else
        if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
            nil
        else
            if not v15 then nil else v15.viewProps
    local v24 = createElement(ProductDetailsContainer, v23)
    local v25 = GetFFlagIAPExperienceEnableMultiDisplayUpsell()
    local v26 = {LayoutOrder = 1, text = Subscribe, onActivated = a1.buttons.buyItemActivated}
    v26.inputDelay = if not a1.buttons.buyItemEnableInputDelayed then 0 else if v9 then 0 else 2.5
    v26.isDisabled = v9
    v26.ref = v14
    v26.fillBehavior = FillBehavior.Fill
    v26.variant = ButtonVariant.Emphasis
    v26.size = if not v7 then if not v25 then nil else "Medium" else "Small"
    local v27 = if not v25 then
        "col gap-medium auto-y size-full-0 align-x-center align-y-center"
    else
        "col align-x-center align-y-center gap-medium size-full-0 auto-y"
    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v28 = {preferCenterSheet = true, onClose = a1.buttons.cancelPurchaseActivated}
    v28.snapPoints = {v12, 0.8}
    v28.centerSheetHeight = if not FFlagFixUpsellModalUnevenLayout then
        if not v25 then nil else v12
    else
        nil
    v28.ref = if not v9 then v1 else nil
    local v29 = {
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
                        titleText = v13,
                        robuxBalanceAmount = a1.userBalance,
                        hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                            nil
                        else
                            a1.hideUserRobuxBalance,
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local Content = Sheet.Content
    local v30 = {}
    local createElement_6 = React.createElement
    local v31 = {}

    if not v24 then
        local createElement_7 = React.createElement
        v3 = {}
        local v32 = if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
            React.createElement(
                UnifiedProductDetails,
                {
                    isPortrait = false,
                    isCompact = v7,
                    itemIcon = v8.itemIcon,
                    itemName = v8.itemName,
                    itemRobuxCost = v8.itemRobuxCost,
                    model = v8.model,
                    priceSuffix = PerMonth,
                    includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else a1.isMonthlyPrice,
                }
            )
        else
            React.createElement(
                PriceSummary,
                {amount = a1.product.itemRobuxCost}
            )
        v3.ProductDetails = v32
        v2 = createElement_7(
            View,
            {LayoutOrder = 1, tag = v27},
            v3
        )
    else
        v2 = v24
    end

    v31.ProductDetailsContainer = v2
    v31.CartPricingLoading = React.createElement(
        CartPricingLoading,
        {LayoutOrder = 1, isLoading = a1.isCartPricingLoading}
    )
    v31.PostPurchaseActions = v22
    local createElement_11 = React.createElement

    if not v25 then
        v3 = {
            UpsellPackage1 = React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = 1,
                    product = a1.upsellSuggestions[1],
                    selected = a1.selectedUpsellIndex == 1,
                    isCompact = v7,
                    onSelected = function() -- Line: 805; upvalues: a1 (val)
                        a1.onUpsellSuggestionsSelected(1)
                    end,
                }
            ),
        }
        v3.UpsellPackage2 = if not (#a1.upsellSuggestions > 1) then
            nil
        else
            React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = 2,
                    product = a1.upsellSuggestions[2],
                    selected = a1.selectedUpsellIndex == 2,
                    isCompact = v7,
                    onSelected = function() -- Line: 815; upvalues: a1 (val)
                        a1.onUpsellSuggestionsSelected(2)
                    end,
                    badgeType = a1.upsellSuggestions[2].badgeType,
                }
            )
    else
        local v33
        v3 = {}

        for i, v in ipairs(a1.upsellSuggestions) do
            v33 = "UpsellPackage" .. tostring(i)
            v3[v33] = (React.createElement(
                UpsellProductDetails,
                {
                    layoutOrder = i,
                    product = v,
                    selected = a1.selectedUpsellIndex == i,
                    isCompact = v7,
                    onSelected = function() -- Line: 791; upvalues: i (val), a1 (val)
                        a1.onUpsellSuggestionsSelected(i)
                    end,
                    badgeType = v.badgeType,
                }
            ))
        end
    end

    v31.UpsellSuggestions = createElement_11(
        View,
        {
            LayoutOrder = 2,
            tag = if not v25 then
                "col gap-medium auto-y size-full-0 align-x-center align-y-center padding-x-xsmall padding-y-small padding-bottom-xxlarge"
            else
                "col align-x-center align-y-start gap-medium size-full-0 auto-y padding-x-xsmall",
        },
        v3
    )
    v30.SheetContentContainer = createElement_6(
        View,
        {
            tag = if not v25 then
                "col gap-medium auto-y size-full-0 align-x-center align-y-start"
            else
                "col align-x-center align-y-start gap-medium size-full-0 auto-y",
        },
        v31
    )
    v29.Content = createElement_5(
        Content,
        {LayoutOrder = 2},
        v30
    )
    local createElement_15 = React.createElement
    local Actions = Sheet.Actions
    v30 = {}
    local createElement_16 = React.createElement
    v31 = {}

    if not v5 then
        v2 = React.createElement(Foundation.Button, v26)
    else
        local v34
        v2 = React.createElement(
            ButtonGroup,
            {
                LayoutOrder = 1,
                orientation = Orientation.Vertical,
                size = v34,
                buttons = {
                    {
                        text = v26.text,
                        onActivated = v26.onActivated,
                        inputDelay = v26.inputDelay,
                        isDisabled = v26.isDisabled,
                        ref = v26.ref,
                        variant = v26.variant,
                    },
                    {
                        text = u1163.GetTenPercentOff,
                        onActivated = v5,
                        isDisabled = v9,
                        variant = ButtonVariant.Standard,
                        icon = Enums.IconName.RobloxPlus,
                    },
                },
            }
        )
    end

    v31.BuyAndPlusRow = v2
    v31.DisclosureTerms = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = if not v25 then
                "row wrap auto-y align-y-center align-x-center size-full-0 gap-xxsmall"
            else
                "row wrap align-x-left align-y-center gap-xxsmall size-full-0 auto-y",
        },
        {
            DisclosurePayment = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = u1163.DisclosurePayment,
                }
            ),
            BeforeText = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = v18[1],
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
                    Text = v18[2],
                }
            ),
        }
    )
    v30[1] = createElement_16(
        View,
        {
            LayoutOrder = 1,
            tag = if not v5 then
                if not v25 then
                    "row wrap auto-xy align-y-center align-x-center size-full-0 gap-medium"
                else
                    "row wrap align-x-center align-y-center gap-medium size-full-0 auto-y"
            else
                "col gap-small size-full-0 auto-y",
        },
        v31
    )
    v29.Actions = createElement_15(
        Actions,
        {LayoutOrder = 3},
        v30
    )

    return (createElement_2(Root, v28, v29))
end

return function(a1)
    -- Line: 890
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedRobuxUpsellModal (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {UnifiedRobuxUpsellModal = React.createElement(UnifiedRobuxUpsellModal, a1)}
    )
end