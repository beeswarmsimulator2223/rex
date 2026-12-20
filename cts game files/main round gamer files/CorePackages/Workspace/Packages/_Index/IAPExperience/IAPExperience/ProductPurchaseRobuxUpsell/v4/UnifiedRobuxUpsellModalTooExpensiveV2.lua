-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v4.UnifiedRobuxUpsellModalTooExpensiveV2
-- Decompile time: 4.96 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local UnifiedProductDetails = require(Parent_2.Generic.UnifiedProductDetails)
local PriceSummary = require(Parent_2.Generic.PriceSummary)
local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local TooExpensiveUnifiedUpsellShownCounter = (require(Parent_2.Generic.Events.TooExpensiveUpsellCounter)).TooExpensiveUnifiedUpsellShownCounter
local useFocusNavigationRefs = require(Parent_2.Generic.Hooks.useFocusNavigationRefs)

local function UnifiedRobuxUpsellModalTooExpensiveV2(a1)
    -- Line: 63
    -- upvalues: useLocalization (val), useFocusNavigationRefs (val), React (val), logger (val), getAppContext (val)
    -- upvalues: default (val), TooExpensiveUnifiedUpsellShownCounter (val), Dialog (val), DialogSize (val), View (val)
    -- upvalues: UnifiedPurchaseModalTypeEnum (val), PriceSummary (val), UnifiedProductDetails (val), Orientation (val)
    -- upvalues: ButtonVariant (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        ButtonCancel = "IAPExperience.InsufficientRobux.Action.Cancel",
        BuyRobux = "IAPExperience.InsufficientRobux.Action.BuyRobux",
    })
    local v2, v3 = useFocusNavigationRefs(a1.buttons.cancelPurchaseActivated, nil)

    React.useEffect(
        function()
            -- Line: 73
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: TooExpensiveUnifiedUpsellShownCounter (upval)
            logger.debug({
                message = "Too Expensive Unified Upsell Modal Shown (Dialog)",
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
    local Root = Dialog.Root
    local v4 = {
        disablePortal = false,
        size = DialogSize.Medium,
        onClose = a1.buttons.cancelPurchaseActivated,
        ref = v2,
    }
    local v5 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = v1.NeedMoreRobux}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {}
    local v8 = if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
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
    v7.ProductDetails = v8
    v6.ContentView = createElement_4(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-start padding-bottom-medium"},
        v7
    )
    v5.DialogContent = createElement_3(Content, nil, v6)
    v5.DialogActions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 3,
            orientation = Orientation.Horizontal,
            actions = {
                {
                    isDisabled = false,
                    text = v1.BuyRobux,
                    onActivated = a1.buttons.buyItemActivated,
                    variant = ButtonVariant.Emphasis,
                    icon = Foundation.Enums.IconName.ArrowUpRightFromSquare,
                    ref = v3,
                },
            },
        }
    )

    return createElement(Root, v4, v5)
end

return function(a1)
    -- Line: 133
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UnifiedRobuxUpsellModalTooExpensiveV2 (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            RobuxUpsellModalTooExpensiveV2 = React.createElement(UnifiedRobuxUpsellModalTooExpensiveV2, a1),
        }
    )
end