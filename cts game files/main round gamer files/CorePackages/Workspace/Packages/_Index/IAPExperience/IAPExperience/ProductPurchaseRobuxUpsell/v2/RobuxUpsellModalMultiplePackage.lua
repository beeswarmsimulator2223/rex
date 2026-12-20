-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalMultiplePackage
-- Decompile time: 11.37 ms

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
local YellowBadge = require(Parent_2.Generic.YellowBadge)
local RobuxUpsellModalTitle = require(script.Parent.RobuxUpsellModalTitle)
local RobuxUpsellModalFooter = require(script.Parent.RobuxUpsellModalFooter)
local formatNumber = require(Parent_2.Utility.formatNumber)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local MultiplePackageUpsellCounter = require(Parent_2.Generic.Events.MultiplePackageUpsellCounter)
local MultiplePackageUpsellShownCounter = MultiplePackageUpsellCounter.MultiplePackageUpsellShownCounter
local MultiplePackageUpsellSelectedCounter = MultiplePackageUpsellCounter.MultiplePackageUpsellSelectedCounter
local MultiplePackageUpsellModalClosedCounter = MultiplePackageUpsellCounter.MultiplePackageUpsellModalClosedCounter
local MultiplePackageUpsellModalBuyClickedCounter = MultiplePackageUpsellCounter.MultiplePackageUpsellModalBuyClickedCounter

require(Parent_2.Api.PaymentsGateway.GetUpsellSuggestionsTypes)

local BadgeType = require(Parent_2.Enums.BadgeType)
require(Parent_2.Enums.VirtualItemBadgeType)

local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt = require(Parent_2.Flags.FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt)

local function UpsellProductDetails(a1)
    -- Line: 64
    -- upvalues: useLocalization (val), BadgeType (val), React (val), View (val), Text (val), formatNumber (val)
    -- upvalues: LocalizationService (val), YellowBadge (val)
    -- types: a1: table
    local v1 = useLocalization({
        Popular = "IAPExperience.RobuxUpsell.Text.PopularItem",
        LastPurchased = "IAPExperience.RobuxUpsell.Text.LastPurchased",
    })
    local Popular = if a1.badgeType ~= BadgeType.Popular then
        if a1.badgeType ~= BadgeType.LastPurchased then nil else v1.LastPurchased
    else
        v1.Popular
    local v2 = if a1.badgeType ~= BadgeType.Popular then nil else "icons/menu/fire_fill"
    local v3 = "size-full-1400 radius-medium padding-x-large row"
    v3 = if not a1.selected then
        v3 .. " bg-surface-300 stroke-emphasis stroke-standard"
    else
        v3 .. " bg-surface-200 stroke-system-contrast stroke-thick"
    local createElement = React.createElement
    local v4 = {LayoutOrder = a1.layoutOrder, onActivated = a1.onSelected, tag = v3}
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        LayoutOrder = 1,
        tag = "row gap-small align-y-center align-x-start",
        Size = UDim2.new(0.5, 0, 1, 0),
    }
    local v7 = {
        RobuxAmount = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-title-large content-emphasis text-align-x-left",
                Text = (utf8.char(57346))
                    .. " "
                        .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmount),
            }
        ),
    }
    local robuxAmountBeforeBonus = a1.product.robuxAmountBeforeBonus
        and React.createElement(
            Text,
            {
                LayoutOrder = 2,
                RichText = true,
                tag = "auto-xy text-title-large content-muted text-align-x-left",
                Text = "<s>"
                    .. (utf8.char(57346))
                        .. (formatNumber(LocalizationService.RobloxLocaleId, a1.product.robuxAmountBeforeBonus))
                            .. "</s>",
            }
        )
    v7.RobuxAmountBonus = robuxAmountBeforeBonus
    v5.LeftSide = createElement_2(View, v6, v7)
    v5.RightSide = React.createElement(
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
                    {LayoutOrder = 1, Text = Popular, Icon = v2}
                ),
            RobuxPrice = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-title-large content-emphasis text-align-x-right",
                    Text = a1.product.price or "",
                }
            ),
        }
    )

    return createElement(View, v4, v5)
end

