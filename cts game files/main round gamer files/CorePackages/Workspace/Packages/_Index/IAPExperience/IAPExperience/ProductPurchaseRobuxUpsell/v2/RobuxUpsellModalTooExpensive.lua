-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalTooExpensive
-- Decompile time: 4.27 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local ProductDetails = require(Parent_2.Generic.ProductDetails)
local RobuxUpsellModalTitle = require(script.Parent.RobuxUpsellModalTitle)
local RobuxUpsellModalFooter = require(script.Parent.RobuxUpsellModalFooter)
local formatNumber = require(Parent_2.Utility.formatNumber)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local TooExpensiveUpsellShownCounter = (require(Parent_2.Generic.Events.TooExpensiveUpsellCounter)).TooExpensiveUpsellShownCounter

local function MiddleContent(a1)
    -- Line: 58
    -- upvalues: useLocalization (val), formatNumber (val), LocalizationService (val), React (val), View (val)
    -- upvalues: ProductDetails (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col gap-xxlarge auto-y size-full-0 align-x-center align-y-center"},
        {
            ProductDetails = React.createElement(
                ProductDetails,
                {
                    layoutOrder = 1,
                    isPortrait = a1.isPortrait,
                    model = a1.product.model,
                    itemIcon = a1.product.itemIcon,
                    itemName = a1.product.itemName,
                    itemRobuxCost = a1.product.itemRobuxCost,
                }
            ),
            BuyRobuxDetails = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-label-medium content-emphasis text-align-x-center size-full-0",
                    Text = (useLocalization({DontHaveEnough = "IAPExperience.InsufficientRobux.Text.BuyRobux"})).DontHaveEnough:gsub("{robux}", (utf8.char(57346)) .. " " .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.itemRobuxCost - a1.balanceAmount)),
                    padding = {bottom = UDim.new(0, -12)},
                }
            ),
        }
    )
end

local function ButtonStackInfo(a1) -- Line: 93; upvalues: useLocalization (val), ButtonType (val); types: a1: table
    local v1 = useLocalization({
        RobuxStoreButton = "IAPExperience.InsufficientRobux.Action.RobuxStore",
        ButtonCancel = "IAPExperience.InsufficientRobux.Action.Cancel",
    })
    return {
        forcedFillDirection = Enum.FillDirection.Vertical,
        buttons = if not a1.isQuest then
            {
                {
                    buttonType = ButtonType.PrimaryContextual,
                    props = {
                        onActivated = a1.buttons.buyItemActivated,
                        text = v1.RobuxStoreButton,
                        inputIcon = a1.buttons.buyItemControllerIcon,
                    },
                },
            }
        else
            {
                {
                    props = {
                        onActivated = a1.buttons.cancelPurchaseActivated,
                        text = v1.ButtonCancel,
                        inputIcon = a1.buttons.cancelControllerIcon,
                    },
                },
            },
    }
end

local function RobuxUpsellModalTooExpensive(a1)
    -- Line: 130
    -- upvalues: React (val), logger (val), getAppContext (val), default (val), TooExpensiveUpsellShownCounter (val)
    -- upvalues: InteractiveAlert (val), RobuxUpsellModalTitle (val), MiddleContent (val), ButtonStackInfo (val)
    -- upvalues: RobuxUpsellModalFooter (val)
    -- types: a1: table
    React.useEffect(
        function()
            -- Line: 131
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: TooExpensiveUpsellShownCounter (upval)
            logger.debug({
                message = "Too Expensive Upsell Modal Shown",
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

            v1:logRobloxTelemetryCounter(TooExpensiveUpsellShownCounter, 1, v2)
        end,
        {}
    )
    return React.createElement(
        InteractiveAlert,
        {
            title = "",
            screenSize = a1.screenSize,
            anchorPoint = Vector2.new(0.5, 0.5),
            position = UDim2.new(0.5, 0, 0.5, 0),
            titleContent = function() -- Line: 151; upvalues: React (upval), RobuxUpsellModalTitle (upval), a1 (val)
                return React.createElement(
                    RobuxUpsellModalTitle,
                    {
                        balanceAmount = a1.balanceAmount,
                        cancelPurchaseActivated = a1.buttons.cancelPurchaseActivated,
                    }
                )
            end,
            middleContent = function() -- Line: 157; upvalues: React (upval), MiddleContent (upval), a1 (val)
                return React.createElement(
                    MiddleContent,
                    {
                        product = a1.product,
                        balanceAmount = a1.balanceAmount,
                        isQuest = a1.isQuest,
                        isPortrait = a1.screenSize.X < a1.screenSize.Y,
                    }
                )
            end,
            buttonStackInfo = ButtonStackInfo({buttons = a1.buttons, isQuest = a1.isQuest}),
            footerContent = function() -- Line: 169; upvalues: React (upval), RobuxUpsellModalFooter (upval)
                return React.createElement(RobuxUpsellModalFooter)
            end,
        }
    )
end

return function(a1)
    -- Line: 175
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: RobuxUpsellModalTooExpensive (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            RobuxUpsellModalTooExpensive = React.createElement(RobuxUpsellModalTooExpensive, a1),
        }
    )
end