-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.BirthdayPickerSheet
-- Decompile time: 7.66 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AuthSignup = require(Parent.AuthSignup)
local SharedFlags = require(Parent.SharedFlags)
local useRequireManualSelection = require(AccountUpgrade.Hooks.useRequireManualSelection)
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local AccountUpgradeDialog = require(AccountUpgrade.SuccessModal.AccountUpgradeDialog)
local AccountUpgradeDialogActions = require(AccountUpgrade.SuccessModal.AccountUpgradeDialogActions)
local BirthdayPicker = AuthSignup.Components.BirthdayPicker
local useValidatedBirthday = AuthSignup.Hooks.useValidatedBirthday
local FIntSinglePageSignupMinimumAge = SharedFlags.FIntSinglePageSignupMinimumAge
local ButtonVariant = Foundation.Enums.ButtonVariant

local function BirthdayPickerDialog(a1)
    -- Line: 46
    -- upvalues: useValidatedBirthday (val), FIntSinglePageSignupMinimumAge (val), useRequireManualSelection (val)
    -- upvalues: FFlagAccountUpgradeOAuthTelemetry (val), React (val), useLocalization (val), AccountUpgradeDialog (val)
    -- upvalues: BirthdayPicker (val), AccountUpgradeDialogActions (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2
    local u3, u4 = useValidatedBirthday(FIntSinglePageSignupMinimumAge)
    local v3 = useRequireManualSelection()
    local onAllPicked = a1.onAllPicked
    local u13 = if not FFlagAccountUpgradeOAuthTelemetry then nil else React.useRef(false)

    if not FFlagAccountUpgradeOAuthTelemetry then
        v1 = nil
    else
        v2 = {u4, onAllPicked, u13}
        v1 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 59
                -- upvalues: u4 (val), onAllPicked (val), u13 (val)
                -- types: a1: number?, a2: number?, a3: number?
                u4(a1, a2, a3)

                if onAllPicked and u13 and not u13.current and a1 and a2 and a3 then
                    u13.current = true
                    onAllPicked()
                end
            end,
            v2
        )
    end

    local onConfirm = a1.onConfirm
    local v4 = {u3, onConfirm}
    v2 = React.useCallback(
        function() -- Line: 69; upvalues: u3 (val), onConfirm (val)
            if u3 ~= nil then
                onConfirm(u3)
            end
        end,
        v4
    )
    local onClose = a1.onClose
    local v5 = {onClose}
    v4 = React.useCallback(
        function(a1) -- Line: 78; upvalues: onClose (val)
            onClose()
        end,
        v5
    )
    local v6 = useLocalization({
        titleText = "Authentication.SignUp.Label.SelectBirthdaySentenceCase",
        confirmText = "Authentication.SignUp.Button.OKCaptialized",
    })
    local birthday = a1.birthday

    return React.createElement(
        AccountUpgradeDialog,
        {
            hasBackdrop = true,
            testId = "account-upgrade-birthday-dialog",
            title = v6.titleText,
            onClose = v4,
            children = {
                Picker = React.createElement(
                    BirthdayPicker,
                    {
                        layoutOrder = 1,
                        minAgeAllowed = FIntSinglePageSignupMinimumAge,
                        requireManualSelection = v3,
                        updateBirthday = v1 or u4,
                        initialMonth = if not birthday then nil else birthday.Month,
                        initialDay = if not birthday then nil else birthday.Day,
                        initialYear = if not birthday then nil else birthday.Year,
                    }
                ),
            },
            actions = React.createElement(
                AccountUpgradeDialogActions,
                {
                    LayoutOrder = 3,
                    testId = "account-upgrade-birthday-dialog-actions",
                    buttons = {
                        {
                            text = v6.confirmText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = v2,
                            isDisabled = u3 == nil,
                        },
                    },
                }
            ),
        }
    )
end

return function(a1) -- Line: 131; upvalues: React (val), BirthdayPickerDialog (val); types: a1: table
    if not a1.isOpen then
        return nil
    end

    return React.createElement(BirthdayPickerDialog, a1)
end