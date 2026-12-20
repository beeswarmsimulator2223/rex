-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.Questions.questionRenderers
-- Decompile time: 4.22 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local FFlagInlineSurveyEnhancements = SharedFlags.FFlagInlineSurveyEnhancements
local FFlagInlineSurveyChoiceTextEntry = SharedFlags.FFlagInlineSurveyChoiceTextEntry
local InlineQuestionType = require(OnPlatformSurveys.Enums.InlineQuestionType)
local MultipleChoiceQuestion = require(OnPlatformSurveys.Components.Questions.MultipleChoiceQuestion)
local TextQuestion = require(OnPlatformSurveys.Components.Questions.TextQuestion)
local ThumbsQuestion = require(OnPlatformSurveys.Components.Questions.ThumbsQuestion)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local function isThumbsQuestion(a1)
    -- Line: 35
    -- upvalues: InlineQuestionType (val), FFlagInlineSurveyChoiceTextEntry (val)
    if a1.type ~= InlineQuestionType.MultipleChoiceSingle then
        return false
    end

    local choices = a1.choices

    if choices ~= nil and #choices == 2 then
        if FFlagInlineSurveyChoiceTextEntry then
            for i, j in choices do
                if j.requiresText == true then
                    return false
                end
            end
        end

        local v1 = {}

        for k, n in choices do
            v1[n.id] = true
        end

        local v2 = false

        if v1["1"] == true then
            v2 = v1["2"] == true
        end

        return v2
    end

    return false
end

return {
    renderQuestion = function(a1)
        -- Line: 58
        -- upvalues: isThumbsQuestion (val), React (val), ThumbsQuestion (val), FFlagInlineSurveyEnhancements (val)
        -- upvalues: InlineQuestionType (val), TextQuestion (val), MultipleChoiceQuestion (val)
        -- types: a1: table
        local question = a1.question

        if isThumbsQuestion(question) then
            return React.createElement(ThumbsQuestion, a1)
        end

        if FFlagInlineSurveyEnhancements and question.type == InlineQuestionType.Text then
            return React.createElement(
                TextQuestion,
                {
                    answer = a1.answer,
                    onAnswerChanged = a1.onAnswerChanged,
                    isDisabled = a1.isDisabled,
                    layoutOrder = a1.layoutOrder,
                }
            )
        end

        if question.type ~= InlineQuestionType.MultipleChoiceSingle
            and question.type ~= InlineQuestionType.MultipleChoiceMulti then
            return nil
        end

        return React.createElement(
            MultipleChoiceQuestion,
            {
                question = question,
                answer = a1.answer,
                onAnswerChanged = a1.onAnswerChanged,
                isDisabled = a1.isDisabled,
                layoutOrder = a1.layoutOrder,
            }
        )
    end,
    isThumbsQuestion = isThumbsQuestion,
}