-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useActivitySummaryLabel
-- Decompile time: 5.59 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext

require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useStepRows = require(script.Parent.useStepRows)
local useReactiveValue = activityLabelHelpers.useReactiveValue
local localizeStepLabel = useStepRows.localizeStepLabel
local useStepRows_2 = useStepRows.useStepRows
local u42 = {}
local u43 = {
    assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
    assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
    questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER,
    questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE,
    questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE,
    tool = LocalizationStrings.CHAT_TOOL,
}

local function getActivitySummaryLabel(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 63
    -- upvalues: useStepRows (val), LocalizationStrings (val), localizeStepLabel (val)
    -- types: a2: string, a3: boolean, a4: table, a6: table
    local v1 = useStepRows.getHeaderStep(a1, a3, useStepRows.getNamedStep(a1.key, a4), a5)

    if v1 ~= nil then
        return v1.title, v1
    end

    local v2 = {}
    v2[LocalizationStrings.CHAT_ASSIGNING_TASKS] = a6.assigningTasks
    v2[LocalizationStrings.CHAT_ASSISTANT_LOADING] = a6.assistantLoading
    v2[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = a6.questionComposerAnswer
    v2[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = a6.questionMultiple
    v2[LocalizationStrings.CHAT_QUESTION_SINGLE] = a6.questionSingle

    return localizeStepLabel(a2, a1.summaryToolActivity, v2, a6.tool, a7), nil
end

return {
    LABEL_STRINGS = u43,
    getActivitySummaryLabel = getActivitySummaryLabel,
    useActivitySummaryLabel = function(a1, a2)
        -- Line: 89
        -- upvalues: useLocalization (val), u43 (val), LocalizationStrings (val)
        -- upvalues: FFlagBuildExperiencePromptStallMessage (val), React (val), LocalizationRoactContext (val)
        -- upvalues: useReactiveValue (val), u42 (val), useStepRows_2 (val), getActivitySummaryLabel (val)
        local v1 = useLocalization({
            assigningTasks = u43.assigningTasks,
            assistantLoading = u43.assistantLoading,
            assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
            assistantTakingLonger = if not FFlagBuildExperiencePromptStallMessage then
                nil
            else
                LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER,
            questionComposerAnswer = u43.questionComposerAnswer,
            questionMultiple = u43.questionMultiple,
            questionSingle = u43.questionSingle,
            tool = u43.tool,
        })
        local v2 = React.useContext(LocalizationRoactContext)
        local v3 = useReactiveValue(a1.label or "")
        local v4 = useReactiveValue(a1.activityItems or u42)
        local v5, v6 = getActivitySummaryLabel(a1, v3, useReactiveValue(a1.isLoading or false), useStepRows_2(a1), a2, v1, v2)
        local v7 = {
            label = v5,
            stepId = if v6 == nil then nil else ("%*:%*"):format(v6.segmentKey, v6.key),
        }
        local isRunning = false

        if v6 ~= nil then
            isRunning = v6.isRunning
        end

        v7.isStepRunning = isRunning
        v7.labelSource = v3
        v7.activityItems = v4
        v7.takingLongerText = v1.assistantTakingLonger
        v7.stillWorkingText = v1.assistantStillWorking
        v7.localizationContext = v2

        return v7
    end,
}