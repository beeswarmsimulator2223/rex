-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModal
-- Decompile time: 8.20 ms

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
local RobuxUpsellModalUpsellDetailsWithBonus = require(script.Parent.RobuxUpsellModalUpsellDetailsWithBonus)
local formatNumber = require(Parent_2.Utility.formatNumber)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local SinglePackageUpsellCounter = require(Parent_2.Generic.Events.SinglePackageUpsellCounter)
local SinglePackageUpsellShownCounter = SinglePackageUpsellCounter.SinglePackageUpsellShownCounter
local SinglePackageUpsellModalClosedCounter = SinglePackageUpsellCounter.SinglePackageUpsellModalClosedCounter
local SinglePackageUpsellModalBuyClickedCounter = SinglePackageUpsellCounter.SinglePackageUpsellModalBuyClickedCounter

require(Parent_2.Enums.VirtualItemBadgeType)

local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt = require(Parent_2.Flags.FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt)

local function MiddleContent(a1)
    -- Line: 72
    -- upvalues: React (val), View (val), ProductDetails (val), RobuxUpsellModalUpsellDetailsWithBonus (val), Text (val)
    -- upvalues: formatNumber (val), LocalizationService (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        ProductDetails = React.createElement(
            ProductDetails,
            {
                layoutOrder = 1,
                isPortrait = a1.isPortrait,
                model = a1.product.model,
                itemIcon = a1.product.itemIcon,
                itemName = a1.product.itemName,
                itemRobuxCost = a1.product.itemRobuxCost,
                badgeType = a1.product.badgeType,
            }
        ),
    }
    local v2 = if not a1.upsell.robuxPurchaseAmountBeforeBonus then
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row flex-between size-full-1400 align-y-center bg-surface-300 radius-medium padding-large stroke-system-contrast stroke-thick",
            },
            {
                RobuxAmountContainer = React.createElement(
                    View,
                    {tag = "auto-xy row gap-small"},
                    {
                        RobuxAmount = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-title-large content-emphasis text-align-x-left",
                                Text = (utf8.char(57346))
                                    .. " "
                                        .. formatNumber(LocalizationService.RobloxLocaleId, a1.upsell.robuxPurchaseAmount),
                            }
                        ),
                    }
                ),
                RobuxPrice = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-title-large content-emphasis text-align-x-right",
                        Text = a1.upsell.robuxPurchaseCost or "",
                    }
                ),
            }
        )
    else
        React.createElement(
            RobuxUpsellModalUpsellDetailsWithBonus,
            {
                layoutOrder = 2,
                priceString = a1.upsell.robuxPurchaseCost or "",
                robuxAmount = a1.upsell.robuxPurchaseAmountBeforeBonus,
                bonusAmount = a1.upsell.robuxPurchaseAmount - a1.upsell.robuxPurchaseAmountBeforeBonus,
            }
        )
    v1.UpsellPackageDetails = v2

    return createElement(
        View,
        {tag = "col gap-xxlarge auto-y size-full-0 align-x-center align-y-center"},
        v1
    )
end

