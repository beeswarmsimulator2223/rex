-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.PhoneVerificationUpsellOverlay
-- Decompile time: 47.54 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStore = require(Parent.AuthCommon).Stores.GetCountryCodeListStore

require(Parent.LuauPolyfill)

local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local EventStreamConstants = require(PhoneUpsell.DuplicateAnalytics.EventStreamConstants)
local RoactAnalyticsAuthEvents = require(PhoneUpsell.DuplicateAnalytics.RoactAnalyticsAuthEvents)
local debounce = require(PhoneUpsell.Utils.debounce)
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local PhoneVerificationUpsellState = require(PhoneUpsell.Components.PhoneVerificationUpsellState)
local EntryView = require(PhoneUpsell.Components.EntryView)
local AddPhoneView = require(PhoneUpsell.Components.AddPhoneView)
local VerifyPhoneView = require(PhoneUpsell.Components.VerifyPhoneView)
local PhoneVerificationStatusOverlay = require(PhoneUpsell.Components.PhoneVerificationStatusOverlay)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SetPhoneNumber = require(PhoneUpsell.Thunks.SetPhoneNumber)
local VerifyPhoneCode = require(PhoneUpsell.Thunks.VerifyPhoneCode)
local ResendPhoneCode = require(PhoneUpsell.Thunks.ResendPhoneCode)
local SetIsPhoneVerified = require(Parent.ContactImporter).Actions.SetIsPhoneVerified
local GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix = require(PhoneUpsell.Utils.GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local GetFStringAndroidPhoneVerificationLayer = require(Parent.SharedFlags).GetFStringAndroidPhoneVerificationLayer
local GetFStringIOSPhoneVerificationLayer = require(Parent.SharedFlags).GetFStringIOSPhoneVerificationLayer
local GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell = require(PhoneUpsell.Flags.GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell)
local GetFFlagPhoneUseParentSizeForScreenSize = require(PhoneUpsell.Flags.GetFFlagPhoneUseParentSizeForScreenSize)
local IdentityProtocol = (require(Parent.IdentityProtocol)).IdentityProtocol
local u144 = {name = "United States", code = "US", prefix = "1", localizedName = "United States"}

local function v1() -- Line: 146
end

local u146 = {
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

function u146.showWebpage(a1) -- Line: 164
end

local connect = RoactRodux.connect
local u172 = connect(
    if not FFlagUseSignalsForCountryCodeList then
        function(a1, a2) -- Line: 712
            return {countryCodeList = a1.CountryCodeList}
        end
    else
        nil,
    function(a1)
        -- Line: 717
        -- upvalues: SetPhoneNumber (val), VerifyPhoneCode (val), ResendPhoneCode (val), SetIsPhoneVerified (val)
        return {
            setPhoneNumber = function(a1_2, a2, a3, a4) -- Line: 719; upvalues: a1 (val), SetPhoneNumber (upval)
                return a1(SetPhoneNumber(a1_2, a2, a3, a4, nil))
            end,
            verifyPhoneCode = function(a1_2, a2) -- Line: 722; upvalues: a1 (val), VerifyPhoneCode (upval)
                return a1(VerifyPhoneCode(a1_2, a2))
            end,
            resendPhoneCode = function(a1_2) -- Line: 725; upvalues: a1 (val), ResendPhoneCode (upval)
                return a1(ResendPhoneCode(a1_2))
            end,
            setIsPhoneVerified = function(a1_2) -- Line: 728; upvalues: a1 (val), SetIsPhoneVerified (upval)
                return a1(SetIsPhoneVerified(a1_2))
            end,
        }
    end
)(function(a1)
    -- Line: 167
    -- upvalues: mergeProps (val), u146 (val), React (val), PhoneVerificationUpsellState (val), u144 (val)
    -- upvalues: useLocalization (val), IdentityProtocol (val)
    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (val), UserInputService (val), useSelector (val)
    -- upvalues: EventStreamConstants (val), debounce (val), Loading (val), IconSize (val)
    -- upvalues: GetFFlagPhoneUseParentSizeForScreenSize (val), Roact (val), EntryView (val), AddPhoneView (val)
    -- upvalues: GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell (val), VerifyPhoneView (val)
    -- upvalues: PhoneVerificationStatusOverlay (val)
    -- types: a1: table
    local v1
    local u4 = mergeProps(u146, a1)
    local u14, u15 = React.useState(if not u4.entryConfig then PhoneVerificationUpsellState.AddPhone else PhoneVerificationUpsellState.Entry)
    local u19, u20 = React.useState("")
    local u24, u25 = React.useState(u144)
    local u29, u30 = React.useState(false)
    local u34, u35 = React.useState("")
    local u39, u40 = React.useState("")
    local v2, u45 = React.useState("")
    local v3, u50 = React.useState("")
    local v4 = React.useState(false)
    local u59, u60 = React.useState(false)
    local u64, u65 = React.useState(false)
    local v5, u70 = React.useState(false)
    local v6, u75 = React.useState(0)
    local v7, u83 = React.useState(Vector2.new(400, 400))
    local u87 = React.useRef(false)
    local u90 = useLocalization({
        verifyingKey = "Feature.VerificationUpsell.Label.Verifying",
        invalidPhoneFormatKey = "Feature.VerificationUpsell.Response.ErrorPhoneFormatInvalid",
        invalidPhoneNumberKey = "Feature.VerificationUpsell.Response.InvalidPhoneNumberError",
        invalidVerificationCodeKey = "Feature.VerificationUpsell.Message.InvalidSmsCode",
        tooManyAccountsKey = "Feature.VerificationUpsell.Response.PhoneHasTooManyAssociatedAccounts",
        tooManyAttemptsKey = "Feature.VerificationUpsell.Response.TooManyAttemptsTryAgainLater",
        genericErrorKey = "Feature.VerificationUpsell.Response.ErrorTryAgain",
    })
    local u91 = nil
    local useEffect = React.useEffect
    local v8 = {u4.countryCodeList, u29}

    useEffect(
        function() -- Line: 200; upvalues: u29 (val), u4 (val), u25 (val), u30 (val)
            if not u29 and u4.countryCodeList and #u4.countryCodeList > 0 then
                for i, j in u4.countryCodeList do
                    if j.isDefault then
                        u25(j)
                    end
                end

                u30(true)
            end
        end,
        v8
    )

    local function v9()
        -- Line: 212
        -- upvalues: IdentityProtocol (upval), u4 (val), u14 (val)
        -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (val), u144 (upval), u20 (val)
        local default = IdentityProtocol.default
        ;(default:supportsGetPhoneNumber()):andThen(function(a1)
            -- Line: 214
            -- upvalues: u4 (upval), u14 (upval), default (val)
            -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval), u144 (upval)
            -- upvalues: u20 (upval)
            -- types: a1: boolean?
            print("PhoneVerification: Autofill phone number supported: {}!", a1)

            if not a1 then
                return
            end

            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u14)

            local v1 = default:getPhoneNumber()

            if not v1 then
                return
            end

            v1:andThen(function(a1)
                -- Line: 230
                -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval), u144 (upval)
                -- upvalues: u4 (upval), u14 (upval), u20 (upval)
                -- types: a1: string?
                if a1 and a1 ~= "" then
                    local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u24.prefix)

                    if v1 == u144.prefix then
                        u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u14)
                    end

                    u20(v2)
                    u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u14)

                    return
                end

                u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u14)
            end)
        end)
    end

    local function v10() -- Line: 266; upvalues: IdentityProtocol (upval), u4 (val), u14 (val), u35 (val), u40 (val)
        local default = IdentityProtocol.default
        ;(default:supportsGetSMSOTP()):andThen(function(a1)
            -- Line: 268
            -- upvalues: u4 (upval), u14 (upval), default (val), u35 (upval), u40 (upval)
            -- types: a1: boolean?
            print("PhoneVerification: Autofill OTP supported: {}!", a1)

            if a1 then
                u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "codeAutofillEligible", "autofill", u4.origin, u14)

                local v1 = default:getSMSOTP()

                if v1 then
                    v1:andThen(function(a1)
                        -- Line: 280
                        -- upvalues: u35 (upval), u40 (upval), u4 (upval), u14 (upval)
                        -- types: a1: string?
                        if a1 and a1 ~= "" then
                            u35(a1)
                            u40(a1)
                            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "codeAutofillSuccess", "autofill", u4.origin, u14)
                        end
                    end)
                end
            end
        end)
    end

    local v11 = {u59}

    React.useEffect(
        function() -- Line: 298; upvalues: u87 (val), u59 (val)
            return function() -- Line: 299; upvalues: u87 (upval), u59 (upval)
                u87.current = u59
            end
        end,
        v11
    )

    React.useEffect(
        function()
            -- Line: 304
            -- upvalues: u91 (ref), UserInputService (upval), u70 (val), u75 (val), u4 (val)
            -- upvalues: PhoneVerificationUpsellState (upval), IdentityProtocol (upval), u14 (val)
            -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (val), u144 (upval)
            -- upvalues: u20 (val), u87 (val)
            u91 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 306
                -- upvalues: u70 (upval), UserInputService (upval), u75 (upval)
                u70(UserInputService.OnScreenKeyboardVisible)
                u75(UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0)
            end)
            u4.authEventAnalytics.reportModalShownWithSection(u4.eventContext, u4.origin, PhoneVerificationUpsellState.AddPhone)

            if u4.isAutofillPhoneNumberEnabled then
                local default = IdentityProtocol.default
                ;(default:supportsGetPhoneNumber()):andThen(function(a1)
                    -- Line: 214
                    -- upvalues: u4 (upval), u14 (upval), default (val)
                    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval)
                    -- upvalues: u144 (upval), u20 (upval)
                    -- types: a1: boolean?
                    print("PhoneVerification: Autofill phone number supported: {}!", a1)

                    if not a1 then
                        return
                    end

                    u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u14)

                    local v1 = default:getPhoneNumber()

                    if not v1 then
                        return
                    end

                    v1:andThen(function(a1)
                        -- Line: 230
                        -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval)
                        -- upvalues: u144 (upval), u4 (upval), u14 (upval), u20 (upval)
                        -- types: a1: string?
                        if a1 and a1 ~= "" then
                            local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u24.prefix)

                            if v1 == u144.prefix then
                                u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u14)
                            end

                            u20(v2)
                            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u14)

                            return
                        end

                        u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u14)
                    end)
                end)
            end

            return function() -- Line: 321; upvalues: u91 (upval), u87 (upval), u4 (upval)
                if u91 then
                    u91:Disconnect()
                end

                u91 = nil

                if not u87.current then
                    u4.onCancelled()
                end
            end
        end,
        {}
    )

    v8 = useSelector(function(a1) -- Line: 332
        return a1.ScreenSize
    end)

    local function handleCloseClick() -- Line: 336; upvalues: u4 (val), u14 (val)
        u4.authEventAnalytics.reportModalDismissedWithSection(u4.eventContext, u4.origin, u14)
        u4.closeUpsell()
    end

    local function handlePhoneErrors(a1) -- Line: 345; upvalues: u90 (val); types: a1: number?
        if a1 == 2 then
            return u90.invalidPhoneFormatKey
        end

        if a1 == 6 then
            return u90.tooManyAttemptsKey
        end

        if a1 == 7 then
            return u90.invalidVerificationCodeKey
        end

        if a1 == 8 then
            return u90.invalidPhoneNumberKey
        end

        if a1 == 9 then
            return u90.tooManyAccountsKey
        end

        return u90.genericErrorKey
    end

    local function handleSetPhone()
        -- Line: 361
        -- upvalues: u65 (val), u4 (val), u24 (val), u19 (val), u15 (val), PhoneVerificationUpsellState (upval)
        -- upvalues: IdentityProtocol (upval), u14 (val), u35 (val), u40 (val), EventStreamConstants (upval), u45 (val)
        -- upvalues: u90 (val)
        u65(true)

        local v1 = u4.setPhoneNumber(u4.networking, u24.code, u24.prefix, u19)

        if v1 then
            (v1:andThen(function()
                -- Line: 366
                -- upvalues: u15 (upval), PhoneVerificationUpsellState (upval), u65 (upval), u4 (upval)
                -- upvalues: IdentityProtocol (upval), u14 (upval), u35 (upval), u40 (upval)
                u15(PhoneVerificationUpsellState.VerifyPhone)
                u65(false)
                u4.authEventAnalytics.reportModalShownWithSection(u4.eventContext, u4.origin, PhoneVerificationUpsellState.VerifyPhone)

                if u4.isAutofillSMSOtpEnabled then
                    local default = IdentityProtocol.default
                    ;(default:supportsGetSMSOTP()):andThen(function(a1)
                        -- Line: 268
                        -- upvalues: u4 (upval), u14 (upval), default (val), u35 (upval), u40 (upval)
                        -- types: a1: boolean?
                        print("PhoneVerification: Autofill OTP supported: {}!", a1)

                        if a1 then
                            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "codeAutofillEligible", "autofill", u4.origin, u14)

                            local v1 = default:getSMSOTP()

                            if v1 then
                                v1:andThen(function(a1)
                                    -- Line: 280
                                    -- upvalues: u35 (upval), u40 (upval), u4 (upval), u14 (upval)
                                    -- types: a1: string?
                                    if a1 and a1 ~= "" then
                                        u35(a1)
                                        u40(a1)
                                        u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "codeAutofillSuccess", "autofill", u4.origin, u14)
                                    end
                                end)
                            end
                        end
                    end)
                end
            end)):catch(function(a1)
                -- Line: 380
                -- upvalues: u4 (upval), EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u45 (upval)
                -- upvalues: u90 (upval), u65 (upval)
                -- types: a1: table
                if not a1 then
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, "")
                    u45(u90.genericErrorKey)
                elseif not a1.PhoneRegexFailed then
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, a1.ErrorCode)

                    local v1 = u45
                    local ErrorCode = a1.ErrorCode

                    v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u90.genericErrorKey else u90.tooManyAccountsKey else u90.invalidPhoneNumberKey else u90.invalidVerificationCodeKey else u90.tooManyAttemptsKey else u90.invalidPhoneFormatKey)
                else
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, "")
                    u45(u90.invalidPhoneFormatKey)
                end

                u65(false)
            end)
        end

        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.Continue, PhoneVerificationUpsellState.AddPhone)
    end

    local function handleVerifyPhone()
        -- Line: 422
        -- upvalues: u65 (val), u4 (val), u39 (val), u60 (val), EventStreamConstants (upval)
        -- upvalues: PhoneVerificationUpsellState (upval), u50 (val), u90 (val)
        u65(true)

        local v1 = u4.verifyPhoneCode(u4.networking, u39)

        if v1 then
            (v1:andThen(function() -- Line: 427; upvalues: u60 (upval)
                u60(true)
            end)):catch(function(a1)
                -- Line: 430
                -- upvalues: u4 (upval), EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u50 (upval)
                -- upvalues: u90 (upval), u65 (upval)
                -- types: a1: table
                if a1 then
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, a1.ErrorCode)

                    local v1 = u50
                    local ErrorCode = a1.ErrorCode

                    v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u90.genericErrorKey else u90.tooManyAccountsKey else u90.invalidPhoneNumberKey else u90.invalidVerificationCodeKey else u90.tooManyAttemptsKey else u90.invalidPhoneFormatKey)
                else
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, "")
                    u50(u90.genericErrorKey)
                end

                u65(false)
            end)
        end

        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.AutoSubmit, PhoneVerificationUpsellState.VerifyPhone)
    end

    local function handleResendCode()
        -- Line: 463
        -- upvalues: u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u50 (val), u90 (val)
        local v1 = u4.resendPhoneCode(u4.networking)

        if v1 then
            (v1:andThen(function() -- Line: 466
            end)):catch(function(a1)
                -- Line: 466
                -- upvalues: u4 (upval), EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u50 (upval)
                -- upvalues: u90 (upval)
                -- types: a1: table
                if not a1 then
                    u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, "")
                    u50(u90.genericErrorKey)

                    return
                end

                u4.authEventAnalytics.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, a1.ErrorCode)

                local v1 = u50
                local ErrorCode = a1.ErrorCode

                v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u90.genericErrorKey else u90.tooManyAccountsKey else u90.invalidPhoneNumberKey else u90.invalidVerificationCodeKey else u90.tooManyAttemptsKey else u90.invalidPhoneFormatKey)
            end)
        end

        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.ResendCode, PhoneVerificationUpsellState.VerifyPhone)
    end

    local function returnToAddPhone()
        -- Line: 498
        -- upvalues: u15 (val), PhoneVerificationUpsellState (upval), u4 (val), EventStreamConstants (upval)
        u15(PhoneVerificationUpsellState.AddPhone)
        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.ChangePhoneNumber, PhoneVerificationUpsellState.VerifyPhone)
    end

    local function navigateToSMSTerms()
        -- Line: 522
        -- upvalues: u64 (val), u4 (val), EventStreamConstants (upval), u14 (val)
        if not u64 then
            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, EventStreamConstants.Field.TermsOfService, "", u4.origin, u14)
            u4.showWebpage("https://en.help.roblox.com/hc/articles/9483830673556-Roblox-SMS-Terms-of-Service")
        end
    end

    local function navigateToPrivacy()
        -- Line: 535
        -- upvalues: u64 (val), u4 (val), EventStreamConstants (upval), u14 (val)
        if not u64 then
            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, EventStreamConstants.Field.PrivacyPolicy, "", u4.origin, u14)
            u4.showWebpage("https://en.help.roblox.com/hc/articles/115004630823")
        end
    end

    local function v12(a1) -- Line: 549; upvalues: u64 (val), u45 (val), u20 (val)
        if not u64 then
            u45("")
            u20(a1.Text)
        end
    end

    local function v13()
        -- Line: 556
        -- upvalues: u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.CountryPrefix, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.AddPhone)
    end

    local function v14()
        -- Line: 567
        -- upvalues: u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
        -- upvalues: IdentityProtocol (upval), u14 (val), GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval)
        -- upvalues: u24 (val), u144 (upval), u20 (val)
        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.PhoneNumber, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.AddPhone)

        if not u4.shouldAutofillAndroidPhoneNumberAtLaunch then
            local default = IdentityProtocol.default
            ;(default:supportsGetPhoneNumber()):andThen(function(a1)
                -- Line: 214
                -- upvalues: u4 (upval), u14 (upval), default (val)
                -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval), u144 (upval)
                -- upvalues: u20 (upval)
                -- types: a1: boolean?
                print("PhoneVerification: Autofill phone number supported: {}!", a1)

                if not a1 then
                    return
                end

                u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u14)

                local v1 = default:getPhoneNumber()

                if not v1 then
                    return
                end

                v1:andThen(function(a1)
                    -- Line: 230
                    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u24 (upval)
                    -- upvalues: u144 (upval), u4 (upval), u14 (upval), u20 (upval)
                    -- types: a1: string?
                    if a1 and a1 ~= "" then
                        local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u24.prefix)

                        if v1 == u144.prefix then
                            u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u14)
                        end

                        u20(v2)
                        u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u14)

                        return
                    end

                    u4.authEventAnalytics.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u14)
                end)
            end)
        end
    end

    local u131 = debounce(
        function(a1) -- Line: 581; upvalues: u40 (val)
            u40(a1)
        end,
        0.5
    )

    local function v15(a1) -- Line: 585; upvalues: u34 (val), u50 (val), u35 (val), u131 (val)
        local v1 = string.sub(a1.Text, 1, 6)

        if v1 ~= u34 then
            u50("")
        end

        u35(v1)
        u131(v1)
    end

    local function v16()
        -- Line: 594
        -- upvalues: u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.VerificationCode, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.VerifyPhone)
    end

    local v17 = {u39}

    React.useEffect(
        function() -- Line: 606; upvalues: u39 (val), handleVerifyPhone (val)
            if string.len(u39) == 6 then
                handleVerifyPhone()
            end
        end,
        v17
    )

    v17 = {u59}
    React.useEffect(
        function() -- Line: 613; upvalues: u59 (val), u4 (val), PhoneVerificationUpsellState (upval)
            if u59 then
                u4.setIsPhoneVerified({isPhoneVerified = true})
                u4.authEventAnalytics.reportModalShownWithSection(u4.eventContext, u4.origin, PhoneVerificationUpsellState.Success)
                u4.onSuccess()
            end
        end,
        v17
    )

    local v18 = React.createElement(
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
        v1 = nil
    else
        v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}

        v1[Roact.Change.AbsoluteSize] = function(a1) -- Line: 637; upvalues: u83 (val)
            u83(a1.AbsoluteSize)
        end
    end

    local v19 = {}
    local entryConfig = false

    if u14 == PhoneVerificationUpsellState.Entry then
        entryConfig = u4.entryConfig
            and React.createElement(
                EntryView,
                {
                    screenSize = if not GetFFlagPhoneUseParentSizeForScreenSize() then v8 else v7,
                    onClose = handleCloseClick,
                    titleKey = u4.entryConfig.titleKey,
                    descriptionKey = u4.entryConfig.descriptionKey,
                    buttonKey = u4.entryConfig.buttonKey,
                    onButtonClick = function()
                        -- Line: 510
                        -- upvalues: u15 (val), PhoneVerificationUpsellState (upval), u4 (val)
                        -- upvalues: EventStreamConstants (upval)
                        u15(PhoneVerificationUpsellState.AddPhone)
                        u4.authEventAnalytics.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.Continue, PhoneVerificationUpsellState.Entry)
                    end,
                    extraButtonKey = u4.entryConfig.extraButtonConfig.extraButtonKey,
                    onExtraButtonClick = u4.entryConfig.extraButtonConfig.onExtraButtonClick,
                }
            )
    end

    v19.Entry = entryConfig
    local v20 = false

    if u14 == PhoneVerificationUpsellState.AddPhone then
        local createElement_4 = React.createElement
        local v21 = {
            screenSize = if not GetFFlagPhoneUseParentSizeForScreenSize() then v8 else v7,
            countryCode = u24,
            setCountryCode = u25,
            phoneNumber = u19,
            errorMessage = v2,
            isDisabled = u64,
            onPhoneNumberTextChange = v12,
            onSetPhoneNumber = handleSetPhone,
            onClose = handleCloseClick,
            onTermsOfUseClick = navigateToSMSTerms,
            onPrivacyPolicyClick = navigateToPrivacy,
            onPhoneInputFocus = v14,
            onCountryCodeSelectorClick = v13,
            isKeyboardShowing = v5,
            keyboardHeight = v6,
        }
        local isPhoneNumberTextTypeEnabled = GetFFlagLuaUsePhoneNumberTextTypeForPhoneUpsell()
            and u4.isPhoneNumberTextTypeEnabled
        v21.usePhoneNumberTextType = isPhoneNumberTextTypeEnabled
        v21.titleKey = u4.addPhoneTitleKey
        v21.descriptionKey = u4.addPhoneDescriptionKey
        v21.buttonKey = u4.addPhoneButtonKey
        v21.legalTextKey = u4.addPhoneLegalTextKey
        v21.extraButtonKey = u4.extraButtonTextKey
        v21.onExtraButtonClick = u4.onExtraButtonClick
        v21.alwaysShowLegalText = u4.alwaysShowAddPhoneLegalText
        v21.requireLegalTextCheckbox = u4.requireAddPhoneLegalTextCheckbox
        v20 = createElement_4(AddPhoneView, v21)
    end

    v19.AddPhone = v20
    v20 = false

    if u14 == PhoneVerificationUpsellState.VerifyPhone then
        v20 = React.createElement(
            VerifyPhoneView,
            {
                screenSize = if not GetFFlagPhoneUseParentSizeForScreenSize() then v8 else v7,
                phoneNumber = u19,
                prefix = u24.prefix,
                code = u34,
                errorMessage = v3,
                onCodeTextChange = v15,
                onResendPhoneCode = handleResendCode,
                onClose = handleCloseClick,
                returnToAddPhone = returnToAddPhone,
                onCodeInputFocus = v16,
                isKeyboardShowing = v5,
                keyboardHeight = v6,
                useOTPInputType = u4.isOTPInputTypeEnabled,
                extraButtonKey = u4.verifyPhoneExtraButtonKey,
                onExtraButtonClick = u4.onVerifyPhoneExtraButtonClick,
            }
        )
    end

    v19.VerifyPhone = v20
    v19.LoadingOverlay = v4
        and React.createElement(
            PhoneVerificationStatusOverlay,
            {image = v18, text = u90.verifyingKey}
        )

    return (createElement_2(Fragment, v1, v19))
