-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.AccountUpgradeFields
-- Decompile time: 20.34 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AuthCommon = require(Parent.AuthCommon)
local AuthSignup = require(Parent.AuthSignup)
local SharedFlags = require(Parent.SharedFlags)
local UsernameFieldWithSuggestions = require(script.Parent.UsernameFieldWithSuggestions)
local AccountUpgradeFieldError = require(script.Parent.AccountUpgradeFieldError)
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)

require(AccountUpgrade.Utils.resolveFieldStates)

local GetFFlagAuthCollapsingValidatorFoundationInput = SharedFlags.GetFFlagAuthCollapsingValidatorFoundationInput
local CollapsingTextInputValidator = AuthSignup.Components.CollapsingTextInputValidator
local PasswordValidator = AuthSignup.Thunks.PasswordValidator
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local InputLabel = Foundation.InputLabel
local TextInput = Foundation.TextInput
local Chip = Foundation.Chip
local InputSize = Foundation.Enums.InputSize
local InputLabelSize = Foundation.Enums.InputLabelSize
local ChipSize = Foundation.Enums.ChipSize
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local UIConstants = AuthCommon.Common.UIConstants
local UserGender = AuthCommon.Enums.UserGender
local formatBoldRichText = AuthCommon.Utils.formatBoldRichText