local function ButtonStackInfo(a1)
    -- Line: 133
    -- upvalues: useLocalization (val), FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), ButtonType (val)
    -- types: a1: table
    local v1 = useLocalization({
        ButtonCancel = "IAPExperience.RobuxUpsell.Action.Cancel",
        LoadingText = "IAPExperience.RobuxUpsell.Text.Loading",
        BuyRobuxButton = if not a1.buttons.opensBuyRobuxPage then
            "IAPExperience.RobuxUpsell.Action.BuyRobuxAndItem"
        else
            "IAPExperience.RobuxUpsell.Action.BuyRobux",
    })
    local v2 = {forcedFillDirection = Enum.FillDirection.Vertical}
    v2.disableGamepadRefs = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else true
    v2.buttons = if not a1.isQuest then
        {
            {
                buttonType = ButtonType.PrimaryContextual,
                props = {
                    isDisabled = a1.buttons.buyItemDisabled,
                    isDelayedInput = a1.buttons.buyItemisDelayedInput,
                    enableInputDelayed = a1.buttons.buyItemEnableInputDelayed,
                    onActivated = a1.buttons.buyItemActivated,
                    text = v1.BuyRobuxButton,
                    inputIcon = a1.buttons.buyItemControllerIcon,
                    buttonRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
                        nil
                    else
                        a1.buttons.buttonRef,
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
        }

    return v2
end

local function RobuxUpsellModal(a1)
    -- Line: 180
    -- upvalues: FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), useDefaultFocusBehavior (val), React (val)
    -- upvalues: logger (val), getAppContext (val), default (val), SinglePackageUpsellShownCounter (val)
    -- upvalues: SinglePackageUpsellModalClosedCounter (val), SinglePackageUpsellModalBuyClickedCounter (val)
    -- upvalues: InteractiveAlert (val), RobuxUpsellModalTitle (val), MiddleContent (val), ButtonStackInfo (val)
    -- upvalues: RobuxUpsellModalFooter (val)
    -- types: a1: table
    local v1 = nil
    local v2 = nil

    if FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
        local v3, v4 = useDefaultFocusBehavior()
        v1 = v3
        v2 = v4
    end

    React.useEffect(
        function()
            -- Line: 186
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: SinglePackageUpsellShownCounter (upval)
            logger.debug({
                message = "Single Package Upsell Modal Shown",
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
                appContext = getAppContext(),
                buyRobuxVariant = if a1.buttons.opensBuyRobuxPage ~= nil then
                    if not a1.buttons.opensBuyRobuxPage then 2 else 1
                else
                    0,
            })

            local v1 = default
            local v2 = {
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
                appContext = getAppContext(),
                buyRobuxVariant = if a1.buttons.opensBuyRobuxPage ~= nil then
                    if not a1.buttons.opensBuyRobuxPage then 2 else 1
                else
                    0,
            }

            v1:logRobloxTelemetryCounter(SinglePackageUpsellShownCounter, 1, v2)
        end,
        {}
    )

    local function u15()
        -- Line: 209
        -- upvalues: logger (upval), default (upval), SinglePackageUpsellModalClosedCounter (upval)
        -- upvalues: getAppContext (upval), a1 (val)
        logger.debug({message = "Single Package Upsell Modal Closed"})

        default:logRobloxTelemetryCounter(
            SinglePackageUpsellModalClosedCounter,
            1,
            {appContext = getAppContext()}
        )

        a1.buttons.cancelPurchaseActivated()
    end

    local buyItemActivated = a1.buttons.buyItemActivated

    function a1.buttons.buyItemActivated()
        -- Line: 219
        -- upvalues: logger (upval), default (upval), SinglePackageUpsellModalBuyClickedCounter (upval)
        -- upvalues: getAppContext (upval), buyItemActivated (val)
        logger.debug({message = "Single Package Upsell Modal Buy Clicked"})

        default:logRobloxTelemetryCounter(
            SinglePackageUpsellModalBuyClickedCounter,
            1,
            {appContext = getAppContext()}
        )

        buyItemActivated()
    end

    if FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
        a1.buttons.buttonRef = v1
    end

    return React.createElement(
        InteractiveAlert,
        {
            title = "",
            defaultChildRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else v2,
            screenSize = a1.screenSize,
            anchorPoint = Vector2.new(0.5, 0.5),
            position = UDim2.new(0.5, 0, 0.5, 0),
            titleContent = function() -- Line: 237; upvalues: React (upval), RobuxUpsellModalTitle (upval), a1 (val), u15 (val)
                return React.createElement(
                    RobuxUpsellModalTitle,
                    {
                        balanceAmount = a1.upsell.balanceAmount,
                        cancelPurchaseActivated = u15,
                    }
                )
            end,
            middleContent = function() -- Line: 243; upvalues: React (upval), MiddleContent (upval), a1 (val)
                return React.createElement(
                    MiddleContent,
                    {
                        product = a1.product,
                        upsell = a1.upsell,
                        isPortrait = a1.screenSize.X < a1.screenSize.Y,
                    }
                )
            end,
            buttonStackInfo = ButtonStackInfo({buttons = a1.buttons, isQuest = a1.isQuest}),
            footerContent = function() -- Line: 254; upvalues: React (upval), RobuxUpsellModalFooter (upval)
                return React.createElement(RobuxUpsellModalFooter)
            end,
        }
    )
end

return function(a1)
    -- Line: 260
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: RobuxUpsellModal (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {RobuxUpsellModal = React.createElement(RobuxUpsellModal, a1)}
    )
end