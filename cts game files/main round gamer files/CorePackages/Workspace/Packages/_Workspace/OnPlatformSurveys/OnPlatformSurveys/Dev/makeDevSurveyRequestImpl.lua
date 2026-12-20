-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Dev.makeDevSurveyRequestImpl
-- Decompile time: 6.49 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Promise = require(Parent.Promise)
local InlineQuestionType = require(OnPlatformSurveys.Enums.InlineQuestionType)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local u17 = {}
u17[1] = {
    questionId = "q1",
    title = "How would you rate your experience today?",
    required = true,
    type = InlineQuestionType.MultipleChoiceSingle,
    choices = {{id = "great", label = "Great"}, {id = "ok", label = "Okay"}, {id = "bad", label = "Not great"}},
}
local u24 = {}
local v1 = {
    questionId = "rating",
    title = "How would you rate your experience today?",
    required = true,
    type = InlineQuestionType.MultipleChoiceSingle,
    choices = {
        {id = "great", label = "Great", next = "details"},
        {id = "ok", label = "Okay", next = "details"},
        {id = "bad", label = "Not great", next = "issues"},
    },
}
local v2 = {
    questionId = "issues",
    title = "What went wrong?",
    required = true,
    type = InlineQuestionType.MultipleChoiceMulti,
    choices = {
        {id = "performance", label = "Performance"},
        {id = "bugs", label = "Bugs"},
        {id = "confusing", label = "Confusing to use"},
    },
}
local v3 = {
    questionId = "details",
    title = "Anything else you'd like to share?",
    type = InlineQuestionType.Text,
}
u24[1] = v1
u24[2] = v2
u24[3] = v3

local function isResponseUrl(a1) -- Line: 77; types: a1: string
    return string.sub(a1, -16) == "/survey/response"
end

local function makeRequestImplFor(a1, a2) -- Line: 82; upvalues: Promise (val); types: a1: string, a2: table
    return function(a1_2, a2_2, a3)
        -- Line: 83
        -- upvalues: Promise (upval), a1 (val), a2 (val)
        -- types: a1_2: string, a2_2: string
        return Promise.new(function(a1_3) -- Line: 84; upvalues: a1_2 (val), a1 (upval), a2 (upval)
            task.delay(
                0.4,
                function() -- Line: 85; upvalues: a1_2 (upval), a1_3 (val), a1 (upval), a2 (upval)
                    if string.sub(a1_2, -16) == "/survey/response" then
                        a1_3({responseCode = 200, responseBody = {responseId = "dev-response"}})
                        return
                    end

                    a1_3({
                        responseCode = 200,
                        responseBody = {shouldPromptSurvey = true, surveyId = a1, questions = a2},
                    })
                end
            )
        end)
    end
end

return {
    SURVEY_ID = "dev-survey",
    BRANCHING_SURVEY_ID = "dev-branching-survey",
    RESPONSE_DELAY_SECONDS = 0.4,
    makeRequestImpl = function() -- Line: 108; upvalues: u17 (val), Promise (val)
        local u0 = u17
        local u1 = "dev-survey"

        return function(a1, a2, a3)
            -- Line: 83
            -- upvalues: Promise (upval), u1 (val), u0 (val)
            -- types: a1: string, a2: string
            return Promise.new(function(a1_2) -- Line: 84; upvalues: a1 (val), u1 (upval), u0 (upval)
                task.delay(
                    0.4,
                    function() -- Line: 85; upvalues: a1 (upval), a1_2 (val), u1 (upval), u0 (upval)
                        if string.sub(a1, -16) == "/survey/response" then
                            a1_2({responseCode = 200, responseBody = {responseId = "dev-response"}})
                            return
                        end

                        a1_2({
                            responseCode = 200,
                            responseBody = {shouldPromptSurvey = true, surveyId = u1, questions = u0},
                        })
                    end
                )
            end)
        end
    end,
    makeBranchingRequestImpl = function() -- Line: 112; upvalues: u24 (val), Promise (val)
        local u0 = u24
        local u1 = "dev-branching-survey"

        return function(a1, a2, a3)
            -- Line: 83
            -- upvalues: Promise (upval), u1 (val), u0 (val)
            -- types: a1: string, a2: string
            return Promise.new(function(a1_2) -- Line: 84; upvalues: a1 (val), u1 (upval), u0 (upval)
                task.delay(
                    0.4,
                    function() -- Line: 85; upvalues: a1 (upval), a1_2 (val), u1 (upval), u0 (upval)
                        if string.sub(a1, -16) == "/survey/response" then
                            a1_2({responseCode = 200, responseBody = {responseId = "dev-response"}})
                            return
                        end

                        a1_2({
                            responseCode = 200,
                            responseBody = {shouldPromptSurvey = true, surveyId = u1, questions = u0},
                        })
                    end
                )
            end)
        end
    end,
    QUESTIONS = u17,
    BRANCHING_QUESTIONS = u24,
}