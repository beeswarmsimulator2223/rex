-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Analytics.AccountUpgradeAnalytics
-- Decompile time: 19.80 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local AuthAnalytics = require(Parent.AuthAnalytics)
local AuthCommon = require(Parent.AuthCommon)
local LoggingProtocol = require(Parent.LoggingProtocol)
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local AccountUpgradeSurface = require(AccountUpgrade.AccountUpgradeSurface)
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local UserGender = AuthCommon.Enums.UserGender
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local TelemetryConfigs = AuthAnalytics.TelemetryConfigs
local authButtonClick = AuthAnalytics.Events.authButtonClick
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local authModalShown = AuthAnalytics.Events.authModalShown
local authPageload = AuthAnalytics.Events.authPageload
local default = LoggingProtocol.default
local ActionType = EventStreamConstants.ActionType
local Context = EventStreamConstants.Context
local Button = EventStreamConstants.Button
local Field = EventStreamConstants.Field
local State = EventStreamConstants.State
local u43 = {}
u43[AccountUpgradeSurface.Dialog] = EventStreamConstants.Origin.AccountUpgradeOAuthDialog
u43[AccountUpgradeSurface.FullPage] = EventStreamConstants.Origin.AccountUpgradeOAuthFullPage

local function logCounter(a1, a2, a3, a4) -- Line: 44; upvalues: default (val); types: a4: string?
    default:logRobloxTelemetryCounter(
        a1,
        1,
        {flow = a2, surface = a3, errorCode = a4}
    )
end

