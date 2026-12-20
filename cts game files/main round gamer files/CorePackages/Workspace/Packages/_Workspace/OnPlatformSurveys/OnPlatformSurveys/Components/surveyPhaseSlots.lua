-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.surveyPhaseSlots
-- Decompile time: 8.78 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local FFlagInlineSurveyEnhancements = require(Parent.SharedFlags).FFlagInlineSurveyEnhancements
local inlineSurveyHelpers = require(OnPlatformSurveys.Utils.inlineSurveyHelpers)
local Phase = require(OnPlatformSurveys.Enums.Phase)
local questionRenderers = require(OnPlatformSurveys.Components.Questions.questionRenderers)

require(OnPlatformSurveys.Hooks.inlineSurveyReducer)
require(OnPlatformSurveys.Types.InlineSurveyTypes)

local function LoadingBody(a1)
    -- Line: 60
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local Size_600 = a1.tokens.Size.Size_600
    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y"},
        {
            Line1 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    radius = Radius.Medium,
                    Size = UDim2.new(1, 0, 0, Size_600),
                }
            ),
            Line2 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    radius = Radius.Medium,
                    Size = UDim2.new(1, 0, 0, Size_600),
                }
            ),
            Line3 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 3,
                    radius = Radius.Medium,
                    Size = UDim2.new(0.6, 0, 0, Size_600),
                }
            ),
        }
    )
end

local function QuestionBody(a1)
    -- Line: 83
    -- upvalues: questionRenderers (val), Phase (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = a1.state.questions[a1.state.index]
    return React.createElement(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y"},
        {
            Title = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 1,
                    Text = v1.title,
                }
            ),
            Input = questionRenderers.renderQuestion({
                layoutOrder = 2,
                question = v1,
                answer = a1.state.answer,
                onAnswerChanged = a1.onAnswerChanged,
                isDisabled = a1.state.phase == Phase.Submitting,
            }),
        }
    )
end

return {
    getSlots = function(a1, a2, a3, a4)
        -- Line: 105
        -- upvalues: Phase (val), React (val), Text (val), ButtonVariant (val), LoadingBody (val), QuestionBody (val)
        -- upvalues: FFlagInlineSurveyEnhancements (val), inlineSurveyHelpers (val)
        -- types: a2: table, a4: table
        local v1

        if a1.phase == Phase.Invite then
            return {
                headerTitle = a2.surveyTitle,
                body = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                        Text = a2.inviteBody,
                    }
                ),
                primaryAction = {
                    text = a2.inviteAccept,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a4.onAccept,
                },
            }
        end

        if a1.phase == Phase.Loading then
            return {
                body = React.createElement(
                    LoadingBody,
                    {tokens = a3}
                ),
            }
        end

        if a1.phase == Phase.Error then
            return {
                body = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                        Text = a2.errorText,
                    }
                ),
                primaryAction = {
                    text = a2.retry,
                    variant = ButtonVariant.Standard,
                    onActivated = a4.onRetry,
                },
            }
        end

        if a1.phase == Phase.Completed then
            return {
                headerTitle = a2.completedTitle,
                primaryAction = {
                    text = a2.done,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a4.onDismiss,
                },
            }
        end

        if a1.phase ~= Phase.Started and a1.phase ~= Phase.Submitting then
            return {}
        end

        if a1.questions[a1.index] == nil then
            return {}
        end

        local v2 = a1.phase == Phase.Submitting
        local v3 = React.createElement(
            QuestionBody,
            {state = a1, onAnswerChanged = a4.onAnswerChanged}
        )

        if not FFlagInlineSurveyEnhancements then
            v1 = inlineSurveyHelpers.mergeCurrentAnswerIntoBatch(a1.answersByQuestionId, a1.questions[a1.index], a1.answer)
            return {
                headerTitle = a2.surveyTitle,
                body = v3,
                primaryAction = {
                    text = a2.send,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a4.onSubmit,
                    isLoading = v2,
                    isDisabled = v2 or not inlineSurveyHelpers.canSubmitAll(a1.questions, v1),
                },
            }
        end

        v1 = inlineSurveyHelpers.isLastQuestion(a1.questions, a1.index, a1.answer)
        local v4 = v2
            or not inlineSurveyHelpers.canAdvance(a1.questions, a1.index, a1.answersByQuestionId, a1.answer)
        local v5 = {headerTitle = a2.surveyTitle, body = v3}
        local v6 = {}
        local send = if not v1 then a2.next else a2.send
        v6.text = send
        v6.variant = ButtonVariant.Emphasis
        v6.onActivated = a4.onSubmit
        v6.isLoading = v2
        v6.isDisabled = v4
        v5.primaryAction = v6

        return v5
    end,
}