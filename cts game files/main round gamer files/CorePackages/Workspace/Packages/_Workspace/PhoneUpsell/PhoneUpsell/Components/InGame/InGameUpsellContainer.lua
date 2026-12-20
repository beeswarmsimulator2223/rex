-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.InGame.InGameUpsellContainer
-- Decompile time: 7.15 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local usePhoneVerificationUpsellProps = require(PhoneUpsell.Components.usePhoneVerificationUpsellProps)
local React = require(Parent.React)
local Roact = require(Parent.Roact)

require(Parent.LuauPolyfill)

local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local PhoneVerificationUpsellState = require(PhoneUpsell.Components.PhoneVerificationUpsellState)
local InGameEntryView = require(PhoneUpsell.Components.InGame.InGameEntryView)
local InGameAddPhoneView = require(PhoneUpsell.Components.InGame.InGameAddPhoneView)
local InGameVerifyPhoneView = require(PhoneUpsell.Components.InGame.InGameVerifyPhoneView)
local GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell = require(PhoneUpsell.Flags.GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell)
local GetFFlagPhoneUseParentSizeForScreenSize = require(PhoneUpsell.Flags.GetFFlagPhoneUseParentSizeForScreenSize)
local GetFFlagFixIosOtpAutofill = require(PhoneUpsell.Flags.GetFFlagFixIosOtpAutofill)

local function v1() -- Line: 85
end

local u55 = {
    origin = "",
    eventContext = "",
    addPhoneTitleKey = "Feature.VerificationUpsell.Action.AddPhone",
    addPhoneDescriptionKey = "Feature.VerificationUpsell.Description.VerificationCodeSmsFeesMayApply",
    extraButtonTextKey = "",
    shouldAutofillAndroidPhoneNumberAtLaunch = false,
    isOTPInputTypeEnabled = false,
    isPhoneNumberTextTypeEnabled = false,
    alwaysShowAddPhoneLegalText = false,
    requireAddPhoneLegalTextCheckbox = false,
    onSuccess = v1,
    onFailure = v1,
    onCancelled = v1,
    onExtraButtonClick = v1,
    closeUpsell = v1,
}

function u55.showWebpage(a1) -- Line: 103
end

return function(a1)
    -- Line: 106
    -- upvalues: mergeProps (val), u55 (val), usePhoneVerificationUpsellProps (val), React (val)
    -- upvalues: GetFFlagPhoneUseParentSizeForScreenSize (val), Roact (val), PhoneVerificationUpsellState (val)
    -- upvalues: InGameEntryView (val), InGameAddPhoneView (val), GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell (val)
    -- upvalues: InGameVerifyPhoneView (val), GetFFlagFixIosOtpAutofill (val)
    -- types: a1: table
    local v1, v2
    local v3 = mergeProps(u55, a1)
    local u7 = usePhoneVerificationUpsellProps(v3)
    local createElement = React.createElement
    local Fragment = if not GetFFlagPhoneUseParentSizeForScreenSize() then React.Fragment else "Frame"

    if not GetFFlagPhoneUseParentSizeForScreenSize() then
        v1 = nil
    else
        v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}

        v1[Roact.Change.AbsoluteSize] = function(a1) -- Line: 117; upvalues: u7 (val)
            u7.setParentSize(a1.AbsoluteSize)
        end
    end

    local v4 = {}
    local entryConfig = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.Entry then
        entryConfig = v3.entryConfig
            and React.createElement(
                InGameEntryView,
                {
                    screenSize = u7.screenSize,
                    onClose = u7.handleCloseClick,
                    titleKey = v3.entryConfig.titleKey,
                    descriptionKey = v3.entryConfig.descriptionKey,
                    buttonKey = v3.entryConfig.buttonKey,
                    onButtonClick = u7.proceedToAddPhone,
                    extraButtonKey = v3.entryConfig.extraButtonConfig.extraButtonKey,
                    onExtraButtonClick = v3.closeUpsell,
                    countryCode = u7.countryCode,
                    onTermsOfUseClick = u7.navigateToSMSTerms,
                    onPrivacyPolicyClick = u7.navigateToPrivacy,
                    legalTextKey = v3.entryConfig.legalTextKey,
                }
            )
    end

    v4.Entry = entryConfig
    local v5 = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.AddPhone then
        local createElement_3 = React.createElement
        v2 = {
            extraButtonKey = "Feature.VerificationUpsell.Action.NotNow",
            screenSize = u7.screenSize,
            countryCode = u7.countryCode,
            setCountryCode = u7.setCountryCode,
            phoneNumber = u7.phoneNumber,
            errorMessage = u7.addPhoneErrorMessage,
            isDisabled = u7.isDisabled,
            onPhoneNumberTextChange = u7.onPhoneNumberTextChange,
            onSetPhoneNumber = u7.handleSetPhone,
            onClose = u7.handleCloseClick,
            onCountryCodeSelectorClick = u7.onCountryCodeSelectorClick,
            isKeyboardShowing = u7.isKeyboardShowing,
            keyboardHeight = u7.onScreenKeyboardHeight,
            titleKey = v3.addPhoneTitleKey,
            buttonKey = v3.addPhoneButtonKey,
            onExtraButtonClick = v3.closeUpsell,
        }
        local isPhoneNumberTextTypeEnabled = GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell()
            and u7.isPhoneNumberTextTypeEnabled
        v2.usePhoneNumberTextType = isPhoneNumberTextTypeEnabled
        v2.descriptionKey = v3.addPhoneDescriptionKey
        v2.legalTextKey = v3.addPhoneLegalTextKey
        v2.onPhoneInputFocus = u7.onPhoneInputFocus
        v5 = createElement_3(InGameAddPhoneView, v2)
    end

    v4.AddPhone = v5
    v5 = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.VerifyPhone then
        local createElement_4 = React.createElement
        v2 = {
            extraButtonKey = "Feature.VerificationUpsell.Action.EditPhoneNumber",
            screenSize = u7.screenSize,
            phoneNumber = u7.phoneNumber,
            prefix = u7.countryCode.prefix,
            code = u7.code,
            errorMessage = u7.verifyPhoneErrorMessage,
            onCodeTextChange = u7.onCodeTextChange,
            onResendPhoneCode = u7.handleResendCode,
            onClose = u7.handleCloseClick,
            returnToAddPhone = u7.returnToAddPhone,
            onCodeInputFocus = u7.onCodeInputFocus,
            isKeyboardShowing = u7.isKeyboardShowing,
            keyboardHeight = u7.onScreenKeyboardHeight,
        }
        local isOTPInputTypeEnabled = if not GetFFlagFixIosOtpAutofill() then
            v3.isOTPInputTypeEnabled
        else
            u7.isOTPInputTypeEnabled
        v2.useOTPInputType = isOTPInputTypeEnabled
        v2.onExtraButtonClick = u7.returnToAddPhone
        v5 = createElement_4(InGameVerifyPhoneView, v2)
    end

    v4.VerifyPhone = v5

    return createElement(Fragment, v1, v4)
end