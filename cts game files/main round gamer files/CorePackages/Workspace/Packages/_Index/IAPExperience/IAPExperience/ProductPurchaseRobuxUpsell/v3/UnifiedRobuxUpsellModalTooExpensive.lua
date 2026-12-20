-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v3.UnifiedRobuxUpsellModalTooExpensive
-- Decompile time: 6.34 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local Button = Foundation.Button
local Sheet = Foundation.Sheet
local useScaledValue = Foundation.Hooks.useScaledValue
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local UnifiedProductDetails = require(Parent_2.Generic.UnifiedProductDetails)
local PriceSummary = require(Parent_2.Generic.PriceSummary)
local UnifiedPurchaseModalHeader = require(Parent_2.Generic.UnifiedPurchaseModalHeader)
local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local TooExpensiveUnifiedUpsellShownCounter = (require(Parent_2.Generic.Events.TooExpensiveUpsellCounter)).TooExpensiveUnifiedUpsellShownCounter
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)
local useInitialButtonDisableDelay = require(Parent_2.Generic.Hooks.useInitialButtonDisableDelay)
local UNIFIED_ROBUX_UPSELL_MODAL_TOO_EXPENSIVE_MIN_HEIGHT_PIXELS = (require(Parent_2.Generic.Constants)).UNIFIED_ROBUX_UPSELL_MODAL_TOO_EXPENSIVE_MIN_HEIGHT_PIXELS
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = (require(Parent_2.Parent.SharedFlags)).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements

local function UnifiedRobuxUpsellModalTooExpensive(a1)
    -- Line: 76
    -- upvalues: useLocalization (val), useFocusNavigationRefs (val), useInitialButtonDisableDelay (val), React (val)
    -- upvalues: logger (val), getAppContext (val), default (val), TooExpensiveUnifiedUpsellShownCounter (val)
    -- upvalues: Sheet (val), useScaledValue (val), UNIFIED_ROBUX_UPSELL_MODAL_TOO_EXPENSIVE_MIN_HEIGHT_PIXELS (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), UnifiedPurchaseModalHeader (val), View (val)
    -- upvalues: UnifiedPurchaseModalTypeEnum (val), PriceSummary (val), UnifiedProductDetails (val), Button (val)
    -- upvalues: FillBehavior (val), ButtonVariant (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        ButtonCancel = "IAPExperience.InsufficientRobux.Action.Cancel",
        BuyRobux = "IAPExperience.InsufficientRobux.Action.BuyRobux",
    })
    local v2, v3 = useFocusNavigationRefs(a1.buttons.cancelPurchaseActivated, nil)
    local v4 = useInitialButtonDisableDelay()

    React.useEffect(
        function()
            -- Line: 86
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: TooExpensiveUnifiedUpsellShownCounter (upval)
            logger.debug({
                message = "Too Expensive Unified Upsell Modal Shown",
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
                appContext = getAppContext(),
            })

            local v1 = default
            local v2 = {
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
                appContext = getAppContext(),
            }

            v1:logRobloxTelemetryCounter(TooExpensiveUnifiedUpsellShownCounter, 1, v2)
        end,
        {}
    )

    local createElement = React.createElement
    local Root = Sheet.Root
    local v5 = {preferCenterSheet = true, onClose = a1.buttons.cancelPurchaseActivated}
    v5.snapPoints = {useScaledValue(UNIFIED_ROBUX_UPSELL_MODAL_TOO_EXPENSIVE_MIN_HEIGHT_PIXELS), 0.8}
    v5.ref = if not v4 then v2 else nil
    local v6 = {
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
                        titleText = v1.NeedMoreRobux,
                        robuxBalanceAmount = a1.balanceAmount,
                        hideUserRobuxBalance = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
                            nil
                        else
                            a1.hideUserRobuxBalance,
                    }
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v7 = {}
    local createElement_5 = React.createElement
    local v8 = {}
    local v9 = if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
        React.createElement(
            UnifiedProductDetails,
            {
                layoutOrder = 1,
                isPortrait = a1.screenSize.X < a1.screenSize.Y,
                model = a1.product.model,
                itemIcon = a1.product.itemIcon,
                itemName = a1.product.itemName,
                itemRobuxCost = a1.product.itemRobuxCost,
            }
        )
    else
        React.createElement(
            PriceSummary,
            {amount = a1.product.itemRobuxCost}
        )
    v8.ProductDetails = v9
    v7.SheetContentContainer = createElement_5(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-start padding-bottom-medium"},
        v8
    )
    v6.Content = createElement_4(
        Content,
        {LayoutOrder = 2},
        v7
    )
    v6.Actions = React.createElement(
        Sheet.Actions,
        {LayoutOrder = 3},
        {
            if not a1.isQuest then
                React.createElement(
                    Button,
                    {
                        text = v1.BuyRobux,
                        onActivated = a1.buttons.buyItemActivated,
                        fillBehavior = FillBehavior.Fill,
                        variant = ButtonVariant.Emphasis,
                        icon = Foundation.Enums.IconName.ArrowUpRightFromSquare,
                        isDisabled = v4,
                        ref = v3,
                    }
                )
            else
                React.createElement(
                    Button,
                    {
                        text = v1.ButtonCancel,
                        onActivated = a1.buttons.cancelPurchaseActivated,
                        fillBehavior = FillBehavior.Fill,
                        variant = ButtonVariant.Standard,
                    }
                ),
        }
    )

    return createElement(Root, v5, v6)
end

return function(a1)
    -- Line: 163
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedRobuxUpsellModalTooExpensive (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            RobuxUpsellModalTooExpensive = React.createElement(UnifiedRobuxUpsellModalTooExpensive, a1),
        }
    )
end