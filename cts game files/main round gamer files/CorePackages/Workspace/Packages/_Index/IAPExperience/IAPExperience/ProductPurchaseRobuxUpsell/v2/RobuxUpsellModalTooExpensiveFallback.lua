-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalTooExpensiveFallback
-- Decompile time: 3.78 ms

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
local formatNumber = require(Parent_2.Utility.formatNumber)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local TooExpensiveUpsellFallbackShownCounter = (require(Parent_2.Generic.Events.TooExpensiveUpsellCounter)).TooExpensiveUpsellFallbackShownCounter

local function MiddleContent(a1)
    -- Line: 56
    -- upvalues: useLocalization (val), formatNumber (val), LocalizationService (val), React (val), View (val)
    -- upvalues: ProductDetails (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col gap-medium auto-y size-full-0 align-x-center align-y-center"},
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
                    tag = "auto-xy text-body-medium content-emphasis text-align-x-left size-full-0 text-wrap padding-x-small line-height-",
                    Text = (useLocalization({YouNeed = "IAPExperience.InsufficientRobux.Text.YouNeed"})).YouNeed:gsub("{robux}", (utf8.char(57346)) .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.itemRobuxCost - a1.balanceAmount)),
                    padding = {bottom = UDim.new(0, -12)},
                }
            ),
        }
    )
end

local function RobuxUpsellModalTooExpensiveFallback(a1)
    -- Line: 95
    -- upvalues: React (val), logger (val), getAppContext (val), default (val)
    -- upvalues: TooExpensiveUpsellFallbackShownCounter (val), useLocalization (val), InteractiveAlert (val)
    -- upvalues: RobuxUpsellModalTitle (val), MiddleContent (val), ButtonType (val)
    -- types: a1: table
    React.useEffect(
        function()
            -- Line: 96
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: TooExpensiveUpsellFallbackShownCounter (upval)
            logger.debug({
                message = "Too Expensive Upsell Fallback Modal Shown",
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

            v1:logRobloxTelemetryCounter(TooExpensiveUpsellFallbackShownCounter, 1, v2)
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
            titleContent = function() -- Line: 119; upvalues: React (upval), RobuxUpsellModalTitle (upval), a1 (val)
                return React.createElement(
                    RobuxUpsellModalTitle,
                    {
                        balanceAmount = a1.balanceAmount,
                        cancelPurchaseActivated = a1.doneActivated,
                    }
                )
            end,
            middleContent = function() -- Line: 125; upvalues: React (upval), MiddleContent (upval), a1 (val)
                return React.createElement(
                    MiddleContent,
                    {
                        product = a1.product,
                        isQuest = a1.isQuest,
                        balanceAmount = a1.balanceAmount,
                        isPortrait = a1.screenSize.X < a1.screenSize.Y,
                    }
                )
            end,
            buttonStackInfo = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            onActivated = a1.doneActivated,
                            text = (useLocalization({OK = "IAPExperience.PurchaseError.Text.Ok"})).OK,
                            inputIcon = a1.doneControllerIcon,
                        },
                    },
                },
            },
        }
    )
end

return function(a1)
    -- Line: 148
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: RobuxUpsellModalTooExpensiveFallback (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            RobuxUpsellModalTooExpensiveFallback = React.createElement(RobuxUpsellModalTooExpensiveFallback, a1),
        }
    )
end