return {
    getEventOrigin = function(a1, a2) -- Line: 37; upvalues: AccountUpgradeFlow (val), u43 (val)
        if a1 == AccountUpgradeFlow.OAuth then
            return u43[a2]
        end

        return a1
    end,
    reportOpened = function(a1, a2)
        -- Line: 61
        -- upvalues: AccountUpgradeFlow (val), FFlagAccountUpgradeOAuthTelemetry (val), authPageload (val)
        -- upvalues: Context (val), u43 (val), TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authPageload(Context.AccountUpgrade, if not FFlagAccountUpgradeOAuthTelemetry then nil else a1, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradePageMountConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportCloseButtonClicked = function(a1, a2)
        -- Line: 71
        -- upvalues: AccountUpgradeFlow (val), u43 (val), FFlagAccountUpgradeOAuthTelemetry (val), authButtonClick (val)
        -- upvalues: Context (val), Button (val), authModalShown (val), TelemetryConfigs (val), default (val)
        local v1, v2

        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgrade, Button.DismissCornerX, if not FFlagAccountUpgradeOAuthTelemetry then nil else a1, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
        authModalShown(Context.AccountUpgradeCloseWarning, v2, nil, v1)

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeCloseButtonClickedConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportCloseWarningBack = function(a1, a2)
        -- Line: 82
        -- upvalues: AccountUpgradeFlow (val), u43 (val), FFlagAccountUpgradeOAuthTelemetry (val), authButtonClick (val)
        -- upvalues: Context (val), Button (val), TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgradeCloseWarning, Button.Back, if not FFlagAccountUpgradeOAuthTelemetry then nil else a1, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeCloseWarningBackButtonClickedConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportCloseWarningClose = function(a1, a2)
        -- Line: 92
        -- upvalues: AccountUpgradeFlow (val), u43 (val), FFlagAccountUpgradeOAuthTelemetry (val), authButtonClick (val)
        -- upvalues: Context (val), Button (val), TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgradeCloseWarning, Button.Close, if not FFlagAccountUpgradeOAuthTelemetry then nil else a1, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeCloseWarningCloseButtonClickedConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportBirthdayActivated = function(a1, a2)
        -- Line: 102
        -- upvalues: AccountUpgradeFlow (val), u43 (val), authFormInteraction (val), Context (val), Field (val)
        -- upvalues: ActionType (val), State (val)
        local v1

        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.Birthday, ActionType.Focus, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
        authFormInteraction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerOpened, v1)
    end,
    reportBirthdayConfirmed = function(a1, a2)
        -- Line: 111
        -- upvalues: AccountUpgradeFlow (val), authButtonClick (val), Context (val), Button (val), u43 (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgrade, Button.ConfirmBirthday, a1, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportBirthdayPickerClosed = function(a1, a2)
        -- Line: 118
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), State (val)
        -- upvalues: u43 (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerClosedWithoutConfirm, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportBirthdayPickerAllPicked = function(a1, a2)
        -- Line: 130
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), State (val)
        -- upvalues: u43 (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerAllPicked, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportUsernameFocused = function(a1, a2)
        -- Line: 142
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), ActionType (val)
        -- upvalues: u43 (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.Username, ActionType.Focus, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportUsernameSuggestionSelected = function(a1, a2, a3)
        -- Line: 149
        -- upvalues: AccountUpgradeFlow (val), authButtonClick (val), Context (val), Button (val), u43 (val)
        -- types: a3: string
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgrade, Button.UsernameSuggestion, a3, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportGenderActivated = function(a1, a2, a3)
        -- Line: 167
        -- upvalues: AccountUpgradeFlow (val), UserGender (val), Button (val), authButtonClick (val), Context (val)
        -- upvalues: u43 (val)
        -- types: a3: string
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authButtonClick(Context.AccountUpgrade, if a3 ~= UserGender.Male then Button.GenderFemale else Button.GenderMale, a1, nil, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportLegalLinkActivated = function(a1, a2, a3)
        -- Line: 179
        -- upvalues: AccountUpgradeFlow (val), Field (val), authFormInteraction (val), Context (val), u43 (val)
        -- types: a3: string
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, if a3 ~= "terms" then Field.PrivacyPolicy else Field.TermsOfService, a1, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportSucceeded = function(a1, a2)
        -- Line: 191
        -- upvalues: AccountUpgradeFlow (val), authPageload (val), Context (val), State (val), u43 (val)
        -- upvalues: TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authPageload(Context.AccountUpgrade, State.UpgradeSuccess, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeSuccessConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportFirstFailure = function(a1, a2, a3)
        -- Line: 199
        -- upvalues: AccountUpgradeFlow (val), authPageload (val), Context (val), State (val), u43 (val)
        -- upvalues: TelemetryConfigs (val), default (val)
        -- types: a3: number?
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authPageload(Context.AccountUpgrade, State.UpgradeFailure, nil, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeFailureConfig,
            1,
            {
                flow = a1,
                surface = a2,
                errorCode = if a3 == nil then State.Unknown else tostring(a3),
            }
        )
    end,
    reportMarketingConsentShown = function(a1, a2, a3)
        -- Line: 216
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), ActionType (val)
        -- upvalues: u43 (val)
        -- types: a3: boolean
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Shown, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2], a3)
    end,
    reportMarketingConsentToggled = function(a1, a2, a3)
        -- Line: 233
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), ActionType (val)
        -- upvalues: u43 (val)
        -- types: a3: boolean
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Click, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2], a3)
    end,
    reportMarketingConsentSubmitted = function(a1, a2, a3)
        -- Line: 250
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), ActionType (val)
        -- upvalues: u43 (val)
        -- types: a3: boolean
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Submit, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2], a3)
    end,
    reportMarketingConsentAutoOptIn = function(a1, a2)
        -- Line: 267
        -- upvalues: AccountUpgradeFlow (val), authFormInteraction (val), Context (val), Field (val), ActionType (val)
        -- upvalues: u43 (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        authFormInteraction(Context.AccountUpgrade, Field.MarketingEmailAutoOptIn, ActionType.Submit, if a1 ~= AccountUpgradeFlow.OAuth then a1 else u43[a2])
    end,
    reportMarketingConsentWriteSucceeded = function(a1, a2) -- Line: 282; upvalues: AccountUpgradeFlow (val), TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeMarketingConsentWriteSuccessConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
    reportMarketingConsentWriteFailed = function(a1, a2, a3)
        -- Line: 292
        -- upvalues: AccountUpgradeFlow (val), TelemetryConfigs (val), State (val), default (val)
        -- types: a3: number?
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeMarketingConsentWriteFailureConfig,
            1,
            {
                flow = a1,
                surface = a2,
                errorCode = if a3 == nil then State.Unknown else tostring(a3),
            }
        )
    end,
    reportAgreementIdsMissing = function(a1, a2) -- Line: 308; upvalues: AccountUpgradeFlow (val), TelemetryConfigs (val), default (val)
        if a1 ~= AccountUpgradeFlow.OAuth then
            return
        end

        default:logRobloxTelemetryCounter(
            TelemetryConfigs.AccountUpgradeAgreementIdsMissingConfig,
            1,
            {flow = a1, surface = a2}
        )
    end,
}