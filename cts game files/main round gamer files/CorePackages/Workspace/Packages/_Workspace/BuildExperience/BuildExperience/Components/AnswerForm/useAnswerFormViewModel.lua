-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AnswerForm.useAnswerFormViewModel
-- Decompile time: 9.18 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(BuildExperience.Chat.chatTypes)
require(script.Parent.AnswerFormView)

local FFlagBuildExperienceAnswerFormStableInput = require(BuildExperience.Flags.FFlagBuildExperienceAnswerFormStableInput)

local function useStableCustomText(a1, a2) -- Line: 26; upvalues: React (val); types: a2: string?
    local u10, u11 = React.useBinding(a1 and a1.getText() or "")
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 28; upvalues: a1 (val), u10 (val), u11 (val)
            local v1 = a1 and a1.getText() or ""

            if u10:getValue() ~= v1 then
                u11(v1)
            end
        end,
        v1
    )

    v1 = {a2, a1}
    React.useEffect(
        function() -- Line: 36; upvalues: a2 (val), a1 (val), u10 (val), u11 (val)
            if a2 == nil then
                if a1 == nil then
                    if u10:getValue() ~= "" then
                        u11("")
                    end
                elseif a1.getText() == nil and u10:getValue() ~= "" then
                    u11("")
                end
            end
        end,
        v1
    )

    local u30 = React.useRef(a1)
    u30.current = a1
    local u35 = React.useCallback(
        function(a1) -- Line: 45; upvalues: u11 (val), u30 (val); types: a1: string?
            u11(a1 or "")

            if u30.current then
                u30.current.setText(a1)
            end
        end,
        {}
    )

    return {
        binding = u10,
        setText = u35,
        onChanged = React.useCallback(
            function(a1) -- Line: 53; upvalues: u10 (val), u35 (val); types: a1: string
                if a1 ~= u10:getValue() then
                    u35(a1)
                end
            end,
            {}
        ),
    }
end

return function(a1)
    -- Line: 62
    -- upvalues: React (val), Signals (val), SignalsReact (val), FFlagBuildExperienceAnswerFormStableInput (val)
    -- upvalues: useStableCustomText (val), Foundation (val), useLocalization (val), LocalizationStrings (val)
    -- types: a1: table
    local v1
    local state = a1.state
    local draft = if not state then nil else state.draft
    local v2 = {draft}
    local u385 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 65; upvalues: Signals (upval), draft (val)
                return Signals.createComputed(function(a1) -- Line: 66; upvalues: draft (upval)
                    if draft then
                        return (draft.getText(a1))
                    end

                    return nil
                end)
            end,
            v2
        ))
    )
    v2 = if not FFlagBuildExperienceAnswerFormStableInput then nil else useStableCustomText(draft, u385)
    local v3 = Foundation.Hooks.useTokens()
    local v4 = useLocalization({
        customOption = LocalizationStrings.ANSWER_FORM_CUSTOM_OPTION,
        progress = {
            "CommonUI.Controls.Label.PageCount",
            ["current:int"] = if not state then 0 else state.questionIndex,
            ["total:int"] = if not state then 0 else state.questionCount,
        },
    })

    if state == nil then
        return nil
    end

    local v5 = false

    if a1.actions ~= nil then
        v5 = false

        if a1.onSubmitText ~= nil then
            v5 = a1.onStop ~= nil
        end
    end

    assert(v5, "Active answer form requires actions")

    local actions = a1.actions
    local setText = if not v2 then state.draft.setText else v2.setText
    local onSubmitText = a1.onSubmitText
    local u78 = a1.isReadOnly == true
    local question = state.question
    local v6 = question.responseType == "multi_select"
    local u97 = true

    if #question.options ~= 0 then
        u97 = u385 ~= nil
    end

    local v7 = u385 or ""
    local selectedOptionId = state.selectedOptionId
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in question.options, v9, v10 do
        v1 = {id = j.id, title = j.title, description = j.description}
        v1.isSelected = not u97
            and (if typeof(selectedOptionId) ~= "table" then
                selectedOptionId == j.id
            else
                table.find(selectedOptionId, j.id) ~= nil)

        function v1.onActivated()
            -- Line: 108
            -- upvalues: state (val), u78 (val), setText (val), actions (val), u97 (val), question (val), j (val)
            if not state.isSubmitting and not u78 then
                setText(nil)

                local v1 = actions.onAnswerSelectedByToolCallId[state.toolCallId]

                if v1 ~= nil then
                    if u97 then
                        v1(question, j, true)
                        return
                    end

                    v1(question, j)
                end
            end
        end

        table.insert(v8, v1)
    end

    local u120 = string.match(v7, "^%s*(.-)%s*$") or ""
    v9 = if typeof(selectedOptionId) ~= "table" then
        selectedOptionId ~= nil
    else
        #selectedOptionId > 0
    v10 = actions.onAnswerBackByToolCallId[state.toolCallId] ~= nil
    local isSubmitting = state.isSubmitting

    if not isSubmitting then
        isSubmitting = u78

        if not isSubmitting then
            isSubmitting = if not u97 then not v9 else u120 == ""
        end
    end

    return {
        LayoutOrder = v11.LayoutOrder,
        title = question.question,
        options = v8,
        isMultiSelect = v6,
        isSubmitting = state.isSubmitting,
        isReadOnly = u78,
        isCustom = u97,
        customText = v7,
        customTextBinding = if not v2 then nil else v2.binding,
        customLabel = v4.customOption,
        progressText = v4.progress,
        errorText = v11.errorText,
        showForward = v6 or u97 or v10 and v9 and not state.isSubmitting,
        isForwardDisabled = isSubmitting,
        showBack = v10 and 1 < state.questionIndex,
        isBackDisabled = state.isSubmitting or u78,
        footerInset = v3.Padding.Small,
        onCustomActivated = function() -- Line: 151; upvalues: state (val), u78 (val), setText (val)
            if not state.isSubmitting and not u78 then
                setText("")
            end
        end,
        onCustomChanged = if not v2 then
            function(a1) -- Line: 158; upvalues: state (val); types: a1: string
                state.draft.setText(a1)
            end
        else
            v2.onChanged,
        onForward = function()
            -- Line: 161
            -- upvalues: isSubmitting (val), u97 (val), onSubmitText (val), state (val), question (val), u120 (val)
            -- upvalues: actions (val)
            if isSubmitting then
                return
            end

            if u97 then
                onSubmitText(state.toolCallId, question.id, u120)
                return
            end

            local v1 = actions.onAnswerConfirmedByToolCallId[state.toolCallId]

            if v1 ~= nil then
                v1()
            end
        end,
        onBack = function()
            -- Line: 174
            -- upvalues: state (val), u78 (val), actions (val), u385 (val), u120 (val), setText (val)
            if not state.isSubmitting and not u78 then
                local v1 = actions.onAnswerBackByToolCallId[state.toolCallId]

                if v1 ~= nil then
                    if u385 ~= nil and u120 == "" then
                        setText(nil)
                    end

                    v1()
                end
            end
        end,
        onStop = v11.onStop,
    }
end