end)

if FFlagUseSignalsForCountryCodeList then
    u172 = React.memo(function(a1)
        -- Line: 739
        -- upvalues: useSignalState (val), GetCountryCodeListStore (val), React (val), u172 (val), Cryo (val)
        return React.createElement(
            u172,
            Cryo.Dictionary.union(
                a1,
                {
                    countryCodeList = useSignalState(GetCountryCodeListStore(false).getCountryCodeList),
                }
            )
        )
    end)
end

return (RoactAppExperiment.connectUserLayer(
    {GetFStringAndroidPhoneVerificationLayer(), GetFStringIOSPhoneVerificationLayer()},
    function(a1, a2)
        -- Line: 759
        -- upvalues: GetFStringAndroidPhoneVerificationLayer (val), GetFStringIOSPhoneVerificationLayer (val)
        local v1 = a1[GetFStringAndroidPhoneVerificationLayer()] or {}
        local v2 = a1[GetFStringIOSPhoneVerificationLayer()] or {}

        return {
            isAutofillPhoneNumberEnabled = v1.IsAutofillPhoneNumberEnabled,
            isAutofillSMSOtpEnabled = v1.IsAutofillSMSOtpEnabled,
            isOTPInputTypeEnabled = v2.IsAutofillSMSOtpEnabled,
            isPhoneNumberTextTypeEnabled = v2.IsAutofillPhoneNumberEnabled,
        }
    end
)(
    (RoactServices.connect({networking = RoactNetworking, authEventAnalytics = RoactAnalyticsAuthEvents})(u172))
))