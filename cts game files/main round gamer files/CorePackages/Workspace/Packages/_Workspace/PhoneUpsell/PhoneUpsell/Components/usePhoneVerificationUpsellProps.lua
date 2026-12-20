-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.usePhoneVerificationUpsellProps
-- Decompile time: 41.93 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForCountryCodeList = require(Parent.SharedFlags).FFlagUseSignalsForCountryCodeList
local GetCountryCodeListStore = require(Parent.AuthCommon).Stores.GetCountryCodeListStore

require(Parent.LuauPolyfill)

local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local EventStreamConstants = require(PhoneUpsell.DuplicateAnalytics.EventStreamConstants)
local RoactAnalyticsAuthEvents = require(PhoneUpsell.DuplicateAnalytics.RoactAnalyticsAuthEvents)
local debounce = require(PhoneUpsell.Utils.debounce)
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local PhoneVerificationUpsellState = require(PhoneUpsell.Components.PhoneVerificationUpsellState)
local Constants = require(PhoneUpsell.Constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SetPhoneNumber = require(PhoneUpsell.Thunks.SetPhoneNumber)
local VerifyPhoneCode = require(PhoneUpsell.Thunks.VerifyPhoneCode)
local ResendPhoneCode = require(PhoneUpsell.Thunks.ResendPhoneCode)
local SetIsPhoneVerified = require(Parent.ContactImporter).Actions.SetIsPhoneVerified
local GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix = require(PhoneUpsell.Utils.GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix)
local useUserExperiment = (require(Parent.RoactAppExperiment)).useUserExperiment
local GetFStringAndroidPhoneVerificationLayer = require(Parent.SharedFlags).GetFStringAndroidPhoneVerificationLayer
local GetFStringIOSPhoneVerificationLayer = require(Parent.SharedFlags).GetFStringIOSPhoneVerificationLayer
local GetFFlagPhoneUseParentSizeForScreenSize = require(PhoneUpsell.Flags.GetFFlagPhoneUseParentSizeForScreenSize)
local GetFFlagAddMorePhoneUpsellEvents = require(Parent.SharedFlags).GetFFlagAddMorePhoneUpsellEvents
local IdentityProtocol = (require(Parent.IdentityProtocol)).IdentityProtocol
local u123 = {name = "United States", code = "US", prefix = "1", localizedName = "United States"}

local function v1() -- Line: 117
end

local u125 = {
    origin = "",
    eventContext = "",
    addPhoneTitleKey = "Feature.VerificationUpsell.Action.AddPhone",
    addPhoneDescriptionKey = "Feature.VerificationUpsell.Description.VerificationCodeSmsFeesMayApply",
    extraButtonTextKey = "",
    shouldAutofillAndroidPhoneNumberAtLaunch = false,
    alwaysShowAddPhoneLegalText = false,
    requireAddPhoneLegalTextCheckbox = false,
    onSuccess = v1,
    onFailure = v1,
    onCancelled = v1,
    onExtraButtonClick = v1,
    closeUpsell = v1,
}

function u125.showWebpage(a1) -- Line: 133
end

return function(a1)
    -- Line: 136
    -- upvalues: mergeProps (val), u125 (val), FFlagUseSignalsForCountryCodeList (val), useSignalState (val)
    -- upvalues: GetCountryCodeListStore (val), useSelector (val), useDispatch (val), SetPhoneNumber (val)
    -- upvalues: VerifyPhoneCode (val), ResendPhoneCode (val), SetIsPhoneVerified (val), useRoactService (val)
    -- upvalues: RoactNetworking (val), RoactAnalyticsAuthEvents (val), useUserExperiment (val)
    -- upvalues: GetFStringAndroidPhoneVerificationLayer (val), GetFStringIOSPhoneVerificationLayer (val), React (val)
    -- upvalues: PhoneVerificationUpsellState (val), u123 (val), useLocalization (val), IdentityProtocol (val)
    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (val), UserInputService (val)
    -- upvalues: GetFFlagAddMorePhoneUpsellEvents (val), EventStreamConstants (val), Constants (val), debounce (val)
    -- upvalues: GetFFlagPhoneUseParentSizeForScreenSize (val)
    -- types: a1: table
    local u4 = mergeProps(u125, a1)
    local u14 = if not FFlagUseSignalsForCountryCodeList then
        useSelector(function(a1) -- Line: 141
            return a1.CountryCodeList
        end)
    else
        useSignalState(GetCountryCodeListStore(false).getCountryCodeList)
    local u16 = useDispatch()

    local function v1(a1, a2, a3, a4) -- Line: 146; upvalues: u16 (val), SetPhoneNumber (upval)
        return u16(SetPhoneNumber(a1, a2, a3, a4, nil))
    end

    local function v2(a1, a2) -- Line: 149; upvalues: u16 (val), VerifyPhoneCode (upval)
        return u16(VerifyPhoneCode(a1, a2))
    end

    local function v3(a1) -- Line: 152; upvalues: u16 (val), ResendPhoneCode (upval)
        return u16(ResendPhoneCode(a1))
    end

    local function v4(a1) -- Line: 155; upvalues: u16 (val), SetIsPhoneVerified (upval)
        return u16(SetIsPhoneVerified(a1))
    end

    local u23 = useRoactService(RoactNetworking)
    local u26 = useRoactService(RoactAnalyticsAuthEvents)
    local u34, u35, v5, v6 = useUserExperiment(
        {GetFStringAndroidPhoneVerificationLayer(), GetFStringIOSPhoneVerificationLayer()},
        function(a1)
            -- Line: 164
            -- upvalues: GetFStringAndroidPhoneVerificationLayer (upval), GetFStringIOSPhoneVerificationLayer (upval)
            local v1 = a1[GetFStringAndroidPhoneVerificationLayer()] or {}
            local v2 = a1[GetFStringIOSPhoneVerificationLayer()] or {}

            return v1.IsAutofillPhoneNumberEnabled, v1.IsAutofillSMSOtpEnabled, v2.IsAutofillSMSOtpEnabled,
                v2.IsAutofillPhoneNumberEnabled
        end
    )
    local u48, u49 = React.useState(if not u4.entryConfig then PhoneVerificationUpsellState.AddPhone else PhoneVerificationUpsellState.Entry)
    local u53, u54 = React.useState("")
    local u58, u59 = React.useState(u123)
    local u63, u64 = React.useState(false)
    local u68, u69 = React.useState("")
    local u73, u74 = React.useState("")
    local v7, u79 = React.useState("")
    local v8, u84 = React.useState("")
    local v9 = React.useState(false)
    local u93, u94 = React.useState(false)
    local u98, u99 = React.useState(false)
    local v10, u104 = React.useState(false)
    local v11, u109 = React.useState(0)
    local v12, v13 = React.useState(Vector2.new(400, 400))
    local u121 = React.useRef(false)
    local u124 = useLocalization({
        verifyingKey = "Feature.VerificationUpsell.Label.Verifying",
        invalidPhoneFormatKey = "Feature.VerificationUpsell.Response.ErrorPhoneFormatInvalid",
        invalidPhoneNumberKey = "Feature.VerificationUpsell.Response.InvalidPhoneNumberError",
        invalidVerificationCodeKey = "Feature.VerificationUpsell.Message.InvalidSmsCode",
        tooManyAccountsKey = "Feature.VerificationUpsell.Response.PhoneHasTooManyAssociatedAccounts",
        tooManyAttemptsKey = "Feature.VerificationUpsell.Response.TooManyAttemptsTryAgainLater",
        genericErrorKey = "Feature.VerificationUpsell.Response.ErrorTryAgain",
    })
    local u125_2 = nil
    local v14 = {u14, u63}

    React.useEffect(
        function() -- Line: 205; upvalues: u63 (val), u14 (val), u59 (val), u64 (val)
            if not u63 and u14 and #u14 > 0 then
                for i, j in u14 do
                    if j.isDefault then
                        u59(j)
                    end
                end

                u64(true)
            end
        end,
        v14
    )

    local function v15()
        -- Line: 217
        -- upvalues: IdentityProtocol (upval), u26 (val), u4 (val), u48 (val)
        -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (val), u123 (upval), u54 (val)
        local default = IdentityProtocol.default
        ;(default:supportsGetPhoneNumber()):andThen(function(a1)
            -- Line: 219
            -- upvalues: u26 (upval), u4 (upval), u48 (upval), default (val)
            -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval), u123 (upval)
            -- upvalues: u54 (upval)
            -- types: a1: boolean?
            print("PhoneVerification: Autofill phone number supported: {}!", a1)

            if not a1 then
                return
            end

            u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u48)

            local v1 = default:getPhoneNumber()

            if not v1 then
                return
            end

            v1:andThen(function(a1)
                -- Line: 235
                -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval), u123 (upval)
                -- upvalues: u26 (upval), u4 (upval), u48 (upval), u54 (upval)
                -- types: a1: string?
                if a1 and a1 ~= "" then
                    local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u58.prefix)

                    if v1 == u123.prefix then
                        u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u48)
                    end

                    u54(v2)
                    u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u48)

                    return
                end

                u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u48)
            end)
        end)
    end

    local function v16()
        -- Line: 271
        -- upvalues: IdentityProtocol (upval), u26 (val), u4 (val), u48 (val), u69 (val), u74 (val)
        local default = IdentityProtocol.default
        ;(default:supportsGetSMSOTP()):andThen(function(a1)
            -- Line: 273
            -- upvalues: u26 (upval), u4 (upval), u48 (upval), default (val), u69 (upval), u74 (upval)
            -- types: a1: boolean?
            print("PhoneVerification: Autofill OTP supported: {}!", a1)

            if a1 then
                u26.reportModalActionWithSection(u4.eventContext, "codeAutofillEligible", "autofill", u4.origin, u48)

                local v1 = default:getSMSOTP()

                if v1 then
                    v1:andThen(function(a1)
                        -- Line: 285
                        -- upvalues: u69 (upval), u74 (upval), u26 (upval), u4 (upval), u48 (upval)
                        -- types: a1: string?
                        if a1 and a1 ~= "" then
                            u69(a1)
                            u74(a1)
                            u26.reportModalActionWithSection(u4.eventContext, "codeAutofillSuccess", "autofill", u4.origin, u48)
                        end
                    end)
                end
            end
        end)
    end

    local v17 = {u93}

    React.useEffect(
        function() -- Line: 303; upvalues: u121 (val), u93 (val)
            return function() -- Line: 304; upvalues: u121 (upval), u93 (upval)
                u121.current = u93
            end
        end,
        v17
    )

    React.useEffect(
        function()
            -- Line: 309
            -- upvalues: u125_2 (ref), UserInputService (upval), u104 (val), u109 (val), u26 (val), u4 (val)
            -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), u48 (val), PhoneVerificationUpsellState (upval)
            -- upvalues: u34 (val), IdentityProtocol (upval)
            -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (val), u123 (upval)
            -- upvalues: u54 (val), u121 (val)
            u125_2 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 311
                -- upvalues: u104 (upval), UserInputService (upval), u109 (upval)
                u104(UserInputService.OnScreenKeyboardVisible)
                u109(UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0)
            end)
            u26.reportModalShownWithSection(u4.eventContext, u4.origin, if not GetFFlagAddMorePhoneUpsellEvents() then PhoneVerificationUpsellState.AddPhone else u48)

            if u34 then
                local default = IdentityProtocol.default
                ;(default:supportsGetPhoneNumber()):andThen(function(a1)
                    -- Line: 219
                    -- upvalues: u26 (upval), u4 (upval), u48 (upval), default (val)
                    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval)
                    -- upvalues: u123 (upval), u54 (upval)
                    -- types: a1: boolean?
                    print("PhoneVerification: Autofill phone number supported: {}!", a1)

                    if not a1 then
                        return
                    end

                    u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u48)

                    local v1 = default:getPhoneNumber()

                    if not v1 then
                        return
                    end

                    v1:andThen(function(a1)
                        -- Line: 235
                        -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval)
                        -- upvalues: u123 (upval), u26 (upval), u4 (upval), u48 (upval), u54 (upval)
                        -- types: a1: string?
                        if a1 and a1 ~= "" then
                            local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u58.prefix)

                            if v1 == u123.prefix then
                                u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u48)
                            end

                            u54(v2)
                            u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u48)

                            return
                        end

                        u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u48)
                    end)
                end)
            end

            return function() -- Line: 326; upvalues: u125_2 (upval), u121 (upval), u4 (upval)
                if u125_2 then
                    u125_2:Disconnect()
                end

                u125_2 = nil

                if not u121.current then
                    u4.onCancelled()
                end
            end
        end,
        {}
    )

    v14 = useSelector(function(a1) -- Line: 337
        return a1.ScreenSize
    end)

    local function handlePhoneErrors(a1) -- Line: 346; upvalues: u124 (val); types: a1: number?
        if a1 == 2 then
            return u124.invalidPhoneFormatKey
        end

        if a1 == 6 then
            return u124.tooManyAttemptsKey
        end

        if a1 == 7 then
            return u124.invalidVerificationCodeKey
        end

        if a1 == 8 then
            return u124.invalidPhoneNumberKey
        end

        if a1 == 9 then
            return u124.tooManyAccountsKey
        end

        return u124.genericErrorKey
    end

    local function handleVerifyPhone()
        -- Line: 423
        -- upvalues: u99 (val), u23 (val), u73 (val), u16 (val), VerifyPhoneCode (upval), u94 (val), u26 (val), u4 (val)
        -- upvalues: EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u84 (val), u124 (val)
        u99(true)

        local v1 = u16(VerifyPhoneCode(u23, u73))

        if v1 then
            (v1:andThen(function() -- Line: 428; upvalues: u94 (upval)
                u94(true)
            end)):catch(function(a1)
                -- Line: 431
                -- upvalues: u26 (upval), u4 (upval), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
                -- upvalues: u84 (upval), u124 (upval), u99 (upval)
                -- types: a1: table
                if a1 then
                    u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, a1.ErrorCode)

                    local v1 = u84
                    local ErrorCode = a1.ErrorCode

                    v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u124.genericErrorKey else u124.tooManyAccountsKey else u124.invalidPhoneNumberKey else u124.invalidVerificationCodeKey else u124.tooManyAttemptsKey else u124.invalidPhoneFormatKey)
                else
                    u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, "")
                    u84(u124.genericErrorKey)
                end

                u99(false)
            end)
        end

        u26.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.AutoSubmit, PhoneVerificationUpsellState.VerifyPhone)
    end

    local u172 = debounce(
        function(a1) -- Line: 583; upvalues: u74 (val)
            u74(a1)
        end,
        0.5
    )
    local v18 = {u73}

    React.useEffect(
        function() -- Line: 608; upvalues: u73 (val), handleVerifyPhone (val)
            if string.len(u73) == 6 then
                handleVerifyPhone()
            end
        end,
        v18
    )

    v18 = {u93}
    React.useEffect(
        function()
            -- Line: 615
            -- upvalues: u93 (val), u16 (val), SetIsPhoneVerified (upval), u26 (val), u4 (val)
            -- upvalues: PhoneVerificationUpsellState (upval)
            if u93 then
                u16(
                    SetIsPhoneVerified({isPhoneVerified = true})
                )

                u26.reportModalShownWithSection(u4.eventContext, u4.origin, PhoneVerificationUpsellState.Success)
                u4.onSuccess()
            end
        end,
        v18
    )

    return {
        phoneUpsellState = u48,
        screenSize = if not GetFFlagPhoneUseParentSizeForScreenSize() then v14 else v12,
        setParentSize = v13,
        handleCloseClick = function() -- Line: 341; upvalues: u26 (val), u4 (val), u48 (val)
            u26.reportModalDismissedWithSection(u4.eventContext, u4.origin, u48)
            u4.closeUpsell()
        end,
        proceedToAddPhone = function()
            -- Line: 512
            -- upvalues: u49 (val), PhoneVerificationUpsellState (upval), u26 (val), u4 (val)
            -- upvalues: EventStreamConstants (upval)
            u49(PhoneVerificationUpsellState.AddPhone)
            u26.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.Continue, PhoneVerificationUpsellState.Entry)
        end,
        countryCode = u58,
        setCountryCode = u59,
        phoneNumber = u53,
        addPhoneErrorMessage = v7,
        isDisabled = u98,
        onPhoneNumberTextChange = function(a1) -- Line: 551; upvalues: u98 (val), u79 (val), u54 (val)
            if not u98 then
                u79("")
                u54(a1.Text)
            end
        end,
        handleSetPhone = function()
            -- Line: 362
            -- upvalues: u99 (val), u23 (val), u58 (val), u53 (val), u16 (val), SetPhoneNumber (upval), u49 (val)
            -- upvalues: PhoneVerificationUpsellState (upval), u26 (val), u4 (val), u35 (val), IdentityProtocol (upval)
            -- upvalues: u48 (val), u69 (val), u74 (val), EventStreamConstants (upval), u79 (val), u124 (val)
            u99(true)

            local code = u58.code
            local prefix = u58.prefix
            local v1 = u16(SetPhoneNumber(u23, code, prefix, u53, nil))

            if v1 then
                (v1:andThen(function()
                    -- Line: 367
                    -- upvalues: u49 (upval), PhoneVerificationUpsellState (upval), u99 (upval), u26 (upval), u4 (upval)
                    -- upvalues: u35 (upval), IdentityProtocol (upval), u48 (upval), u69 (upval), u74 (upval)
                    u49(PhoneVerificationUpsellState.VerifyPhone)
                    u99(false)
                    u26.reportModalShownWithSection(u4.eventContext, u4.origin, PhoneVerificationUpsellState.VerifyPhone)

                    if u35 then
                        local default = IdentityProtocol.default
                        ;(default:supportsGetSMSOTP()):andThen(function(a1)
                            -- Line: 273
                            -- upvalues: u26 (upval), u4 (upval), u48 (upval), default (val), u69 (upval), u74 (upval)
                            -- types: a1: boolean?
                            print("PhoneVerification: Autofill OTP supported: {}!", a1)

                            if a1 then
                                u26.reportModalActionWithSection(u4.eventContext, "codeAutofillEligible", "autofill", u4.origin, u48)

                                local v1 = default:getSMSOTP()

                                if v1 then
                                    v1:andThen(function(a1)
                                        -- Line: 285
                                        -- upvalues: u69 (upval), u74 (upval), u26 (upval), u4 (upval), u48 (upval)
                                        -- types: a1: string?
                                        if a1 and a1 ~= "" then
                                            u69(a1)
                                            u74(a1)
                                            u26.reportModalActionWithSection(u4.eventContext, "codeAutofillSuccess", "autofill", u4.origin, u48)
                                        end
                                    end)
                                end
                            end
                        end)
                    end
                end)):catch(function(a1)
                    -- Line: 381
                    -- upvalues: u26 (upval), u4 (upval), EventStreamConstants (upval)
                    -- upvalues: PhoneVerificationUpsellState (upval), u79 (upval), u124 (upval), u99 (upval)
                    -- types: a1: table
                    if not a1 then
                        u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, "")
                        u79(u124.genericErrorKey)
                    elseif not a1.PhoneRegexFailed then
                        u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, a1.ErrorCode)

                        local v1 = u79
                        local ErrorCode = a1.ErrorCode

                        v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u124.genericErrorKey else u124.tooManyAccountsKey else u124.invalidPhoneNumberKey else u124.invalidVerificationCodeKey else u124.tooManyAttemptsKey else u124.invalidPhoneFormatKey)
                    else
                        u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.AddPhone, "")
                        u79(u124.invalidPhoneFormatKey)
                    end

                    u99(false)
                end)
            end

            u26.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.Continue, PhoneVerificationUpsellState.AddPhone)
        end,
        navigateToSMSTerms = function()
            -- Line: 524
            -- upvalues: u98 (val), u26 (val), u4 (val), EventStreamConstants (upval), u48 (val), Constants (upval)
            if not u98 then
                u26.reportModalActionWithSection(u4.eventContext, EventStreamConstants.Field.TermsOfService, "", u4.origin, u48)
                u4.showWebpage(Constants.TERMS_OF_SERVICE_URL)
            end
        end,
        navigateToPrivacy = function()
            -- Line: 537
            -- upvalues: u98 (val), u26 (val), u4 (val), EventStreamConstants (upval), u48 (val), Constants (upval)
            if not u98 then
                u26.reportModalActionWithSection(u4.eventContext, EventStreamConstants.Field.PrivacyPolicy, "", u4.origin, u48)
                u4.showWebpage(Constants.PRIVACY_POLICY_URL)
            end
        end,
        onPhoneInputFocus = function()
            -- Line: 569
            -- upvalues: u26 (val), u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
            -- upvalues: IdentityProtocol (upval), u48 (val)
            -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (val), u123 (upval)
            -- upvalues: u54 (val)
            u26.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.PhoneNumber, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.AddPhone)

            if not u4.shouldAutofillAndroidPhoneNumberAtLaunch then
                local default = IdentityProtocol.default
                ;(default:supportsGetPhoneNumber()):andThen(function(a1)
                    -- Line: 219
                    -- upvalues: u26 (upval), u4 (upval), u48 (upval), default (val)
                    -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval)
                    -- upvalues: u123 (upval), u54 (upval)
                    -- types: a1: boolean?
                    print("PhoneVerification: Autofill phone number supported: {}!", a1)

                    if not a1 then
                        return
                    end

                    u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillEligible", "autofill", u4.origin, u48)

                    local v1 = default:getPhoneNumber()

                    if not v1 then
                        return
                    end

                    v1:andThen(function(a1)
                        -- Line: 235
                        -- upvalues: GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix (upval), u58 (upval)
                        -- upvalues: u123 (upval), u26 (upval), u4 (upval), u48 (upval), u54 (upval)
                        -- types: a1: string?
                        if a1 and a1 ~= "" then
                            local v1, v2 = GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix(a1, u58.prefix)

                            if v1 == u123.prefix then
                                u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillUSFound", "autofill", u4.origin, u48)
                            end

                            u54(v2)
                            u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillSuccess", "autofill", u4.origin, u48)

                            return
                        end

                        u26.reportModalActionWithSection(u4.eventContext, "phoneAutofillNull", "autofill", u4.origin, u48)
                    end)
                end)
            end
        end,
        onCountryCodeSelectorClick = function()
            -- Line: 558
            -- upvalues: u26 (val), u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
            u26.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.CountryPrefix, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.AddPhone)
        end,
        isKeyboardShowing = v10,
        onScreenKeyboardHeight = v11,
        code = u68,
        verifyPhoneErrorMessage = v8,
        onCodeTextChange = function(a1) -- Line: 587; upvalues: u68 (val), u84 (val), u69 (val), u172 (val)
            local v1 = string.sub(a1.Text, 1, 6)

            if v1 ~= u68 then
                u84("")
            end

            u69(v1)
            u172(v1)
        end,
        handleResendCode = function()
            -- Line: 464
            -- upvalues: u84 (val), u23 (val), u16 (val), ResendPhoneCode (upval), u26 (val), u4 (val)
            -- upvalues: EventStreamConstants (upval), PhoneVerificationUpsellState (upval), u124 (val)
            u84("")

            local v1 = u16(ResendPhoneCode(u23))

            if v1 then
                (v1:andThen(function() -- Line: 468
                end)):catch(function(a1)
                    -- Line: 468
                    -- upvalues: u26 (upval), u4 (upval), EventStreamConstants (upval)
                    -- upvalues: PhoneVerificationUpsellState (upval), u84 (upval), u124 (upval)
                    -- types: a1: table
                    if not a1 then
                        u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, "")
                        u84(u124.genericErrorKey)

                        return
                    end

                    u26.reportModalShownWithSectionAndError(u4.eventContext, EventStreamConstants.Field.ErrorMessage, u4.origin, PhoneVerificationUpsellState.VerifyPhone, a1.ErrorCode)

                    local v1 = u84
                    local ErrorCode = a1.ErrorCode

                    v1(if ErrorCode ~= 2 then if ErrorCode ~= 6 then if ErrorCode ~= 7 then if ErrorCode ~= 8 then if ErrorCode ~= 9 then u124.genericErrorKey else u124.tooManyAccountsKey else u124.invalidPhoneNumberKey else u124.invalidVerificationCodeKey else u124.tooManyAttemptsKey else u124.invalidPhoneFormatKey)
                end)
            end

            u26.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.ResendCode, PhoneVerificationUpsellState.VerifyPhone)
        end,
        returnToAddPhone = function()
            -- Line: 500
            -- upvalues: u49 (val), PhoneVerificationUpsellState (upval), u26 (val), u4 (val)
            -- upvalues: EventStreamConstants (upval)
            u49(PhoneVerificationUpsellState.AddPhone)
            u26.reportInteractWithActionAndSection(u4.eventContext, "", "", u4.origin, EventStreamConstants.Button.ChangePhoneNumber, PhoneVerificationUpsellState.VerifyPhone)
        end,
        onCodeInputFocus = function()
            -- Line: 596
            -- upvalues: u26 (val), u4 (val), EventStreamConstants (upval), PhoneVerificationUpsellState (upval)
            u26.reportInteractWithActionAndSection(u4.eventContext, EventStreamConstants.Field.VerificationCode, EventStreamConstants.ActionType.Focus, u4.origin, "", PhoneVerificationUpsellState.VerifyPhone)
        end,
        isLoading = v9,
        verifyingKey = u124.verifyingKey,
        isOTPInputTypeEnabled = v5,
        isPhoneNumberTextTypeEnabled = v6,
    }
end