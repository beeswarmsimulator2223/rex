-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.useAccountUpgradeViewModel
-- Decompile time: 82.97 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local LocalizationService = game:GetService("LocalizationService")
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AuthCommon = require(Parent.AuthCommon)
local AuthAnalytics = require(Parent.AuthAnalytics)
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authClientError = AuthAnalytics.Events.authClientError
local UsernameSuggestor = require(Parent.AuthSignup).Thunks.UsernameSuggestor
local SharedFlags = require(Parent.SharedFlags)
local FFlagAllowCurrentUsernameOnSignup = SharedFlags.FFlagAllowCurrentUsernameOnSignup
local GetFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local DateHelper = require(Parent.Time).DateHelper
local FFlagEnableDesktopSsoSignupDialog = require(AccountUpgrade.Flags.FFlagEnableDesktopSsoSignupDialog)
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local AccountUpgradeSurface = require(AccountUpgrade.AccountUpgradeSurface)
local AccountUpgradeAnalytics = require(AccountUpgrade.Analytics.AccountUpgradeAnalytics)
local getFlowSpec = (require(AccountUpgrade.FlowSpec)).getFlowSpec
local computeIsAccountUpgradeButtonEnabled = require(AccountUpgrade.Utils.computeIsAccountUpgradeButtonEnabled)
local getAccountUpgradeErrorCode = require(AccountUpgrade.Utils.getAccountUpgradeErrorCode)
local getAccountUpgradeErrorTextKey = require(AccountUpgrade.Utils.getAccountUpgradeErrorTextKey)
local resolveFieldStates = require(AccountUpgrade.Utils.resolveFieldStates)
local useMarketingConsent = require(AccountUpgrade.Hooks.useMarketingConsent)
local useSignupAgreementIds = require(AccountUpgrade.Hooks.useSignupAgreementIds)
local useTextFieldValue = require(AccountUpgrade.Hooks.useTextFieldValue)
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local FFlagAccountUpgradeOAuthDialogFitsContent = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthDialogFitsContent)
local FFlagAccountUpgradeMarketingConsent = require(AccountUpgrade.Flags.FFlagAccountUpgradeMarketingConsent)
local FFlagAccountUpgradeSendAgreementIds = require(AccountUpgrade.Flags.FFlagAccountUpgradeSendAgreementIds)

require(script.Parent.AccountUpgradeView)
require(script.Parent.AccountUpgradeFields)

local InputValidity = AuthCommon.Enums.InputValidity
local UserGender = AuthCommon.Enums.UserGender
local UsernameValidationContext = AuthCommon.Enums.UsernameValidationContext
local isStringEmail = AuthCommon.Utils.isStringEmail
local AccountUpgradeRequest = AuthCommon.Http.Requests.AccountUpgradeRequest
local u141 = {
    startTermsTag = "<a href=\"terms\">",
    endTermsTag = "</a>",
    startPrivacyTag = "<a href=\"privacy\">",
    endPrivacyTag = "</a>",
}

local function noop() -- Line: 128
end

local u143 = {isChecked = false, isDisabled = false, onToggled = noop, submit = noop}

local function hasField(a1, a2) -- Line: 138
    local v1 = true

    if table.find(a1.requiredFields, a2) == nil then
        v1 = table.find(a1.optionalFields, a2) ~= nil
    end

    return v1
end

local u145 = {
    [AccountUpgradeField.Birthday] = "Authentication.SignUp.Response.BirthdayMustBeSetFirst",
    [AccountUpgradeField.Username] = "Authentication.SignUp.Response.UsernameMustBeSetFirst",
}

local function getSummaryErrorTextKey(a1, a2) -- Line: 147; upvalues: u145 (val); types: a2: string
    local blockingField = a1.blockingField

    if blockingField == nil then
        return a2
    end

    return assert(u145[blockingField], (("Account upgrade field has no blocker error key: %*"):format(blockingField)))
end

local function resolveLegalText(a1, a2)
    -- Line: 200
    -- upvalues: AccountUpgradeFlow (val), FFlagAccountUpgradeOAuthDialogFitsContent (val)
    -- upvalues: FFlagEnableDesktopSsoSignupDialog (val), u141 (val)
    -- types: a2: table
    if (if a2.flow ~= AccountUpgradeFlow.OAuth then
            FFlagEnableDesktopSsoSignupDialog
        else
            FFlagAccountUpgradeOAuthDialogFitsContent)
        and a2.hidesLegalText ~= true then
        local linkedPlatformAccountName = if not a1.linkedAccountLegalTextKey then
            nil
        else
            a2.linkedPlatformAccountName

        if linkedPlatformAccountName then
            return {
                activeKey = a1.linkedAccountLegalTextKey,
                linkedPlatformAccountName = linkedPlatformAccountName,
            }
        end

        local v1 = nil

        if a1.legalTextKey then
            local v2 = table.clone(u141)
            v2[1] = a1.legalTextKey
            v1 = v2
        end

        return {activeKey = a1.legalTextKey, standardKey = v1}
    end

    return {}
