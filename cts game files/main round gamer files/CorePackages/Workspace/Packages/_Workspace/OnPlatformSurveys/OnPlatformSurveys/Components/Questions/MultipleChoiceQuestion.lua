-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.Questions.MultipleChoiceQuestion
-- Decompile time: 8.53 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local List = Foundation.List
local ListItemInputType = Foundation.Enums.ListItemInputType
local TextInput = Foundation.TextInput
local View = Foundation.View
local FFlagInlineSurveyChoiceTextEntry = require(Parent.SharedFlags).FFlagInlineSurveyChoiceTextEntry
local inlineSurveyHelpers = require(OnPlatformSurveys.Utils.inlineSurveyHelpers)
local InlineQuestionType = require(OnPlatformSurveys.Enums.InlineQuestionType)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local u33 = {}
local u34 = {}

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: InlineQuestionType (val), u34 (val), React (val), u33 (val), List (val)
    -- upvalues: FFlagInlineSurveyChoiceTextEntry (val), inlineSurveyHelpers (val), ListItemInputType (val)
    -- upvalues: TextInput (val), View (val)
    -- types: a1: table
    local question = a1.question
    local answer = a1.answer
    local onAnswerChanged = a1.onAnswerChanged
    local u6 = a1.isDisabled == true
    local u12 = question.type == InlineQuestionType.MultipleChoiceMulti
    local choices = question.choices

    if not choices then
        choices = u34
    end

    local v1 = {answer}
    local u24 = React.useMemo(
        function() -- Line: 41; upvalues: answer (val), u33 (upval)
            local v1 = {}

            for i, j in answer.choiceIds or u33 do
                v1[j] = true
            end

            return v1
        end,
        v1
    )
    local u28 = React.useRef(answer)
    u28.current = answer

    return React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Choices = React.createElement(
                List.Root,
                {
                    LayoutOrder = 1,
                    hasDivider = {hasDivider = true, isInset = false},
                    isContained = {isContained = false, hasMargin = false},
                },
                (React.useMemo(
                    function()
                        -- Line: 53
                        -- upvalues: choices (val), React (upval), List (upval)
                        -- upvalues: FFlagInlineSurveyChoiceTextEntry (upval), u6 (val), onAnswerChanged (val)
                        -- upvalues: inlineSurveyHelpers (upval), answer (val), u12 (val), ListItemInputType (upval)
                        -- upvalues: u24 (val), TextInput (upval), u28 (val)
                        local Checkbox, Item, createElement, createElement_2, v1, v2, v3
                        local v4 = {}
                        local v5 = nil
                        local v6 = nil

                        for i, j in choices, v5, v6 do
                            local id = j.id
                            v3 = string.format("Choice_%d_%s", i, id)
                            createElement = React.createElement
                            Item = List.Item
                            v1 = {
                                title = j.label,
                                LayoutOrder = if not FFlagInlineSurveyChoiceTextEntry then i else i * 2,
                            }
                            v2 = {
                                onActivated = function()
                                    -- Line: 63
                                    -- upvalues: u6 (upval), onAnswerChanged (upval), inlineSurveyHelpers (upval)
                                    -- upvalues: answer (upval), id (val), u12 (upval)
                                    -- upvalues: FFlagInlineSurveyChoiceTextEntry (upval)
                                    if u6 then
                                        return
                                    end

                                    onAnswerChanged({
                                        choiceIds = inlineSurveyHelpers.toggleChoice(answer, id, u12),
                                        choiceTexts = if not FFlagInlineSurveyChoiceTextEntry then
                                            nil
                                        else
                                            answer.choiceTexts,
                                    })
                                end,
                            }
                            Checkbox = if not u12 then
                                ListItemInputType.Radio
                            else
                                ListItemInputType.Checkbox
                            v2.inputType = Checkbox
                            v2.isChecked = u24[id] == true
                            v1.onActivated = v2
                            v4[v3] = (createElement(Item, v1))

                            if FFlagInlineSurveyChoiceTextEntry and j.requiresText == true then
                                v3 = string.format("ChoiceText_%d_%s", i, id)
                                createElement_2 = React.createElement
                                v1 = {
                                    label = "",
                                    text = not (answer.choiceTexts == nil) and answer.choiceTexts[id]
                                        or "",
                                    width = UDim.new(1, 0),
                                    isDisabled = u6,
                                    LayoutOrder = i * 2 + 1,
                                    onChanged = function(a1)
                                        -- Line: 85
                                        -- upvalues: u6 (upval), u28 (upval), id (val), onAnswerChanged (upval)
                                        -- types: a1: string
                                        if u6 then
                                            return
                                        end

                                        local current = u28.current
                                        local v1 = if current.choiceTexts == nil then
                                            {}
                                        else
                                            table.clone(current.choiceTexts)
                                        v1[id] = a1

                                        onAnswerChanged({choiceIds = current.choiceIds, choiceTexts = v1})
                                    end,
                                }
                                v4[v3] = (createElement_2(TextInput, v1))
                            end
                        end

                        return v4
                    end,
                    {choices, answer, u24, u12, u6, onAnswerChanged}
                ))
            ),
        }
    )
end)