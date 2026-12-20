-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.UsernameFieldWithSuggestions
-- Decompile time: 11.29 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AuthAnalytics = require(Parent.AuthAnalytics)
local AuthSignup = require(Parent.AuthSignup)
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local usernameSuggestionShown = AuthAnalytics.Events.usernameSuggestionShown
local FFlagAccountUpgradeOAuthTelemetry = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local CollapsingTextInputValidator = AuthSignup.Components.CollapsingTextInputValidator
local UsernameValidator = AuthSignup.Thunks.UsernameValidator
local View = Foundation.View
local Text = Foundation.Text
local Chip = Foundation.Chip
local InputSize = Foundation.Enums.InputSize
local InputLabelSize = Foundation.Enums.InputLabelSize

local function UsernameSuggestionList(a1)
    -- Line: 56
    -- upvalues: React (val), Chip (val), usernameSuggestionShown (val), EventStreamConstants (val), View (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, v in ipairs(a1.suggestionUsernames) do
        v1 = ("Suggestion%*"):format(i)
        v2[v1] = (React.createElement(
            Chip,
            {
                text = v,
                onActivated = function() -- Line: 68; upvalues: a1 (val), v (val)
                    a1.onUsernameSelected(v)
                end,
                LayoutOrder = i,
            }
        ))
    end

    React.useEffect(
        function() -- Line: 78; upvalues: usernameSuggestionShown (upval), a1 (val), EventStreamConstants (upval)
            usernameSuggestionShown(a1.eventContext, a1.inputUsername, a1.suggestionUsernames, EventStreamConstants.Field.Username)
        end,
        {}
    )

    return React.createElement(
        View,
        {
            tag = "row align-y-top gap-small size-full-0 auto-y padding-top-large",
            testId = "AccountUpgradeUsernameSuggestions",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Prompt = if a1.promptText == nil or a1.promptText == "" then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small text-align-x-left content-emphasis",
                        LayoutOrder = 1,
                        testId = "AccountUpgradeUsernameSuggestionsPrompt",
                        Text = a1.promptText,
                    }
                ),
            Options = React.createElement(
                View,
                {tag = "col align-x-left gap-small auto-xy", LayoutOrder = 2},
                v2
            ),
        }
    )
end

return function(a1)
    -- Line: 109
    -- upvalues: React (val), View (val), CollapsingTextInputValidator (val), UsernameValidator (val), InputSize (val)
    -- upvalues: InputLabelSize (val), UsernameSuggestionList (val), FFlagAccountUpgradeOAuthTelemetry (val)
    -- upvalues: EventStreamConstants (val)
    -- types: a1: table
    local v1
    local u4 = React.useRef(nil)
    local onSuggestionSelected = a1.onSuggestionSelected
    local updatePillClicked = a1.updatePillClicked
    local v2 = {onSuggestionSelected, updatePillClicked}
    local v3 = React.useCallback(
        function(a1)
            -- Line: 115
            -- upvalues: updatePillClicked (val), u4 (val), onSuggestionSelected (val)
            -- types: a1: string
            if updatePillClicked ~= nil then
                updatePillClicked()
            end

            local current = u4.current

            if current ~= nil then
                current.Text = a1
            end

            if onSuggestionSelected ~= nil then
                onSuggestionSelected(a1)
            end
        end,
        v2
    )
    local suggestions = a1.suggestions or {}
    v2 = false

    if #suggestions > 0 then
        v2 = onSuggestionSelected ~= nil
    end

    local createElement = React.createElement
    local v4 = {
        tag = "col size-full-0 auto-y",
        testId = "AccountUpgradeUsernameField",
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        layoutOrder = 1,
        useFoundationTitle = true,
        foundationTitleIsRequired = true,
        paddingTopOverride = 0,
        useTrailingPadding = true,
        titleTextKey = a1.titleTextKey,
        summaryErrorTextKey = a1.summaryErrorTextKey,
        prerequisiteMet = a1.isPrerequisiteMet,
        placeholderText = a1.placeholderText,
        prefilledText = a1.prefilledUsername,
        textInputType = Enum.TextInputType.Username,
        returnKeyType = Enum.ReturnKeyType.Next,
        validator = UsernameValidator,
        validatorAdditionalProps = a1.validatorAdditionalProps,
        onInputTextChanged = a1.onTextChanged,
        onInputTextValidated = a1.onTextValidated,
        textBoxFocusedCallback = a1.onFocused,
        updateIssueCondition = a1.onIssueConditionChanged,
        textBoxRef = u4,
        pillClicked = a1.pillClicked,
        resetPillClicked = a1.resetPillClicked,
        useFoundationTextInput = a1.useFoundationTextInput,
    }
    local inputSize = a1.inputSize or InputSize.Medium
    v6.foundationInputSize = inputSize
    local titleSize = a1.titleSize or InputLabelSize.Medium
    v6.foundationTitleSize = titleSize
    v6.foundationTitleIsBold = a1.isTitleBold
    v6.contentGapOverride = a1.contentGap
    v6.colorContentOverride = a1.colorContentOverride
    v5.Validator = createElement_2(CollapsingTextInputValidator, v6)

    if not v2 then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v6 = {
            LayoutOrder = 2,
            inputUsername = a1.username,
            suggestionUsernames = suggestions,
            promptText = a1.suggestionPrompt,
        }
        local eventContext = if not FFlagAccountUpgradeOAuthTelemetry then
            EventStreamConstants.Context.SinglePageSignUpScreen
        else
            if not a1.eventContext then
                EventStreamConstants.Context.SinglePageSignUpScreen
            else
                a1.eventContext
        v6.eventContext = eventContext
        v6.onUsernameSelected = v3
        v1 = createElement_3(UsernameSuggestionList, v6)
    end

    v5.Suggestions = v1

    return createElement(View, v4, v5)
end