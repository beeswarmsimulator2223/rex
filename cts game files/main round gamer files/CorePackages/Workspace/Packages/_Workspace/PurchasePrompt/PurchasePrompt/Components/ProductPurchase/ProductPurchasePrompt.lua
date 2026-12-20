-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.ProductPurchase.ProductPurchasePrompt
-- Decompile time: 20.47 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local React = require(Parent.React)
local useMemo = React.useMemo
local useEffect = React.useEffect
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local LocalizationService = game:GetService("LocalizationService")
local Localization_2 = require(Parent.Localization)
local LocalizationProvider = Localization_2.LocalizationProvider
local Localization = (require(Parent.RobloxAppLocales)).Localization
local useLocalization = Localization_2.Hooks.useLocalization
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local IAPExperience = require(Parent.IAPExperience)
local formatEconomicRestrictionText = IAPExperience.Utility.formatEconomicRestrictionText
local addEconomicRestrictionKeysToLocalization = IAPExperience.Utility.addEconomicRestrictionKeysToLocalization
local formatTextWithParams = require(PurchasePrompt.Utils.formatTextWithParams)
local EconomicRestrictionsCounter = IAPExperience.Counters.EconomicRestrictionsCounter
local UniversalEconomicRestrictionsCounter = EconomicRestrictionsCounter.UniversalEconomicRestrictionsCounter
local EconomicRestrictionsSurface = EconomicRestrictionsCounter.EconomicRestrictionsSurface
local ProductPurchasePromptCounter = IAPExperience.Counters.ProductPurchasePromptCounter.ProductPurchasePromptCounter
local default = require(Parent.LoggingProtocol).default
local FFlagPurchaseModalTimedOptionExtension = require(Parent.SharedFlags).FFlagPurchaseModalTimedOptionExtension
local UnifiedPurchaseCompletionModal = IAPExperience.UnifiedPurchaseCompletionModal
local UnifiedPurchaseCompletionModalV2 = IAPExperience.UnifiedPurchaseCompletionModalV2

require(PurchasePrompt.Flags.FFlagFixPurchasingErrorCounter)
require(PurchasePrompt.Flags.FFlagAddSurfaceAndProductTypeToPromptCounter)