end

local function reportEmail() -- Line: 227
end

return function(a1)
    -- Line: 230
    -- upvalues: AccountUpgradeFlow (val), getFlowSpec (val), AccountUpgradeSurface (val)
    -- upvalues: FFlagAccountUpgradeOAuthTelemetry (val), AccountUpgradeAnalytics (val), useRoactService (val)
    -- upvalues: RoactNetworking (val), FFlagEnableDesktopSsoSignupDialog (val), FFlagAllowCurrentUsernameOnSignup (val)
    -- upvalues: React (val), InputValidity (val), UserGender (val), useTextFieldValue (val), reportEmail (val)
    -- upvalues: isStringEmail (val), DateHelper (val), getAccountUpgradeErrorTextKey (val)
    -- upvalues: FFlagAccountUpgradeOAuthDialogFitsContent (val), GetFFlagEnableAuditForSinglePageSignUp (val)
    -- upvalues: resolveLegalText (val), FFlagAccountUpgradeSendAgreementIds (val), useSignupAgreementIds (val)
    -- upvalues: useLocalization (val), AccountUpgradeField (val), u141 (val), LocalizationService (val)
    -- upvalues: resolveFieldStates (val), UsernameValidationContext (val), UsernameSuggestor (val)
    -- upvalues: computeIsAccountUpgradeButtonEnabled (val), authButtonClick (val), EventStreamConstants (val)
    -- upvalues: u143 (val), FFlagAccountUpgradeMarketingConsent (val), useMarketingConsent (val), Promise (val)
    -- upvalues: AccountUpgradeRequest (val), getAccountUpgradeErrorCode (val), authClientError (val), u145 (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8
    local flow = a1.flow

    if not flow then
        flow = AccountUpgradeFlow.Pioneer
    end

    local u7 = getFlowSpec(flow)
    local v9 = ("Unsupported account upgrade flow: %*"):format(flow)

    assert(u7 ~= nil, v9)

    local surface = a1.surface

    if not surface then
        surface = AccountUpgradeSurface.Dialog
    end

    local u32 = if not FFlagAccountUpgradeOAuthTelemetry then
        flow
    else
        AccountUpgradeAnalytics.getEventOrigin(flow, surface)
    local u35 = useRoactService(RoactNetworking)
    local submit = if not FFlagEnableDesktopSsoSignupDialog then nil else a1.submit
    local u48 = FFlagEnableDesktopSsoSignupDialog

    if u48 then
        u48 = u7.hostReportsSubmit == true
    end

    local currentUsername = if not FFlagAllowCurrentUsernameOnSignup then nil else a1.currentUsername
    local u57, u58 = React.useState(nil)
    local v10, u70 = React.useState(if currentUsername == nil then InputValidity.Unvalidated else if currentUsername == "" then InputValidity.Unvalidated else InputValidity.Valid)
    local v11, u76 = React.useState(InputValidity.Unvalidated)
    local u81, u82 = React.useState(UserGender.Unknown)
    local v12, u87 = React.useState(false)
    local v13, u92 = React.useState(false)
    local u96, u97 = React.useState(false)
    local u101, u102 = React.useState(true)
    local v14, u107 = React.useState({})
    local v15, u112 = React.useState(false)
    local v16, u117 = React.useState(nil)
    local u121 = React.useRef(false)
    local v17 = {flow, surface}

    React.useEffect(
        function()
            -- Line: 266
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportOpened(flow, surface)
            end
        end,
        v17
    )

    local v18 = React.useCallback(
        function() -- Line: 274; upvalues: u70 (val), InputValidity (upval), u107 (val)
            u70(InputValidity.Unvalidated)
            u107({})
        end,
        {}
    )
    local v19 = React.useCallback(
        function() -- Line: 279; upvalues: u76 (val), InputValidity (upval)
            u76(InputValidity.Unvalidated)
        end,
        {}
    )
    local u156 = useTextFieldValue(currentUsername, v18)
    local u160 = React.useRef(currentUsername)
    local v20 = useTextFieldValue(nil, v19)
    local v21 = useTextFieldValue(nil, reportEmail)
    local u175 = FFlagEnableDesktopSsoSignupDialog

    if u175 then
        u175 = a1.isHidden == true
    end

    local onChanged = v20.onChanged
    local valueRef = u156.valueRef

    if FFlagEnableDesktopSsoSignupDialog then
        local v22 = {u175, onChanged, valueRef}
        React.useEffect(
            function() -- Line: 296; upvalues: u175 (val), u160 (val), valueRef (val), onChanged (val)
                if u175 then
                    u160.current = valueRef.current
                    onChanged("")
                end
            end,
            v22
        )
    end

    local value = u156.value
    local value_2 = v20.value
    local value_3 = v21.value
    local v23 = true

    if value_3 ~= "" then
        v23 = isStringEmail(value_3)
    end

    local MonthsLocalizationKeys = DateHelper.MonthsLocalizationKeys
    local v24 = if not u57 then nil else MonthsLocalizationKeys[u57.Month]
    local v25 = nil

    if v16 ~= nil and not v16.isHandled then
        local errorCode = if not submit then v16.errorCode else nil
        v25 = v16.errorTextKey or getAccountUpgradeErrorTextKey(errorCode)
    end

    local onLegalLinkSelected = a1.onLegalLinkSelected

    if FFlagEnableDesktopSsoSignupDialog or FFlagAccountUpgradeOAuthTelemetry then
        v2 = {flow, surface, onLegalLinkSelected}
        v1 = React.useCallback(
            function(a1)
                -- Line: 324
                -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
                -- upvalues: surface (val), onLegalLinkSelected (val)
                -- types: a1: string
                if a1 == "terms" then
                    if FFlagAccountUpgradeOAuthTelemetry then
                        AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "terms")
                    end

                    if not onLegalLinkSelected then
                        return
                    end

                    onLegalLinkSelected("terms")

                    return
                end

                if a1 == "privacy" then
                    if FFlagAccountUpgradeOAuthTelemetry then
                        AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "privacy")
                    end

                    if onLegalLinkSelected then
                        onLegalLinkSelected("privacy")
                    end
                end
            end,
            v2
        )
    elseif not FFlagAccountUpgradeOAuthDialogFitsContent then
        v1 = nil
    else
        v2 = {flow, surface, onLegalLinkSelected}
        v1 = React.useCallback(
            function(a1)
                -- Line: 324
                -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
                -- upvalues: surface (val), onLegalLinkSelected (val)
                -- types: a1: string
                if a1 == "terms" then
                    if FFlagAccountUpgradeOAuthTelemetry then
                        AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "terms")
                    end

                    if not onLegalLinkSelected then
                        return
                    end

                    onLegalLinkSelected("terms")

                    return
                end

                if a1 == "privacy" then
                    if FFlagAccountUpgradeOAuthTelemetry then
                        AccountUpgradeAnalytics.reportLegalLinkActivated(flow, surface, "privacy")
                    end

                    if onLegalLinkSelected then
                        onLegalLinkSelected("privacy")
                    end
                end
            end,
            v2
        )
    end

    local u309 = FFlagEnableDesktopSsoSignupDialog

    if u309 then
        u309 = false

        if u7.capturesAuditContent == true then
            u309 = GetFFlagEnableAuditForSinglePageSignUp()
        end
    end

    v2 = resolveLegalText(u7, a1)
    local activeKey = v2.activeKey
    local linkedPlatformAccountName = v2.linkedPlatformAccountName
    local u334 = FFlagAccountUpgradeSendAgreementIds

    if u334 then
        u334 = false

        if flow == AccountUpgradeFlow.OAuth then
            u334 = false

            if submit == nil then
                u334 = activeKey ~= nil
            end
        end
    end

    local u340 = if not FFlagAccountUpgradeSendAgreementIds then nil else useSignupAgreementIds(u334)
    local u414 = useLocalization({
        birthdayLabel = "Authentication.SignUp.Label.Birthday",
        birthdayPlaceholder = "Authentication.SignUp.Description.BirthdayHint",
        usernamePlaceholder = "Authentication.SignUp.Message.Username.NoRealNameUse",
        usernameSuggestionPrompt = "Authentication.SignUp.Description.Try",
        passwordPlaceholder = "Authentication.SignUp.Label.PasswordPlaceholder",
        emailLabel = "Authentication.Login.Label.Email",
        emailPlaceholder = "Authentication.SignUp.Label.EnterYourEmail",
        genderLabel = "Authentication.SignUp.Label.Gender",
        femaleText = "Authentication.SignUp.Label.GenderFemale",
        maleText = "Authentication.SignUp.Label.GenderMale",
        titleText = u7.titleTextKey,
        subtitleText = u7.subtitleTextKey,
        legalText = v2.standardKey,
        legalTextTemplate = if not u309 then nil else activeKey,
        usernameTitle = if not u309 then nil else "Authentication.Login.Label.Username",
        passwordTitle = if not u309 then nil else "CommonUI.Messages.Label.Password",
        saveText = u7.submitTextKey,
        emailError = if value_3 == "" then nil else if v23 then nil else "Authentication.SignUp.Response.InvalidEmail",
        submitError = v25,
        monthText = v24,
        dayAffix = DateHelper.DayAffixLocalizationKey,
        yearAffix = DateHelper.YearAffixLocalizationKey,
    })
    local legalText = nil

    if FFlagEnableDesktopSsoSignupDialog then
        legalText = useLocalization({
            legalText = if not linkedPlatformAccountName then
                nil
            else
                {
                    u7.linkedAccountLegalTextKey,
                    platform = linkedPlatformAccountName,
                    ctaButton = u414.saveText,
                },
        }).legalText
    end

    if not FFlagEnableDesktopSsoSignupDialog then
        v3 = nil
    else
        local useMemo = React.useMemo
        v4 = {
            u309,
            u7,
            activeKey,
            linkedPlatformAccountName,
            u414.saveText,
            u414.birthdayLabel,
            u414.usernameTitle,
            u414.passwordTitle,
            u414.emailLabel,
            u414.genderLabel,
            u414.legalTextTemplate,
        }
        v3 = useMemo(
            function()
                -- Line: 403
                -- upvalues: u309 (val), u7 (val), AccountUpgradeField (upval), u414 (val), activeKey (val)
                -- upvalues: linkedPlatformAccountName (val), u141 (upval)
                if not u309 then
                    return nil
                end

                local u2 = {}

                local function add(a1, a2, a3)
                    -- Line: 409
                    -- upvalues: u2 (val)
                    -- types: a1: string, a2: string?, a3: table?
                    if a2 ~= nil then
                        table.insert(
                            u2,
                            {translationKey = a1, translatedSourceString = a2, parameters = a3}
                        )
                    end
                end

                local Birthday = AccountUpgradeField.Birthday
                local v1 = true

                if table.find(u7.requiredFields, Birthday) == nil then
                    v1 = table.find(u7.optionalFields, Birthday) ~= nil
                end

                if v1 then
                    local birthdayLabel = u414.birthdayLabel

                    if birthdayLabel ~= nil then
                        table.insert(
                            u2,
                            {
                                translationKey = "Authentication.SignUp.Label.Birthday",
                                translatedSourceString = birthdayLabel,
                            }
                        )
                    end
                end

                local usernameTitle = u414.usernameTitle

                if usernameTitle ~= nil then
                    table.insert(
                        u2,
                        {
                            translationKey = "Authentication.Login.Label.Username",
                            translatedSourceString = usernameTitle,
                        }
                    )
                end

                local Password = AccountUpgradeField.Password
                v1 = true

                if table.find(u7.requiredFields, Password) == nil then
                    v1 = table.find(u7.optionalFields, Password) ~= nil
                end

                if v1 then
                    local passwordTitle = u414.passwordTitle

                    if passwordTitle ~= nil then
                        table.insert(
                            u2,
                            {
                                translationKey = "CommonUI.Messages.Label.Password",
                                translatedSourceString = passwordTitle,
                            }
                        )
                    end
                end

                local Email = AccountUpgradeField.Email
                v1 = true

                if table.find(u7.requiredFields, Email) == nil then
                    v1 = table.find(u7.optionalFields, Email) ~= nil
                end

                if v1 then
                    local emailLabel = u414.emailLabel

                    if emailLabel ~= nil then
                        table.insert(
                            u2,
                            {
                                translationKey = "Authentication.Login.Label.Email",
                                translatedSourceString = emailLabel,
                            }
                        )
                    end
                end

                local Gender = AccountUpgradeField.Gender
                v1 = true

                if table.find(u7.requiredFields, Gender) == nil then
                    v1 = table.find(u7.optionalFields, Gender) ~= nil
                end

                if v1 then
                    local genderLabel = u414.genderLabel

                    if genderLabel ~= nil then
                        table.insert(
                            u2,
                            {
                                translationKey = "Authentication.SignUp.Label.Gender",
                                translatedSourceString = genderLabel,
                            }
                        )
                    end
                end

                if activeKey then
                    local legalTextTemplate = u414.legalTextTemplate
                    local v2 = if not linkedPlatformAccountName then
                        u141
                    else
                        {platform = linkedPlatformAccountName, ctaButton = u414.saveText}

                    if legalTextTemplate ~= nil then
                        table.insert(
                            u2,
                            {
                                translationKey = activeKey,
                                translatedSourceString = legalTextTemplate,
                                parameters = v2,
                            }
                        )
                    end
                end

                return u2
            end,
            v4
        )
    end

    local v26 = ""

    if u57 ~= nil and u414.monthText ~= nil then
        v26 = DateHelper:GetFormattedFullString(u414.monthText, u57.Day, u414.dayAffix, u57.Year, u414.yearAffix, " ", LocalizationService.RobloxLocaleId)
    end

    local v27 = {spec = u7}
    local v28 = {}
    local Birthday = AccountUpgradeField.Birthday
    v28[Birthday] = u57 ~= nil
    local Username = AccountUpgradeField.Username
    local v29 = false

    if value ~= "" then
        v29 = v10 ~= InputValidity.Invalid
    end

    v28[Username] = v29
    local Password = AccountUpgradeField.Password
    v29 = false

    if value_2 ~= "" then
        v29 = v11 == InputValidity.Valid
    end

    v28[Password] = v29
    v27.isSatisfied = v28
    v4 = resolveFieldStates(v27)
    v27 = v4[AccountUpgradeField.Username]
    v28 = v4[AccountUpgradeField.Password]

    assert(v27 ~= nil, "Account upgrade flow must include a username state")

    local v30 = {u57, currentUsername}
    local v31 = React.useMemo(
        function() -- Line: 490; upvalues: u57 (val), UsernameValidationContext (upval), currentUsername (val)
            return {
                birthday = if not u57 then "" else u57:FormatForEndpoint(),
                context = UsernameValidationContext.Signup,
                currentUsername = currentUsername,
            }
        end,
        v30
    )
    local v32 = {value}
    v29 = React.useMemo(
        function() -- Line: 499; upvalues: value (val)
            return {username = value}
        end,
        v32
    )
    local useCallback_4 = React.useCallback
    local v33 = {u35, u57, u156.valueRef}
    v30 = useCallback_4(
        function(a1, a2)
            -- Line: 509
            -- upvalues: u70 (val), u57 (val), UsernameSuggestor (upval), u35 (val), UsernameValidationContext (upval)
            -- upvalues: u156 (val), u107 (val)
            -- types: a1: string
            u70(a2)

            if u57 ~= nil and a1 ~= "" then
                (UsernameSuggestor.suggestUsernames(u35, a1, u57:FormatForEndpoint(), UsernameValidationContext.Signup)):andThen(function(a1_2)
                    -- Line: 522
                    -- upvalues: u156 (upval), a1 (val), u107 (upval)
                    -- types: a1_2: table
                    if u156.valueRef.current == a1 and a1_2.shouldUpdateState then
                        u107(
                            a1_2.suggestions or {}
                        )
                    end
                end)
            end
        end,
        v33
    )
    v32 = React.useCallback(
        function(a1, a2) -- Line: 533; upvalues: u76 (val); types: a1: string
            u76(a2)
        end,
        {}
    )
    local onFieldInteraction = if not FFlagEnableDesktopSsoSignupDialog then nil else a1.onFieldInteraction
    local v34 = {flow, surface, onFieldInteraction}
    local v35 = React.useCallback(
        function()
            -- Line: 539
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val), onFieldInteraction (val), u87 (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportBirthdayActivated(flow, surface)
            end

            if onFieldInteraction then
                onFieldInteraction("BirthdayFocused")
            end

            u87(true)
        end,
        v34
    )
    local v36 = {flow, surface}
    local v37 = React.useCallback(
        function()
            -- Line: 549
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val), u87 (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportBirthdayPickerClosed(flow, surface)
            end

            u87(false)
        end,
        v36
    )

    if not FFlagAccountUpgradeOAuthTelemetry then
        v34 = nil
    else
        v5 = {flow, surface}
        v34 = React.useCallback(
            function() -- Line: 557; upvalues: AccountUpgradeAnalytics (upval), flow (val), surface (val)
                AccountUpgradeAnalytics.reportBirthdayPickerAllPicked(flow, surface)
            end,
            v5
        )
    end

    local v38 = {flow, surface, onFieldInteraction}
    v36 = React.useCallback(
        function(a1)
            -- Line: 562
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val), onFieldInteraction (val), u58 (val), u87 (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportBirthdayConfirmed(flow, surface)
            end

            if onFieldInteraction then
                onFieldInteraction("BirthdayConfirmed")
            end

            u58(a1)
            u87(false)
        end,
        v38
    )

    if FFlagEnableDesktopSsoSignupDialog then
        v6 = {flow, surface, onFieldInteraction}
        v5 = React.useCallback(
            function()
                -- Line: 574
                -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
                -- upvalues: surface (val), onFieldInteraction (val)
                if FFlagAccountUpgradeOAuthTelemetry then
                    AccountUpgradeAnalytics.reportUsernameFocused(flow, surface)
                end

                if onFieldInteraction then
                    onFieldInteraction("UsernameFocused")
                end
            end,
            v6
        )
    elseif not FFlagAccountUpgradeOAuthTelemetry then
        v5 = nil
    else
        v6 = {flow, surface, onFieldInteraction}
        v5 = React.useCallback(
            function()
                -- Line: 574
                -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
                -- upvalues: surface (val), onFieldInteraction (val)
                if FFlagAccountUpgradeOAuthTelemetry then
                    AccountUpgradeAnalytics.reportUsernameFocused(flow, surface)
                end

                if onFieldInteraction then
                    onFieldInteraction("UsernameFocused")
                end
            end,
            v6
        )
    end

    if not FFlagEnableDesktopSsoSignupDialog then
        v38 = nil
    else
        v7 = {onFieldInteraction}
        v38 = React.useCallback(
            function() -- Line: 585; upvalues: onFieldInteraction (val)
                if onFieldInteraction then
                    onFieldInteraction("PasswordFocused")
                end
            end,
            v7
        )
    end

    if FFlagEnableDesktopSsoSignupDialog then
        v8 = {flow, surface, u81, onFieldInteraction}
        v6 = React.useCallback(
            function(a1)
                -- Line: 594
                -- upvalues: UserGender (upval), u81 (val), FFlagAccountUpgradeOAuthTelemetry (upval)
                -- upvalues: AccountUpgradeAnalytics (upval), flow (val), surface (val), onFieldInteraction (val)
                -- upvalues: u82 (val)
                -- types: a1: string
                local v1 = if a1 ~= UserGender.Unknown then a1 else u81

                if FFlagAccountUpgradeOAuthTelemetry then
                    AccountUpgradeAnalytics.reportGenderActivated(flow, surface, v1)
                end

                if onFieldInteraction then
                    onFieldInteraction(if v1 ~= UserGender.Male then "GenderFemaleActivated" else "GenderMaleActivated")
                end

                u82(a1)
            end,
            v8
        )
    elseif not FFlagAccountUpgradeOAuthTelemetry then
        v6 = nil
    else
        v8 = {flow, surface, u81, onFieldInteraction}
        v6 = React.useCallback(
            function(a1)
                -- Line: 594
                -- upvalues: UserGender (upval), u81 (val), FFlagAccountUpgradeOAuthTelemetry (upval)
                -- upvalues: AccountUpgradeAnalytics (upval), flow (val), surface (val), onFieldInteraction (val)
                -- upvalues: u82 (val)
                -- types: a1: string
                local v1 = if a1 ~= UserGender.Unknown then a1 else u81

                if FFlagAccountUpgradeOAuthTelemetry then
                    AccountUpgradeAnalytics.reportGenderActivated(flow, surface, v1)
                end

                if onFieldInteraction then
                    onFieldInteraction(if v1 ~= UserGender.Male then "GenderFemaleActivated" else "GenderMaleActivated")
                end

                u82(a1)
            end,
            v8
        )
    end

    local v39 = {flow, surface}
    v7 = React.useCallback(
        function()
            -- Line: 608
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val), u92 (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportCloseButtonClicked(flow, surface)
            end

            u92(true)
        end,
        v39
    )
    local v40 = {flow, surface}
    v8 = React.useCallback(
        function()
            -- Line: 615
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (val)
            -- upvalues: surface (val), u92 (val)
            if FFlagAccountUpgradeOAuthTelemetry then
                AccountUpgradeAnalytics.reportCloseWarningBack(flow, surface)
            end

            u92(false)
        end,
        v40
    )
    local onSignOut = a1.onSignOut
    local v41 = {flow, surface, onSignOut}
    v40 = React.useMemo(
        function()
            -- Line: 623
            -- upvalues: onSignOut (val), FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval)
            -- upvalues: flow (val), surface (val)
            if onSignOut == nil then
                return nil
            end

            return function()
                -- Line: 627
                -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), AccountUpgradeAnalytics (upval), flow (upval)
                -- upvalues: surface (upval), onSignOut (upval)
                if FFlagAccountUpgradeOAuthTelemetry then
                    AccountUpgradeAnalytics.reportCloseWarningClose(flow, surface)
                end

                onSignOut()
            end
        end,
        v41
    )
    local onClose = nil

    if u7.canDismiss then
        onClose = if not u7.signsOutOnDismiss then
            a1.onClose
        else
            if a1.onSignOut == nil then nil else if u96 then nil else v7
    end

    v41 = computeIsAccountUpgradeButtonEnabled({
        birthday = u57,
        username = value,
        password = value_2,
        usernameValid = v10,
        passwordValid = v11,
        email = value_3,
        emailValid = v23,
        isSubmitting = u96,
        requiredFields = u7.requiredFields,
    })
    local v42 = {u101, onFieldInteraction}
    local v43 = React.useCallback(
        function() -- Line: 658; upvalues: onFieldInteraction (val), u101 (val), u102 (val)
            if onFieldInteraction then
                onFieldInteraction(if not u101 then "PasswordHidden" else "PasswordShown")
            end

            u102(function(a1) -- Line: 662
                return not a1
            end)
        end,
        v42
    )
    local useCallback_16 = React.useCallback
    local v44 = {flow, surface, u156.onChanged}
    local v45 = useCallback_16(
        function(a1)
            -- Line: 667
            -- upvalues: u156 (val), u107 (val), FFlagAccountUpgradeOAuthTelemetry (upval), flow (val)
            -- upvalues: AccountUpgradeFlow (upval), AccountUpgradeAnalytics (upval), surface (val)
            -- upvalues: authButtonClick (upval), EventStreamConstants (upval)
            -- types: a1: string
            u156.onChanged(a1)
            u107({})

            if FFlagAccountUpgradeOAuthTelemetry and flow == AccountUpgradeFlow.OAuth then
                AccountUpgradeAnalytics.reportUsernameSuggestionSelected(flow, surface, a1)
                return
            end

            authButtonClick(EventStreamConstants.Context.SinglePageSignUpScreen, EventStreamConstants.Button.UsernameSuggestion, a1)
        end,
        v44
    )
    v42 = React.useCallback(
        function() -- Line: 681; upvalues: u112 (val)
            u112(true)
        end,
        {}
    )
    v44 = React.useCallback(
        function() -- Line: 685; upvalues: u112 (val)
            u112(false)
        end,
        {}
    )
    local v46 = if v10 ~= InputValidity.Invalid then {} else if not (#v14 > 0) then {} else v14
    local u1504 = u143

    if FFlagAccountUpgradeMarketingConsent then
        u1504 = useMarketingConsent({spec = u7, flow = flow, surface = surface, birthday = u57})
    end

    local useCallback_19 = React.useCallback
    local v47 = {
        u57,
        currentUsername,
        value_3,
        u32,
        flow,
        u81,
        u340,
        u96,
        u1504.submit,
        u35,
        value_2,
        a1.onSignUpComplete,
        a1.onSignUpFailed,
        submit,
        u48,
        u334,
        u7,
        surface,
        value,
    }
    local v48 = useCallback_19(
        function()
            -- Line: 708
            -- upvalues: u96 (val), u48 (val), authButtonClick (upval), EventStreamConstants (upval)
            -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), flow (val), u32 (val), u97 (val), u117 (val)
            -- upvalues: value (val), value_2 (val), u57 (val), value_3 (val), u81 (val), submit (val), Promise (upval)
            -- upvalues: u334 (val), u340 (val), AccountUpgradeAnalytics (upval), surface (val)
            -- upvalues: AccountUpgradeRequest (upval), u35 (val), u7 (val), u1504 (ref), a1 (val)
            -- upvalues: currentUsername (val), getAccountUpgradeErrorCode (upval), authClientError (upval), u121 (val)
            if u96 then
                return
            end

            if not u48 then
                local v1 = if not FFlagAccountUpgradeOAuthTelemetry then nil else flow
                authButtonClick(EventStreamConstants.Context.AccountUpgrade, EventStreamConstants.Button.Save, v1, nil, nil, u32)
            end

            u97(true)
            u117(nil)

            local u26 = {username = value, password = value_2}
            u26.birthday = if not u57 then "" else u57:FormatForEndpoint()
            u26.age = if not u57 then nil else u57:GetAgeInYears()
            u26.email = value_3
            u26.gender = u81

            ;(if submit then Promise.try(function() -- Line: 736; upvalues: submit (upval), u26 (val), Promise (upval)
                local v1 = submit(u26)

                if not Promise.is(v1) then
                    return Promise.reject({})
                end

                return v1
            end) else if not u334 or not u340 then AccountUpgradeRequest(
                u35,
                {
                    upgradeType = u7.upgradeType,
                    username = u26.username,
                    password = u26.password,
                    birthday = u26.birthday,
                    email = u26.email,
                    gender = u26.gender,
                }
            ) else (u340()):andThen(function(a1)
                -- Line: 744
                -- upvalues: AccountUpgradeAnalytics (upval), flow (upval), surface (upval)
                -- upvalues: AccountUpgradeRequest (upval), u35 (upval), u7 (upval), u26 (val)
                -- types: a1: table?
                if a1 == nil then
                    AccountUpgradeAnalytics.reportAgreementIdsMissing(flow, surface)
                end

                return AccountUpgradeRequest(
                    u35,
                    {
                        upgradeType = u7.upgradeType,
                        username = u26.username,
                        password = u26.password,
                        birthday = u26.birthday,
                        email = u26.email,
                        gender = u26.gender,
                        agreementIds = a1,
                    }
                )
            end)):andThen(
                function()
                    -- Line: 768
                    -- upvalues: FFlagAccountUpgradeOAuthTelemetry (upval), u48 (upval), AccountUpgradeAnalytics (upval)
                    -- upvalues: flow (upval), surface (upval), u1504 (upval), a1 (upval), currentUsername (upval)
                    -- upvalues: value (upval)
                    if FFlagAccountUpgradeOAuthTelemetry and not u48 then
                        AccountUpgradeAnalytics.reportSucceeded(flow, surface)
                    end

                    u1504.submit()

                    local onSignUpComplete = a1.onSignUpComplete
                    local v1 = {isSuccess = true, username = if currentUsername == nil then nil else value}
                    v1.displayName = if currentUsername == nil then
                        nil
                    else
                        if value == currentUsername then nil else value

                    onSignUpComplete(v1)
                end,
                function(a1_2)
                    -- Line: 780
                    -- upvalues: submit (upval), getAccountUpgradeErrorCode (upval), u97 (upval), u117 (upval)
                    -- upvalues: a1 (upval), u48 (upval), authClientError (upval), EventStreamConstants (upval)
                    -- upvalues: u32 (upval), FFlagAccountUpgradeOAuthTelemetry (upval), u121 (upval)
                    -- upvalues: AccountUpgradeAnalytics (upval), flow (upval), surface (upval)
                    local v1 = if submit ~= nil then
                        if type(a1_2) ~= "table" then {} else a1_2
                    else
                        {errorCode = getAccountUpgradeErrorCode(a1_2)}
                    local errorCode = v1.errorCode

                    u97(false)
                    u117(v1)

                    if a1.onSignUpFailed then
                        a1.onSignUpFailed(errorCode)
                    end

                    if not u48 then
                        authClientError(EventStreamConstants.Context.AccountUpgrade, if errorCode == nil then EventStreamConstants.State.Unknown else tostring(errorCode), nil, u32)

                        if FFlagAccountUpgradeOAuthTelemetry and not u121.current then
                            u121.current = true
                            AccountUpgradeAnalytics.reportFirstFailure(flow, surface, errorCode)
                        end
                    end
                end
            )
        end,
        v47
    )
    local v49 = {
        titleText = u414.titleText,
        subtitleText = u414.subtitleText,
        birthdayLabel = u414.birthdayLabel,
        birthday = u57,
        birthdayText = v26,
        birthdayPlaceholder = u414.birthdayPlaceholder,
        usernameTitleTextKey = "Authentication.Login.Label.Username",
    }
    local blockingField = v27.blockingField
    v49.usernameSummaryErrorTextKey = if blockingField ~= nil then
        assert(u145[blockingField], (("Account upgrade field has no blocker error key: %*"):format(blockingField)))
    else
        "Authentication.SignUp.Label.ErrorsWithUsername"
    v49.isUsernamePrerequisiteMet = v27.isUnlocked
    v49.fieldStates = v4
    v49.usernameValidatorAdditionalProps = v31
    v49.usernamePlaceholder = u414.usernamePlaceholder
    v49.username = value
    v49.prefilledUsername = u160.current
    v49.usernameSuggestions = v46
    v49.usernameSuggestionPrompt = ("%*:"):format(u414.usernameSuggestionPrompt)
    v49.usernameSuggestionEventContext = if not FFlagAccountUpgradeOAuthTelemetry then
        nil
    else
        if flow ~= AccountUpgradeFlow.OAuth then
            nil
        else
            EventStreamConstants.Context.AccountUpgrade
    v49.onUsernameSuggestionSelected = v45
    v49.pillClicked = v15
    v49.updatePillClicked = v42
    v49.resetPillClicked = v44
    v49.onUsernameValidated = v30
    v49.passwordTitleTextKey = "CommonUI.Messages.Label.Password"

    if not v28 then
        v47 = "Authentication.SignUp.Label.ErrorsWithPassword"
    else
        local blockingField_2 = v28.blockingField
        v47 = if blockingField_2 ~= nil then
            assert(u145[blockingField_2], (("Account upgrade field has no blocker error key: %*"):format(blockingField_2)))
        else
            "Authentication.SignUp.Label.ErrorsWithPassword"
    end

    v49.passwordSummaryErrorTextKey = v47
    v49.isPasswordPrerequisiteMet = if not v28 then false else v28.isUnlocked
    v49.passwordValidatorAdditionalProps = v29
    v49.passwordPlaceholder = u414.passwordPlaceholder
    v49.onPasswordValidated = v32
    v49.hidePassword = u101
    v49.emailLabel = u414.emailLabel
    v49.emailPlaceholder = u414.emailPlaceholder
    v49.email = value_3
    v49.emailError = u414.emailError
    v49.genderLabel = u414.genderLabel
    v49.femaleText = u414.femaleText
    v49.maleText = u414.maleText
    v49.gender = u81
    v49.saveText = u414.saveText
    v49.isSaveEnabled = v41
    v49.isSubmitting = u96
    v49.submitError = u414.submitError
    v49.legalText = legalText or u414.legalText
    v49.onLegalLinkActivated = v1
    v49.marketingConsentText = u1504.text
    v49.isMarketingConsentChecked = u1504.isChecked
    v49.isMarketingConsentDisabled = u1504.isDisabled
    v49.onMarketingConsentToggled = u1504.onToggled
    v49.boldFieldLabels = FFlagEnableDesktopSsoSignupDialog and u7.boldFieldLabels == true
    v49.fitsDialogToContent = FFlagAccountUpgradeOAuthDialogFitsContent and u7.fitsDialogToContent == true
    v49.auditContent = v3
    v49.isBirthdayPickerOpen = v12
    v49.hasBackdrop = a1.hasBackdrop
    v49.onClose = onClose
    local signsOutOnDismiss = false

    if onClose ~= nil then
        signsOutOnDismiss = u7.signsOutOnDismiss
    end

    v49.confirmsClose = signsOutOnDismiss
    v49.isCloseConfirmationOpen = v13
    v49.onCloseConfirmationBack = v8
    v49.onSignOut = v40
    v49.onBirthdayActivated = v35
    v49.onBirthdayConfirmed = v36
    v49.onBirthdayPickerClosed = v37
    v49.onBirthdayPickerAllPicked = v34
    v49.onUsernameChanged = u156.onChanged
    v49.onPasswordChanged = v20.onChanged
    v49.onEmailChanged = v21.onChanged
    v49.onGenderChanged = v6 or u82
    v49.onUsernameFocused = v5
    v49.onPasswordFocused = v38
    v49.onPasswordVisibilityToggle = v43
    v49.onSaveActivated = v48

    return v49
end