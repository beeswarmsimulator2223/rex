-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.UpsellContainer
-- Decompile time: 7.86 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local usePhoneVerificationUpsellProps = require(PhoneUpsell.Components.usePhoneVerificationUpsellProps)
local React = require(Parent.React)
local Roact = require(Parent.Roact)

require(Parent.LuauPolyfill)

local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local PhoneVerificationUpsellState = require(PhoneUpsell.Components.PhoneVerificationUpsellState)
local EntryView = require(PhoneUpsell.Components.EntryView)
local AddPhoneView = require(PhoneUpsell.Components.AddPhoneView)
local VerifyPhoneView = require(PhoneUpsell.Components.VerifyPhoneView)
local PhoneVerificationStatusOverlay = require(PhoneUpsell.Components.PhoneVerificationStatusOverlay)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell = require(PhoneUpsell.Flags.GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell)
local GetFFlagPhoneUseParentSizeForScreenSize = require(PhoneUpsell.Flags.GetFFlagPhoneUseParentSizeForScreenSize)
local GetFFlagDisableVerifyPhoneViewOnSuccess = require(PhoneUpsell.Flags.GetFFlagDisableVerifyPhoneViewOnSuccess)
local GetFFlagFixIosOtpAutofill = require(PhoneUpsell.Flags.GetFFlagFixIosOtpAutofill)
local FFlagHomePhoneVerificationUpsellNewCopy = (require(Parent.SharedFlags)).FFlagHomePhoneVerificationUpsellNewCopy

local function v1() -- Line: 107
end

local u70 = {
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

function u70.showWebpage(a1) -- Line: 125
end

return function(a1)
    -- Line: 128
    -- upvalues: mergeProps (val), u70 (val), usePhoneVerificationUpsellProps (val), React (val), Loading (val)
    -- upvalues: IconSize (val), GetFFlagPhoneUseParentSizeForScreenSize (val), Roact (val)
    -- upvalues: PhoneVerificationUpsellState (val), EntryView (val), AddPhoneView (val)
    -- upvalues: GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell (val), FFlagHomePhoneVerificationUpsellNewCopy (val)
    -- upvalues: VerifyPhoneView (val), GetFFlagDisableVerifyPhoneViewOnSuccess (val), GetFFlagFixIosOtpAutofill (val)
    -- upvalues: PhoneVerificationStatusOverlay (val)
    -- types: a1: table
    local v1, v2
    local v3 = mergeProps(u70, a1)
    local u7 = usePhoneVerificationUpsellProps(v3)
    local v4 = React.createElement(
        Loading,
        {
            size = IconSize.Large,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
    local createElement_2 = React.createElement
    local Fragment = if not GetFFlagPhoneUseParentSizeForScreenSize() then React.Fragment else "Frame"

    if not GetFFlagPhoneUseParentSizeForScreenSize() then
        v2 = nil
    else
        v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}

        v2[Roact.Change.AbsoluteSize] = function(a1) -- Line: 145; upvalues: u7 (val)
            u7.setParentSize(a1.AbsoluteSize)
        end
    end

    local v5 = {}
    local entryConfig = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.Entry then
        entryConfig = v3.entryConfig
            and React.createElement(
                EntryView,
                {
                    screenSize = u7.screenSize,
                    onClose = u7.handleCloseClick,
                    titleKey = v3.entryConfig.titleKey,
                    descriptionKey = v3.entryConfig.descriptionKey,
                    buttonKey = v3.entryConfig.buttonKey,
                    onButtonClick = u7.proceedToAddPhone,
                    extraButtonKey = v3.entryConfig.extraButtonConfig.extraButtonKey,
                    onExtraButtonClick = v3.entryConfig.extraButtonConfig.onExtraButtonClick,
                }
            )
    end

    v5.Entry = entryConfig
    local v6 = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.AddPhone then
        local createElement_4 = React.createElement
        v1 = {
            screenSize = u7.screenSize,
            countryCode = u7.countryCode,
            setCountryCode = u7.setCountryCode,
            phoneNumber = u7.phoneNumber,
            errorMessage = u7.addPhoneErrorMessage,
            isDisabled = u7.isDisabled,
            onPhoneNumberTextChange = u7.onPhoneNumberTextChange,
            onSetPhoneNumber = u7.handleSetPhone,
            onClose = u7.handleCloseClick,
            onTermsOfUseClick = u7.navigateToSMSTerms,
            onPrivacyPolicyClick = u7.navigateToPrivacy,
            onPhoneInputFocus = u7.onPhoneInputFocus,
            onCountryCodeSelectorClick = u7.onCountryCodeSelectorClick,
            isKeyboardShowing = u7.isKeyboardShowing,
            keyboardHeight = u7.onScreenKeyboardHeight,
        }
        local isPhoneNumberTextTypeEnabled = GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell()
            and u7.isPhoneNumberTextTypeEnabled
        v1.usePhoneNumberTextType = isPhoneNumberTextTypeEnabled
        v1.titleKey = v3.addPhoneTitleKey
        v1.descriptionKey = v3.addPhoneDescriptionKey
        v1.buttonKey = v3.addPhoneButtonKey
        v1.legalTextKey = v3.addPhoneLegalTextKey
        v1.extraButtonKey = v3.extraButtonTextKey
        v1.onExtraButtonClick = v3.onExtraButtonClick
        v1.alwaysShowLegalText = v3.alwaysShowAddPhoneLegalText
        v1.requireLegalTextCheckbox = v3.requireAddPhoneLegalTextCheckbox
        v1.disableLegalText = v3.disableLegalText
        v1.shouldShowVerificationText = if not FFlagHomePhoneVerificationUpsellNewCopy then
            nil
        else
            v3.shouldShowVerificationText
        v6 = createElement_4(AddPhoneView, v1)
    end

    v5.AddPhone = v6
    v6 = false

    if u7.phoneUpsellState == PhoneVerificationUpsellState.VerifyPhone then
        local createElement_5 = React.createElement
        v1 = {
            screenSize = u7.screenSize,
            phoneNumber = u7.phoneNumber,
            prefix = u7.countryCode.prefix,
            code = u7.code,
            errorMessage = u7.verifyPhoneErrorMessage,
            isDisabled = if not GetFFlagDisableVerifyPhoneViewOnSuccess() then nil else u7.isDisabled,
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
        v1.useOTPInputType = isOTPInputTypeEnabled
        v1.extraButtonKey = v3.verifyPhoneExtraButtonKey
        v1.onExtraButtonClick = v3.onVerifyPhoneExtraButtonClick
        v6 = createElement_5(VerifyPhoneView, v1)
    end

    v5.VerifyPhone = v6
    local isLoading = u7.isLoading
        and React.createElement(
            PhoneVerificationStatusOverlay,
            {image = v4, text = u7.verifyingKey}
        )
    v5.LoadingOverlay = isLoading

    return createElement_2(Fragment, v2, v5)
end