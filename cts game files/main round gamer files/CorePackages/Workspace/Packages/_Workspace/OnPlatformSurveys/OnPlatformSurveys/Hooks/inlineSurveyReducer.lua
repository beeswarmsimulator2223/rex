-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Hooks.inlineSurveyReducer
-- Decompile time: 5.66 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Dash = require(Parent.Dash)
local FFlagInlineSurveyBranching = require(Parent.SharedFlags).FFlagInlineSurveyBranching
local inlineSurveyHelpers = require(OnPlatformSurveys.Utils.inlineSurveyHelpers)
local Phase = require(OnPlatformSurveys.Enums.Phase)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local u25 = {}

local function getInitialState(a1) -- Line: 51; upvalues: Phase (val), u25 (val); types: a1: boolean?
    return {
        index = 1,
        phase = Phase.Loading,
        hasInvite = a1 == true,
        questions = {},
        answersByQuestionId = {},
        answer = u25,
    }
end

local function closedState(a1)
    -- Line: 65
    -- upvalues: Dash (val), getInitialState (val), Phase (val)
    -- types: a1: boolean
    return Dash.join(
        getInitialState(a1),
        {phase = Phase.Closed}
    )
end

return {
    getInitialState = getInitialState,
    reducer = function(a1, a2)
        -- Line: 69
        -- upvalues: getInitialState (val), closedState (val), Dash (val), Phase (val), inlineSurveyHelpers (val)
        -- upvalues: FFlagInlineSurveyBranching (val), u25 (val)
        -- types: a1: table, a2: table
        if a2.type == "fetchRequested" then
            return (getInitialState(a1.hasInvite))
        end

        if a2.type == "questionsReceived" then
            local response = a2.response

            if response ~= nil and response.shouldPromptSurvey == true then
                local questions = response.questions

                if questions ~= nil and #questions ~= 0 then
                    local join = Dash.join
                    local v1 = getInitialState(a1.hasInvite)
                    local v2 = {}
                    local Invite = if not a1.hasInvite then Phase.Started else Phase.Invite
                    v2.phase = Invite
                    v2.questions = questions
                    v2.surveyId = response.surveyId

                    return join(v1, v2)
                end

                return closedState(a1.hasInvite)
            end

            return closedState(a1.hasInvite)
        end

        if a2.type == "fetchFailed" then
            return Dash.join(
                a1,
                {errorType = "fetch", phase = Phase.Error}
            )
        end

        if a2.type == "setAnswer" then
            return Dash.join(
                a1,
                {answer = a2.answer}
            )
        end

        if a2.type == "next" then
            return Dash.join(
                a1,
                {
                    index = FFlagInlineSurveyBranching
                        and inlineSurveyHelpers.resolveNextIndex(a1.questions, a1.index, a1.answer)
                        or a1.index + 1,
                    answersByQuestionId = inlineSurveyHelpers.mergeCurrentAnswerIntoBatch(a1.answersByQuestionId, a1.questions[a1.index], a1.answer),
                    answer = u25,
                    errorType = Dash.None,
                }
            )
        end

        if a2.type == "submitStarted" then
            return Dash.join(
                a1,
                {
                    phase = Phase.Submitting,
                    answersByQuestionId = inlineSurveyHelpers.mergeCurrentAnswerIntoBatch(a1.answersByQuestionId, a1.questions[a1.index], a1.answer),
                    idempotencyKey = a2.idempotencyKey,
                    errorType = Dash.None,
                }
            )
        end

        if a2.type == "submitSucceeded" then
            return Dash.join(
                a1,
                {phase = Phase.Completed, errorType = Dash.None}
            )
        end

        if a2.type == "submitFailed" then
            return Dash.join(
                a1,
                {errorType = "submit", phase = Phase.Error}
            )
        end

        if a2.type == "inviteAccepted" then
            return Dash.join(
                a1,
                {phase = Phase.Started}
            )
        end

        if a2.type == "inviteDeclined" or a2.type == "dismissed" then
            return closedState(a1.hasInvite)
        end

        return a1
    end,
}