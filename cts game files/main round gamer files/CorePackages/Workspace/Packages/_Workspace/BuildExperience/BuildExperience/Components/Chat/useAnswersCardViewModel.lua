-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useAnswersCardViewModel
-- Decompile time: 2.55 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)

require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
require(script.Parent.AnswersCardView)

local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 17
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val)
    -- types: a1: table
    local selectedOptionId, v1, v2, v3
    local v4 = useLocalization({answers = LocalizationStrings.ANSWER_FORM_ANSWERS})
    local v5, u10 = React.useBinding(0)
    local v6 = React.useCallback(
        function(a1) -- Line: 20; upvalues: u10 (val); types: a1: userdata
            u10(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1.prompts, v8, v9 do
        v1 = {}

        if j.customResponseText == nil then
            selectedOptionId = j.selectedOptionId
            v2 = nil
            v3 = nil

            for k, n in j.question.options, v2, v3 do
                if if typeof(selectedOptionId) ~= "table" then
                    selectedOptionId == n.id
                else
                    table.find(selectedOptionId, n.id) ~= nil then
                    table.insert(
                        v1,
                        {
                            title = n.title,
                            description = if n.description == "" then nil else n.description,
                        }
                    )
                end
            end
        else
            table.insert(
                v1,
                {title = j.customResponseText}
            )
        end

        table.insert(
            v7,
            {question = j.question.question, answers = v1}
        )
    end

    return {
        LayoutOrder = a1.LayoutOrder,
        Size = v5:map(function(a1) -- Line: 51; types: a1: number
            return UDim2.new(1, 0, 0, a1)
        end),
        headerText = v4.answers,
        rows = v7,
        onContentSizeChanged = v6,
    }
end