local function MiddleContent(a1)
    -- Line: 149
    -- upvalues: React (val), View (val), ProductDetails (val), UpsellProductDetails (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local v2 = {layoutOrder = 1}
    local isPortrait = a1.isPortrait and #a1.upsellSuggestions == 1
    v2.isPortrait = isPortrait
    v2.model = a1.product.model
    v2.itemIcon = a1.product.itemIcon
    v2.itemName = a1.product.itemName
    v2.itemRobuxCost = a1.product.itemRobuxCost
    v2.badgeType = a1.product.badgeType
    v1.ProductDetails = createElement_2(ProductDetails, v2)
    local createElement_3 = React.createElement
    local v3 = {
        UpsellPackage1 = React.createElement(
            UpsellProductDetails,
            {
                layoutOrder = 1,
                product = a1.upsellSuggestions[1],
                selected = a1.selectedUpsellIndex == 1,
                onSelected = function() -- Line: 170; upvalues: a1 (val)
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
                onSelected = function() -- Line: 179; upvalues: a1 (val)
                    a1.onUpsellSuggestionsSelected(2)
                end,
                badgeType = a1.upsellSuggestions[2].badgeType,
            }
        )
    v1.UpsellSuggestions = createElement_3(
        View,
        {LayoutOrder = 2, tag = "col gap-medium auto-y size-full-0 align-x-center align-y-center"},
        v3
    )

    return createElement(
        View,
        {tag = "col gap-xxlarge auto-y size-full-0 align-x-center align-y-center"},
        v1
    )
end

local function ButtonStackInfo(a1)
    -- Line: 204
    -- upvalues: useLocalization (val), FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), ButtonType (val)
    -- types: a1: table
    local v1 = useLocalization({
        BuyRobuxButton = "IAPExperience.RobuxUpsell.Action.BuyRobuxAndItem",
        ButtonCancel = "IAPExperience.RobuxUpsell.Action.Cancel",
        LoadingText = "IAPExperience.RobuxUpsell.Text.Loading",
    })
    local v2 = {forcedFillDirection = Enum.FillDirection.Vertical}
    v2.disableGamepadRefs = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else true
    v2.buttons = if not a1.isQuest then
        {
            {
                buttonType = ButtonType.PrimaryContextual,
                props = {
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
    -- Line: 253
    -- upvalues: FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), useDefaultFocusBehavior (val), React (val)
    -- upvalues: logger (val), default (val), MultiplePackageUpsellShownCounter (val)
    -- upvalues: MultiplePackageUpsellSelectedCounter (val), MultiplePackageUpsellModalClosedCounter (val)
    -- upvalues: getAppContext (val), MultiplePackageUpsellModalBuyClickedCounter (val), InteractiveAlert (val)
    -- upvalues: RobuxUpsellModalTitle (val), MiddleContent (val), ButtonStackInfo (val), RobuxUpsellModalFooter (val)
    -- types: a1: table
    local v1 = nil
    local v2 = nil

    if FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
        local v3, v4 = useDefaultFocusBehavior()
        v1 = v3
        v2 = v4
    end

    local useEffect = React.useEffect
    local v5 = {a1.upsellSuggestions}

    useEffect(
        function()
            -- Line: 260
            -- upvalues: logger (upval), a1 (val), default (upval), MultiplePackageUpsellShownCounter (upval)
            logger.debug({
                message = "Multiple Package Upsell Modal Shown",
                suggestionCount = #a1.upsellSuggestions,
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
            })

            local v1 = default
            local v2 = {
                suggestionCount = #a1.upsellSuggestions,
                screenHeight = a1.screenSize.Y,
                screenWidth = a1.screenSize.X,
                portrait = a1.screenSize.X < a1.screenSize.Y,
            }

            v1:logRobloxTelemetryCounter(MultiplePackageUpsellShownCounter, 1, v2)
        end,
        v5
    )

    local function u16(a1_2)
        -- Line: 277
        -- upvalues: logger (upval), a1 (val), default (upval), MultiplePackageUpsellSelectedCounter (upval)
        -- types: a1_2: number
        logger.debug({
            message = "Multiple Package Upsell Option Selected",
            suggestionCount = #a1.upsellSuggestions,
            previousIndex = a1.selectedUpsellIndex,
            selectedIndex = a1_2,
        })

        default:logRobloxTelemetryCounter(
            MultiplePackageUpsellSelectedCounter,
            1,
            {
                suggestionCount = #a1.upsellSuggestions,
                previousIndex = a1.selectedUpsellIndex,
                selectedIndex = a1_2,
            }
        )

        a1.onUpsellSuggestionsSelected(a1_2)
    end

    local function u17()
        -- Line: 293
        -- upvalues: logger (upval), a1 (val), default (upval), MultiplePackageUpsellModalClosedCounter (upval)
        logger.debug({
            message = "Multiple Package Upsell Modal Closed",
            suggestionCount = #a1.upsellSuggestions,
        })

        default:logRobloxTelemetryCounter(
            MultiplePackageUpsellModalClosedCounter,
            1,
            {suggestionCount = #a1.upsellSuggestions}
        )

        a1.buttons.cancelPurchaseActivated()
    end

    local buyItemActivated = a1.buttons.buyItemActivated

    function a1.buttons.buyItemActivated()
        -- Line: 306
        -- upvalues: logger (upval), getAppContext (upval), a1 (val), default (upval)
        -- upvalues: MultiplePackageUpsellModalBuyClickedCounter (upval), buyItemActivated (val)
        logger.debug({
            message = "Multiple Package Upsell Modal Buy Clicked",
            appContext = getAppContext(),
            suggestionCount = #a1.upsellSuggestions,
            selectedIndex = a1.selectedUpsellIndex,
        })

        default:logRobloxTelemetryCounter(
            MultiplePackageUpsellModalBuyClickedCounter,
            1,
            {
                appContext = getAppContext(),
                suggestionCount = #a1.upsellSuggestions,
                selectedIndex = a1.selectedUpsellIndex,
            }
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
            titleContent = function() -- Line: 331; upvalues: React (upval), RobuxUpsellModalTitle (upval), a1 (val), u17 (val)
                return React.createElement(
                    RobuxUpsellModalTitle,
                    {balanceAmount = a1.userBalance, cancelPurchaseActivated = u17}
                )
            end,
            middleContent = function() -- Line: 337; upvalues: React (upval), MiddleContent (upval), a1 (val), u16 (val)
                return React.createElement(
                    MiddleContent,
                    {
                        product = a1.product,
                        upsellSuggestions = a1.upsellSuggestions,
                        selectedUpsellIndex = a1.selectedUpsellIndex,
                        onUpsellSuggestionsSelected = u16,
                        isPortrait = a1.screenSize.X < a1.screenSize.Y,
                    }
                )
            end,
            buttonStackInfo = ButtonStackInfo({buttons = a1.buttons, isQuest = a1.isQuest}),
            footerContent = function() -- Line: 350; upvalues: React (upval), RobuxUpsellModalFooter (upval)
                return React.createElement(RobuxUpsellModalFooter)
            end,
        }
    )
end

return function(a1)
    -- Line: 356
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: RobuxUpsellModal (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {RobuxUpsellModal = React.createElement(RobuxUpsellModal, a1)}
    )
end