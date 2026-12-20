-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.AccountUpgradeView
-- Decompile time: 8.60 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RegisterAuditContent = require(Parent.AuthCommon).Components.RegisterAuditContent
local LegalTextWithLinks = require(Parent.AuthCommon).Components.LegalTextWithLinks
local AccountUpgradeFields = require(script.Parent.AccountUpgradeFields)
local AccountUpgradeFieldError = require(script.Parent.AccountUpgradeFieldError)
local BirthdayPickerSheet = require(script.Parent.BirthdayPickerSheet)
local CloseConfirmationDialog = require(script.Parent.CloseConfirmationDialog)
local MarketingConsentCheckbox = require(script.Parent.MarketingConsentCheckbox)
local AccountUpgradeDialog = require(AccountUpgrade.SuccessModal.AccountUpgradeDialog)
local AccountUpgradeDialogActions = require(AccountUpgrade.SuccessModal.AccountUpgradeDialogActions)
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

local function noop() -- Line: 27
end

local function createAuditContent(a1)
    -- Line: 29
    -- upvalues: React (val), RegisterAuditContent (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[j.translationKey] = (React.createElement(RegisterAuditContent, j))
    end

    return React.createElement(React.Fragment, nil, v1)
end

return function(a1)
    -- Line: 37
    -- upvalues: AccountUpgradeField (val), React (val), View (val), AccountUpgradeFields (val)
    -- upvalues: MarketingConsentCheckbox (val), noop (val), InputSize (val), AccountUpgradeDialogActions (val)
    -- upvalues: ButtonVariant (val), AccountUpgradeFieldError (val), LegalTextWithLinks (val), createAuditContent (val)
    -- upvalues: AccountUpgradeDialog (val), BirthdayPickerSheet (val), FFlagAccountUpgradeOAuthTelemetry (val)
    -- upvalues: CloseConfirmationDialog (val)
    local v1
    local v2 = not a1.isSaveEnabled and not a1.isSubmitting
    local v3 = a1.fieldStates[AccountUpgradeField.Birthday] ~= nil
    local onClose = a1.onClose
    local v4 = {onClose}
    local v5 = React.useCallback(
        function(a1) -- Line: 44; upvalues: onClose (val)
            if onClose then
                onClose()
            end
        end,
        v4
    )
    local onSignOut = a1.onSignOut
    local createElement = React.createElement
    local v6 = {
        testId = "AccountUpgradeContent",
        tag = {["col size-full-0 auto-y"] = true, ["padding-top-xsmall"] = a1.subtitleText ~= nil},
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        Fields = React.createElement(
            AccountUpgradeFields,
            {LayoutOrder = 1, form = a1}
        ),
    }
    local createElement_4 = React.createElement
    local v9 = {}

    if a1.marketingConsentText == nil then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v10 = {
            LayoutOrder = 1,
            text = a1.marketingConsentText,
            isChecked = a1.isMarketingConsentChecked == true,
        }
        local isSubmitting = a1.isSubmitting or a1.isMarketingConsentDisabled == true
        v10.isDisabled = isSubmitting
        local onMarketingConsentToggled = a1.onMarketingConsentToggled or noop
        v10.onToggled = onMarketingConsentToggled
        v10.size = InputSize.Small
        v1 = createElement_5(MarketingConsentCheckbox, v10)
    end

    v9.MarketingConsent = v1
    local createElement_6 = React.createElement
    local v11 = {}
    local createElement_7 = React.createElement
    local v12 = {LayoutOrder = 1}
    local v13 = {}
    local v14 = {text = a1.saveText}
    local Standard = if not v2 then ButtonVariant.Emphasis else ButtonVariant.Standard
    v14.variant = Standard
    v14.onActivated = a1.onSaveActivated
    v14.isDisabled = v2
    v14.isLoading = a1.isSubmitting
    v13[1] = v14
    v12.buttons = v13
    v11.Buttons = createElement_7(AccountUpgradeDialogActions, v12)
    v11.Error = React.createElement(
        AccountUpgradeFieldError,
        {LayoutOrder = 2, testId = "AccountUpgradeSubmitError", text = a1.submitError}
    )
    v11.LegalText = if not a1.legalText then
        nil
    else
        React.createElement(
            LegalTextWithLinks,
            {
                LayoutOrder = 3,
                testId = "AccountUpgradeLegalText",
                text = a1.legalText,
                onLinkActivated = a1.onLegalLinkActivated,
            }
        )
    v9.Submit = createElement_6(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2},
        v11
    )
    v8.Actions = createElement_4(
        View,
        {tag = "col gap-large size-full-0 auto-y", LayoutOrder = 2},
        v9
    )
    v7.Body = createElement_2(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y", LayoutOrder = 1, testId = "AccountUpgradeBody"},
        v8
    )
    v7.AuditContent = if not a1.auditContent then nil else createAuditContent(a1.auditContent)
    v4 = createElement(View, v6, v7)
    local createElement_10 = React.createElement
    v7 = {title = a1.titleText, subtitle = a1.subtitleText}
    v7.onClose = if not onClose then nil else if a1.confirmsClose then nil else v5
    v7.onCloseActivated = if not a1.confirmsClose then nil else onClose
    v7.hasBackdrop = a1.hasBackdrop
    v7.fitsContent = a1.fitsDialogToContent
    local isBirthdayPickerOpen = a1.isBirthdayPickerOpen or a1.isCloseConfirmationOpen
    v7.isFocusable = not isBirthdayPickerOpen
    local v15 = {Content = v4}
    v15.BirthdayPicker = if not v3 then
        nil
    else
        React.createElement(
            BirthdayPickerSheet,
            {
                isOpen = a1.isBirthdayPickerOpen,
                birthday = a1.birthday,
                onClose = a1.onBirthdayPickerClosed,
                onConfirm = a1.onBirthdayConfirmed,
                onAllPicked = if not FFlagAccountUpgradeOAuthTelemetry then nil else a1.onBirthdayPickerAllPicked,
            }
        )
    v15.CloseConfirmation = if not a1.isCloseConfirmationOpen or not onSignOut then
        nil
    else
        React.createElement(
            CloseConfirmationDialog,
            {onBack = a1.onCloseConfirmationBack, onSignOut = onSignOut}
        )
    v7.children = v15

    return createElement_10(AccountUpgradeDialog, v7)
end