local logProductPurchasePromptCounter = require(PurchasePrompt.Utils.logProductPurchasePromptCounter)
local FFlagAddCenterDialogForUnifiedPurchaseModal_2 = require(Parent.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local AppContext = require(PurchasePrompt.Utils.AppContext)
local FFlagAddCenterDialogForUnifiedPurchaseModal = require(Parent.SharedFlags).FFlagAddCenterDialogForUnifiedPurchaseModal
local FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase = require(Parent.SharedFlags).FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase

local function getPurchaseErrorText(a1, a2)
    -- Line: 72
    -- upvalues: PurchaseError (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    if a2 == PurchaseError.CannotGetBalance then
        return a1.PurchaseErrorCannotGetBalanceText
    end

    if a2 == PurchaseError.CannotGetItemPrice then
        return a1.PurchaseErrorCannotGetItemPriceText
    end

    if a2 == PurchaseError.NotForSale then
        return a1.PurchaseErrorNotForSaleText
    end

    if a2 == PurchaseError.NotForSaleHere then
        return a1.PurchaseErrorNotForSaleHereText
    end

    if a2 == PurchaseError.AlreadyOwn then
        return a1.PurchaseErrorAlreadyOwnText
    end

    if a2 == PurchaseError.Under13 then
        return a1.PurchaseErrorUnder13Text
    end

    if a2 == PurchaseError.Limited then
        return a1.PurchaseErrorLimitedText
    end

    if a2 == PurchaseError.ThirdPartyDisabled then
        return a1.PurchaseErrorThirdPartyDisabledText
    end

    if a2 == PurchaseError.NotEnoughRobux then
        return a1.PurchaseErrorNotEnoughRobuxText
    end

    if a2 == PurchaseError.NotEnoughRobuxXbox then
        return a1.PurchaseErrorNotEnoughRobuxXboxText
    end

    if a2 == PurchaseError.NotEnoughRobuxNoUpsell then
        return a1.PurchaseErrorNotEnoughRobuxNoUpsellText
    end

    if a2 == PurchaseError.TwoFactorNeeded then
        return a1.PurchaseErrorTwoFactorNeededText
    end

    if a2 == PurchaseError.TwoFactorNeededSettings then
        return a1.PurchaseErrorTwoFactorNeededSettingsText
    end

    if a2 == PurchaseError.UnknownFailure then
        return a1.PurchaseErrorUnknownFailureText
    end

    if a2 == PurchaseError.UnknownFailureNoItemName then
        return a1.PurchaseErrorUnknownFailureNoItemNameText
    end

    if a2 == PurchaseError.PurchaseDisabled then
        return a1.PurchaseErrorPurchaseDisabledText
    end

    if a2 == PurchaseError.InvalidFunds then
        return a1.PurchaseErrorInvalidFundsText
    end

    if a2 == PurchaseError.InvalidFundsUnknown then
        return a1.PurchaseErrorInvalidFundsUnknownText
    end

    if a2 == PurchaseError.PremiumOnly then
        return a1.PurchaseErrorPremiumOnlyText
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a2 == PurchaseError.VIPServerUnavailable then
        return a1.PurchaseErrorVIPServerUnavailableText
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a2 == PurchaseError.UnsupportedInStudio then
        return a1.PurchaseErrorUnsupportedInStudioText
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a2 == PurchaseError.VIPServerTooManyFreeServersOnGame then
        return a1.PurchaseErrorVIPServerTooManyFreeServersOnGameText
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase
        and a2 == PurchaseError.VIPServerTooManyTotalActiveFreeServers then
        return a1.PurchaseErrorVIPServerTooManyTotalActiveFreeServersText
    end

    return a1.PurchaseErrorUnknownFailureNoItemNameText
end

local function getModalContent(a1, a2)
    -- Line: 130
    -- upvalues: PromptState (val), FFlagPurchaseModalTimedOptionExtension (val), formatTextWithParams (val)
    -- upvalues: PurchaseError (val), formatEconomicRestrictionText (val)
    -- upvalues: FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (val), getPurchaseErrorText (val)
    -- types: a2: table
    local promptState = a2.promptState
    local purchaseError = a2.purchaseError
    local isGenericChallengeResponse = a2.isGenericChallengeResponse
    local productInfo = a2.productInfo

    if promptState == PromptState.PurchaseComplete then
        if not a2.useUnifiedPurchaseCompletionModal then
            return {
                messageText = formatTextWithParams(
                    a1.PurchaseCompleteSucceededText,
                    {ITEM_NAME = a2.productInfo.name}
                ),
                titleText = a1.BuyItemTitle,
            }
        end

        if a2.isMultiItem then
            return {
                messageText = a1.MultiItemPurchaseCompleteBody,
                titleText = a1.PurchaseCompleteTitle,
            }
        end

        if FFlagPurchaseModalTimedOptionExtension and a2.completionMessage then
            return {messageText = a2.completionMessage, titleText = a1.PurchaseCompleteTitle}
        end

        return {
            messageText = formatTextWithParams(
                a1.PurchaseCompleteBody,
                {ITEM_NAME = a2.productInfo.name}
            ),
            titleText = a1.PurchaseCompleteTitle,
        }
    end

    if promptState == PromptState.U13PaymentModal then
        return {messageText = a1.ScaryModalOneText, titleText = a1.BuyItemTitle}
    end

    if promptState == PromptState.U13MonthlyThreshold1Modal then
        return {messageText = a1.ScaryModalTwoText, titleText = a1.BuyItemTitle}
    end

    if promptState == PromptState.U13MonthlyThreshold2Modal then
        return {messageText = a1.ScaryModalParentalText, titleText = a1.BuyItemTitle}
    end

    if promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
        return {messageText = a1.ParentalConsentText, titleText = a1.BuyItemTitle}
    end

    if promptState ~= PromptState.Error then
        return {
            messageText = a1.PurchaseErrorUnknownFailureNoItemNameText,
            titleText = a1.ErrorTitle,
        }
    end

    if purchaseError == PurchaseError.UnknownFailure then
        return {
            messageText = formatTextWithParams(
                a1.PurchaseErrorUnknownFailureText,
                {ITEM_NAME = productInfo.name}
            ),
            titleText = a1.ErrorTitle,
        }
    end

    if purchaseError ~= PurchaseError.TwoFactorNeededSettings
        and not isGenericChallengeResponse(purchaseError) then
        if purchaseError == PurchaseError.EconomicRestriction then
            return {
                messageText = formatEconomicRestrictionText(
                    a1,
                    {
                        violationType = a2.economicRestrictionError.violationType,
                        timeoutMinutes = a2.economicRestrictionError.timeoutMinutes,
                    },
                    true
                ),
                titleText = a1.ErrorTitle,
            }
        end

        if FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase
            and purchaseError == PurchaseError.PendingProductsLimitExceeded then
            return {
                messageText = a1.DevProductPendingProductsLimitExceededMessageText,
                titleText = a1.DevProductPendingProductsLimitExceededTitleText,
            }
        end

        return {
            messageText = getPurchaseErrorText(a1, purchaseError),
            titleText = a1.ErrorTitle,
        }
    end

    return {messageText = a1.Enable2SVLogoutText, titleText = a1.ErrorTitle}
end

local function getButtonStackInfo(a1, a2) -- Line: 226; upvalues: ButtonType (val); types: a1: table
    if not a1.includeCancelButton then
        return {
            {
                buttonType = ButtonType.PrimarySystem,
                props = {
                    onActivated = a1.confirmButtonPressed,
                    text = a2.OkButtonText,
                    inputIcon = if not a1.isGamepadEnabled then
                        nil
                    else
                        "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
                },
            },
        }
    end

    return {
        {
            props = {
                onActivated = a1.cancelButtonPressed,
                text = a2.CancelPurchaseText,
                inputIcon = if not a1.isGamepadEnabled then
                    nil
                else
                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png",
            },
        },
        {
            buttonType = ButtonType.PrimarySystem,
            props = {
                onActivated = a1.confirmButtonPressed,
                text = a2.OkButtonText,
                inputIcon = if not a1.isGamepadEnabled then
                    nil
                else
                    "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
            },
        },
    }
end

local function ProductPurchasePrompt(a1)
    -- Line: 261
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase (val)
    -- upvalues: addEconomicRestrictionKeysToLocalization (val), useLocalization (val), useMemo (val)
    -- upvalues: getModalContent (val), useEffect (val), logProductPurchasePromptCounter (val), PurchaseError (val)
    -- upvalues: default (val), UniversalEconomicRestrictionsCounter (val), EconomicRestrictionsSurface (val)
    -- upvalues: PromptState (val), FFlagAddCenterDialogForUnifiedPurchaseModal (val), AppContext (val), React (val)
    -- upvalues: UnifiedPurchaseCompletionModalV2 (val), UnifiedPurchaseCompletionModal (val), InteractiveAlert (val)
    -- upvalues: getButtonStackInfo (val)
    -- types: a1: table
    local v1 = {
        PurchaseCompleteTitle = "IAPExperience.PurchasePrompt.Title.PurchaseCompleted",
        PurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseCompleted",
        PurchaseCompleteSucceededText = "CoreScripts.PurchasePrompt.PurchaseMessage.Succeeded",
        BuyItemTitle = "CoreScripts.PurchasePrompt.Title.BuyItem",
        VerificationRequiredTitle = "CoreScripts.PurchasePrompt.Title.VerificationRequired",
        OkButtonText = "CoreScripts.PurchasePrompt.Button.OK",
        SettingsButtonText = "CoreScripts.PurchasePrompt.Button.Settings",
        CancelPurchaseText = "CoreScripts.PurchasePrompt.CancelPurchase.Cancel",
        ErrorTitle = "CoreScripts.PremiumModal.Title.Error",
        ScaryModalOneText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalOne",
        ScaryModalTwoText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalTwo",
        ScaryModalParentalText = "CoreScripts.PurchasePrompt.PurchaseDetails.ScaryModalParental",
        Enable2SVLogoutText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SVLogout",
        PurchaseErrorCannotGetBalanceText = "CoreScripts.PurchasePrompt.PurchaseFailed.CannotGetBalance",
        PurchaseErrorCannotGetItemPriceText = "CoreScripts.PurchasePrompt.PurchaseFailed.CannotGetItemPrice",
        PurchaseErrorNotForSaleText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotForSale",
        PurchaseErrorNotForSaleHereText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotForSaleHere",
        PurchaseErrorAlreadyOwnText = "CoreScripts.PurchasePrompt.PurchaseFailed.AlreadyOwn",
        PurchaseErrorUnder13Text = "CoreScripts.PurchasePrompt.PurchaseFailed.Under13",
        PurchaseErrorLimitedText = "CoreScripts.PurchasePrompt.PurchaseFailed.Limited",
        PurchaseErrorThirdPartyDisabledText = "CoreScripts.PurchasePrompt.PurchaseFailed.ThirdPartyDisabled",
        PurchaseErrorNotEnoughRobuxText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobux",
        PurchaseErrorNotEnoughRobuxXboxText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobuxXbox",
        PurchaseErrorNotEnoughRobuxNoUpsellText = "CoreScripts.PurchasePrompt.PurchaseFailed.NotEnoughRobuxNoUpsell",
        PurchaseErrorTwoFactorNeededText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SV",
        PurchaseErrorTwoFactorNeededSettingsText = "CoreScripts.PurchasePrompt.PurchaseFailed.Enable2SV",
        PurchaseErrorUnknownFailureText = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailure",
        PurchaseErrorUnknownFailureNoItemNameText = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        PurchaseErrorPurchaseDisabledText = "CoreScripts.PurchasePrompt.PurchaseFailed.PurchaseDisabled",
        PurchaseErrorInvalidFundsText = "CoreScripts.PurchasePrompt.PurchaseFailed.InvalidFunds",
        PurchaseErrorInvalidFundsUnknownText = "CoreScripts.PurchasePrompt.PurchaseFailed.InvalidFunds",
        PurchaseErrorPremiumOnlyText = "CoreScripts.PurchasePrompt.PurchaseFailed.PremiumOnly",
        PurchaseErrorVIPServerUnavailableText = "Feature.PrivateServers.Description.VipServersNotSupported",
        PurchaseErrorUnsupportedInStudioText = "Feature.PrivateServers.Description.PrivateServerPurchaseUnavailableInStudio",
        PurchaseErrorVIPServerTooManyFreeServersOnGameText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            "Feature.VIPServer.Message.TooManyFreeServersOnGame",
        PurchaseErrorVIPServerTooManyTotalActiveFreeServersText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
            nil
        else
            "Feature.VIPServer.Message.TooManyTotalActiveFreeServers",
        DevProductPendingProductsLimitExceededTitleText = if not FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase then
            nil
        else
            "Purchasing.PurchaseDialog.Heading.PendingDeveloperProductLimitReached",
        DevProductPendingProductsLimitExceededMessageText = if not FFlagEnableDevProductPendingProductsLimitExceededInUnifiedPurchase then
            nil
        else
            "Purchasing.PurchaseDialog.Message.PendingDeveloperProductLimitReached",
        MultiItemPurchaseCompleteBody = "IAPExperience.PurchasePrompt.Body.PurchaseItemsSuccess",
    }
    addEconomicRestrictionKeysToLocalization(v1)

    local u62 = useLocalization(v1)
    local v2 = {a1}
    local v3 = useMemo(
        function() -- Line: 315; upvalues: getModalContent (upval), u62 (val), a1 (val)
            return (getModalContent(u62, a1))
        end,
        v2
    )
    local v4 = {a1.purchaseError}

    useEffect(
        function()
            -- Line: 319
            -- upvalues: logProductPurchasePromptCounter (upval), a1 (val), PurchaseError (upval), default (upval)
            -- upvalues: UniversalEconomicRestrictionsCounter (upval), EconomicRestrictionsSurface (upval)
            logProductPurchasePromptCounter(a1.promptState, a1.purchaseError, a1.surface, a1.productType)

            if a1.purchaseError == PurchaseError.EconomicRestriction then
                default:logRobloxTelemetryCounter(
                    UniversalEconomicRestrictionsCounter,
                    1,
                    {
                        surface = EconomicRestrictionsSurface.InExperience,
                        failureReason = tostring(a1.economicRestrictionError.violationType),
                    }
                )
            end
        end,
        v4
    )

    if not a1.useUnifiedPurchaseCompletionModal then
        return React.createElement(
            InteractiveAlert,
            {
                screenSize = a1.screenSize,
                title = v3.titleText,
                titleIcon = a1.titleIcon,
                bodyText = v3.messageText,
                buttonStackInfo = {buttons = getButtonStackInfo(a1, u62)},
            }
        )
    end

    local launchAfterPurchaseButtonPressed = a1.launchAfterPurchaseButtonPressed
    v2 = false

    if launchAfterPurchaseButtonPressed ~= nil then
        v2 = a1.promptState == PromptState.PurchaseComplete
    end

    v4 = {text = u62.OkButtonText}
    v4.onActivated = if launchAfterPurchaseButtonPressed == nil then
        a1.confirmButtonPressed
    else
        if a1.promptState ~= PromptState.PurchaseComplete then
            a1.confirmButtonPressed
        else
            launchAfterPurchaseButtonPressed
    v4.onClose = a1.cancelButtonPressed
    v4.onShown = if not v2 then nil else a1.launchAfterPurchaseButtonShown

    if FFlagAddCenterDialogForUnifiedPurchaseModal
        and AppContext.get() == AppContext.Enum.IN_APP then
        return React.createElement(
            UnifiedPurchaseCompletionModalV2,
            {
                title = v3.titleText,
                isError = a1.promptState ~= PromptState.PurchaseComplete,
                bodyText = v3.messageText,
                buttons = v4,
                enableLaunchAfterPurchase = v2,
            }
        )
    end

    return React.createElement(
        UnifiedPurchaseCompletionModal,
        {
            title = v3.titleText,
            isError = a1.promptState ~= PromptState.PurchaseComplete,
            bodyText = v3.messageText,
            buttons = v4,
            enableLaunchAfterPurchase = v2,
        }
    )
end

return function(a1)
    -- Line: 375
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: ProductPurchasePrompt (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {ProductPurchasePrompt = React.createElement(ProductPurchasePrompt, a1)}
    )
end