return function(a1)
    -- Line: 136
    -- upvalues: InputSize (val), InputLabelSize (val), ChipSize (val), Foundation (val), UserGender (val)
    -- upvalues: GetFFlagAuthCollapsingValidatorFoundationInput (val), formatBoldRichText (val), React (val), View (val)
    -- upvalues: AccountUpgradeField (val), InputLabel (val), Text (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: UsernameFieldWithSuggestions (val), CollapsingTextInputValidator (val), PasswordValidator (val)
    -- upvalues: UIConstants (val), TextInput (val), AccountUpgradeFieldError (val), Chip (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local form = a1.form
    local Large = if not (a1.size == InputSize.Large) then
        InputSize.Medium
    else
        InputSize.Large
    local Large_2 = if not v2 then InputLabelSize.Medium else InputLabelSize.Large
    local Large_3 = if not v2 then ChipSize.Medium else ChipSize.Large
    local v6 = Foundation.Hooks.useTokens()
    local u34 = form.gender == UserGender.Female
    local u40 = form.gender == UserGender.Male
    local v7 = GetFFlagAuthCollapsingValidatorFoundationInput()
    local Color3 = v6.Color.Content.Default.Color3
    local fieldStates = form.fieldStates
    local u61 = true

    if a1.boldLabels ~= true then
        u61 = form.boldFieldLabels == true
    end

    local function labelText(a1) -- Line: 152; upvalues: u61 (val), formatBoldRichText (upval); types: a1: string
        if u61 then
            return (formatBoldRichText(a1))
        end

        return a1
    end

    local createElement = React.createElement
    local v8 = {tag = "col gap-large size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v9 = {}

    if fieldStates[AccountUpgradeField.Birthday] == nil then
        v1 = nil
    else
        local createElement_2 = React.createElement
        v3 = {}
        local createElement_3 = React.createElement
        v4 = {isRequired = true, LayoutOrder = 1, testId = "AccountUpgradeBirthdayLabel"}
        local birthdayLabel = form.birthdayLabel
        v4.Text = if not u61 then birthdayLabel else formatBoldRichText(birthdayLabel)
        v4.RichText = u61
        v4.size = Large_2
        v3.Label = createElement_3(InputLabel, v4)
        local createElement_4 = React.createElement
        v4 = {
            LayoutOrder = 2,
            testId = "AccountUpgradeBirthdayField",
            tag = {
                ["row flex-between align-y-center padding-medium stroke-standard stroke-position-inner radius-medium stroke-emphasis"] = true,
                ["size-full-1000"] = not v2,
                ["size-full-1200"] = v2,
            },
            onActivated = form.onBirthdayActivated,
        }
        v5 = {}
        local createElement_5 = React.createElement
        local v10 = {LayoutOrder = 1}
        local birthdayText = if form.birthdayText == "" then
            form.birthdayPlaceholder
        else
            form.birthdayText
        v10.Text = birthdayText
        v10.tag = {
            ["auto-xy text-align-x-left"] = true,
            ["text-body-medium"] = not v2,
            ["text-body-large"] = v2,
            ["content-emphasis"] = form.birthdayText ~= "",
            ["content-muted"] = form.birthdayText == "",
        }
        v5.Text = createElement_5(Text, v10)
        v5.CalendarIcon = React.createElement(
            Icon,
            {
                LayoutOrder = 2,
                testId = "AccountUpgradeBirthdayIcon",
                name = IconName.Calendar,
                size = IconSize.Small,
                style = v6.Color.Content.Muted,
            }
        )
        v3.BirthdayButton = createElement_4(View, v4, v5)
        v1 = createElement_2(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1},
            v3
        )
    end

    v9.BirthdayField = v1
    v9.UsernameField = if fieldStates[AccountUpgradeField.Username] == nil then
        nil
    else
        React.createElement(
            UsernameFieldWithSuggestions,
            {
                LayoutOrder = 2,
                titleTextKey = form.usernameTitleTextKey,
                isTitleBold = u61,
                inputSize = Large,
                titleSize = Large_2,
                summaryErrorTextKey = form.usernameSummaryErrorTextKey,
                isPrerequisiteMet = form.isUsernamePrerequisiteMet,
                validatorAdditionalProps = form.usernameValidatorAdditionalProps,
                placeholderText = form.usernamePlaceholder,
                username = form.username,
                prefilledUsername = form.prefilledUsername,
                suggestions = form.usernameSuggestions,
                suggestionPrompt = form.usernameSuggestionPrompt,
                eventContext = form.usernameSuggestionEventContext,
                onSuggestionSelected = form.onUsernameSuggestionSelected,
                pillClicked = form.pillClicked,
                updatePillClicked = form.updatePillClicked,
                resetPillClicked = form.resetPillClicked,
                onTextChanged = form.onUsernameChanged,
                onTextValidated = form.onUsernameValidated,
                onFocused = form.onUsernameFocused,
                onIssueConditionChanged = form.onUsernameIssueConditionChanged,
                useFoundationTextInput = v7,
                contentGap = v6.Gap.Small,
                colorContentOverride = Color3,
            }
        )

    if fieldStates[AccountUpgradeField.Password] == nil then
        v1 = nil
    else
        local createElement_8 = React.createElement
        v3 = {}
        local createElement_9 = React.createElement
        v4 = {
            layoutOrder = 1,
            useFoundationTitle = true,
            foundationTitleIsRequired = true,
            paddingTopOverride = 0,
            useTrailingPadding = true,
            titleTextKey = form.passwordTitleTextKey,
            summaryErrorTextKey = form.passwordSummaryErrorTextKey,
            prerequisiteMet = form.isPasswordPrerequisiteMet,
            placeholderText = form.passwordPlaceholder,
            textInputType = if not form.hidePassword then
                Enum.TextInputType.PasswordShown
            else
                Enum.TextInputType.Password,
            returnKeyType = Enum.ReturnKeyType.Next,
            validator = PasswordValidator,
            validatorAdditionalProps = form.passwordValidatorAdditionalProps,
            onInputTextChanged = form.onPasswordChanged,
            onInputTextValidated = form.onPasswordValidated,
            textBoxFocusedCallback = form.onPasswordFocused,
            useFoundationTextInput = v7,
            foundationInputSize = Large,
            foundationTitleSize = Large_2,
            foundationTitleIsBold = u61,
        }
        v5 = {}
        local HIDE_PASSWORD_ICON = if not form.hidePassword then
            UIConstants.SHOW_PASSWORD_ICON
        else
            UIConstants.HIDE_PASSWORD_ICON
        v5.name = HIDE_PASSWORD_ICON
        v5.onActivated = form.onPasswordVisibilityToggle
        v4.foundationIconTrailing = v5
        v4.contentGapOverride = v6.Gap.Small
        v4.colorContentOverride = Color3
        v3.Validator = createElement_9(CollapsingTextInputValidator, v4)
        v1 = createElement_8(
            View,
            {tag = "col size-full-0 auto-y", LayoutOrder = 3, testId = "AccountUpgradePasswordField"},
            v3
        )
    end

    v9.PasswordField = v1

    if fieldStates[AccountUpgradeField.Email] == nil then
        v1 = nil
    else
        local createElement_10 = React.createElement
        v3 = {}
        local createElement_11 = React.createElement
        v4 = {LayoutOrder = 1, testId = "AccountUpgradeEmailLabel"}
        local emailLabel = form.emailLabel
        v4.Text = if not u61 then emailLabel else formatBoldRichText(emailLabel)
        v4.RichText = u61
        v4.size = Large_2
        v3.Label = createElement_11(InputLabel, v4)
        local createElement_12 = React.createElement
        v4 = {
            label = "",
            LayoutOrder = 2,
            testId = "AccountUpgradeEmailInput",
            text = form.email,
            placeholder = form.emailPlaceholder,
            textInputType = Enum.TextInputType.Email,
            onChanged = form.onEmailChanged,
        }
        v5 = false

        if form.emailError ~= nil then
            v5 = form.emailError ~= ""
        end

        v4.hasError = v5
        v4.width = UDim.new(1, 0)
        v4.size = Large
        v3.Input = createElement_12(TextInput, v4)
        v3.Error = React.createElement(
            AccountUpgradeFieldError,
            {LayoutOrder = 3, text = form.emailError}
        )
        v1 = createElement_10(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 4},
            v3
        )
    end

    v9.EmailField = v1

    if fieldStates[AccountUpgradeField.Gender] == nil then
        v1 = nil
    else
        local createElement_14 = React.createElement
        v3 = {}
        local createElement_15 = React.createElement
        v4 = {LayoutOrder = 1, testId = "AccountUpgradeGenderLabel"}
        local genderLabel = form.genderLabel
        v4.Text = if not u61 then genderLabel else formatBoldRichText(genderLabel)
        v4.RichText = u61
        v4.size = Large_2
        v3.Label = createElement_15(InputLabel, v4)
        v3.Options = React.createElement(
            View,
            {tag = "row gap-small size-full-0 auto-y", LayoutOrder = 2},
            {
                Female = React.createElement(
                    Chip,
                    {
                        LayoutOrder = 1,
                        testId = "AccountUpgradeGenderFemale",
                        text = form.femaleText,
                        leading = IconName.HeadFemale,
                        size = Large_3,
                        isChecked = u34,
                        onActivated = function() -- Line: 331; upvalues: form (val), u34 (val), UserGender (upval)
                            form.onGenderChanged(if not u34 then UserGender.Female else UserGender.Unknown)
                        end,
                    }
                ),
                Male = React.createElement(
                    Chip,
                    {
                        LayoutOrder = 2,
                        testId = "AccountUpgradeGenderMale",
                        text = form.maleText,
                        leading = IconName.HeadMale,
                        size = Large_3,
                        isChecked = u40,
                        onActivated = function() -- Line: 342; upvalues: form (val), u40 (val), UserGender (upval)
                            form.onGenderChanged(if not u40 then UserGender.Male else UserGender.Unknown)
                        end,
                    }
                ),
            }
        )
        v1 = createElement_14(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 5},
            v3
        )
    end

    v9.GenderField = v1

    return createElement(View, v8, v9)
end