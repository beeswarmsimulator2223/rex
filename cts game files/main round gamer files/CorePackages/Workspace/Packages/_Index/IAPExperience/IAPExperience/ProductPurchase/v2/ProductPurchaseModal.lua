-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v2.ProductPurchaseModal
-- Decompile time: 5.92 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local GetTextSize = require(Parent.Style).GetTextSize
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local ProductDetails = require(Parent_2.Generic.ProductDetails)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local useLocalization = Localization_2.Hooks.useLocalization
local formatNumber = require(Parent_2.Utility.formatNumber)
local logger = require(Parent_2.Utility.logger)
local getAppContext = require(Parent_2.Utility.getAppContext)
local default = require(Parent.LoggingProtocol).default
local PurchaseModalV2ShownCounter = (require(Parent_2.Generic.Events.PurchaseModalCounter)).PurchaseModalV2ShownCounter
local FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt = require(Parent_2.Flags.FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt)

local function ProductPurchaseModal(a1)
    -- Line: 67
    -- upvalues: FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), useDefaultFocusBehavior (val), React (val)
    -- upvalues: logger (val), getAppContext (val), default (val), PurchaseModalV2ShownCounter (val)
    -- upvalues: useLocalization (val), formatNumber (val), LocalizationService (val), useTokens (val)
    -- upvalues: useTextSizeOffset (val), GetTextSize (val), InteractiveAlert (val), ProductDetails (val)
    -- upvalues: ButtonType (val), Text (val)
    -- types: a1: table
    local v1, v2
    local v3 = nil
    local v4 = nil

    if FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
        v1, v2 = useDefaultFocusBehavior()
        v3 = v1
        v4 = v2
    end

    React.useEffect(
        function()
            -- Line: 72
            -- upvalues: logger (upval), a1 (val), getAppContext (upval), default (upval)
            -- upvalues: PurchaseModalV2ShownCounter (upval)
            logger.debug({
                message = "Purchase Modal V2 Shown",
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

            v1:logRobloxTelemetryCounter(PurchaseModalV2ShownCounter, 1, v2)
        end,
        {}
    )

    v1 = useLocalization({
        BuyItem = "IAPExperience.PurchasePrompt.Title.BuyItem",
        RemainingBalance = "IAPExperience.PurchasePrompt.Text.RemainingBalanceV2",
    })
    v2 = a1.balanceAmount - a1.product.itemRobuxCost
    local v5 = (utf8.char(57346)) .. " " .. formatNumber(LocalizationService.RobloxLocaleId, v2)
    local v6 = (utf8.char(57346))
        .. " " .. formatNumber(LocalizationService.RobloxLocaleId, a1.product.itemRobuxCost)
    local v7 = useTokens()
    local v8 = useTextSizeOffset()
    local v9, v10 = React.useState(0)
    local u61 = v9
    local u62 = v10
    local CaptionSmall = v7.Typography.CaptionSmall
    local u71 = v1.RemainingBalance:gsub("{robux}", v5)
    local v11 = {a1}
    local u78 = React.useCallback(
        function(a1) -- Line: 110; upvalues: u61 (ref), u62 (ref); types: a1: userdata
            if u61 ~= a1.AbsoluteSize.X then
                u62(a1.AbsoluteSize.X)
            end
        end,
        v11
    )
    v11 = {u61, v8, u71}
    local u87 = React.useMemo(
        function() -- Line: 116; upvalues: CaptionSmall (val), GetTextSize (upval), u71 (ref), u61 (ref)
            return CaptionSmall.LineHeight
                * GetTextSize(
                    u71,
                    CaptionSmall.FontSize,
                    CaptionSmall.Font,
                    Vector2.new(u61, (1 / 0)),
                    {addTemporaryPadding = false}
                ).Y
        end,
        v11
    )

    return (React.createElement(
        InteractiveAlert,
        {
            bottomMargin = 12,
            defaultChildRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else v4,
            screenSize = a1.screenSize,
            anchorPoint = Vector2.new(0.5, 0.5),
            position = UDim2.new(0.5, 0, 0.5, 0),
            title = v1.BuyItem,
            onCloseClicked = function() -- Line: 136; upvalues: a1 (val)
                if not a1.buttons.isDisabled then
                    a1.buttons.cancelActivated()
                end
            end,
            onAbsoluteSizeChanged = u78,
            middleContent = function() -- Line: 142; upvalues: React (upval), ProductDetails (upval), a1 (val)
                return React.createElement(
                    ProductDetails,
                    {
                        isPortrait = false,
                        layoutOrder = 1,
                        itemIcon = a1.product.itemIcon,
                        itemName = a1.product.itemName,
                    }
                )
            end,
            buttonStackInfo = {
                forcedFillDirection = Enum.FillDirection.Vertical,
                disableGamepadRefs = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else true,
                buttons = {
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            isDisabled = a1.buttons.isDisabled,
                            isDelayedInput = a1.buttons.buyItemIsDelayedInput,
                            enableInputDelayed = a1.buttons.buyItemEnableInputDelayed,
                            onActivated = a1.buttons.buyItemActivated,
                            text = v6,
                            inputIcon = a1.buttons.buyItemControllerIcon,
                            buttonRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else v3,
                        },
                    },
                },
            },
            footerContent = function() -- Line: 170; upvalues: a1 (val), React (upval), Text (upval), u71 (ref), u87 (ref), u78 (ref)
                if not a1.balanceAmountValid then
                    return React.None
                end

                return React.createElement(
                    Text,
                    {
                        tag = "content-muted text-caption-small align-x-center text-wrap",
                        Text = u71,
                        Size = UDim2.new(1, 0, 0, u87),
                        onAbsoluteSizeChanged = u78,
                    }
                )
            end,
        }
    ))
end

return function(a1)
    -- Line: 185
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: ProductPurchaseModal (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {ProductPurchaseModal = React.createElement(ProductPurchaseModal, a1)}
    )
end