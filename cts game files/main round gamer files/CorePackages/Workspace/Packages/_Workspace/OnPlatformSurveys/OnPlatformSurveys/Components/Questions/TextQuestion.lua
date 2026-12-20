-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.Questions.TextQuestion
-- Decompile time: 1.64 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local TextInput = Foundation.TextInput
local View = Foundation.View

require(OnPlatformSurveys.Types.InlineSurveyTypes)

return React.memo(function(a1) -- Line: 21; upvalues: React (val), View (val), TextInput (val); types: a1: table
    local onAnswerChanged = a1.onAnswerChanged
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Input = React.createElement(
                TextInput,
                {
                    label = "",
                    text = a1.answer.text or "",
                    width = UDim.new(1, 0),
                    isDisabled = a1.isDisabled,
                    onChanged = React.useCallback(
                        function(a1) -- Line: 23; upvalues: onAnswerChanged (val); types: a1: string
                            onAnswerChanged({text = a1})
                        end,
                        {onAnswerChanged}
                    ),
                }
            ),
        }
    )
end)