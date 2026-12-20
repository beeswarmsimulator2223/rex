-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Hooks.useInlineSurveyFlow
-- Decompile time: 15.64 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local FFlagInlineSurveyEnhancements = SharedFlags.FFlagInlineSurveyEnhancements
local FFlagInlineSurveyBranching = SharedFlags.FFlagInlineSurveyBranching
local FFlagInlineSurveyPartialResponse = SharedFlags.FFlagInlineSurveyPartialResponse
local inlineSurveyHelpers = require(OnPlatformSurveys.Utils.inlineSurveyHelpers)
local inlineSurveyApi = require(OnPlatformSurveys.Api.inlineSurveyApi)
local Phase = require(OnPlatformSurveys.Enums.Phase)
local inlineSurveyReducer = require(OnPlatformSurveys.Hooks.inlineSurveyReducer)

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local function releaseKeyboardFocus() -- Line: 46; upvalues: UserInputService (val)
    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if FocusedTextBox ~= nil then
        FocusedTextBox:ReleaseFocus()
    end
end

return function(a1)
    -- Line: 53
    -- upvalues: React (val), inlineSurveyReducer (val), inlineSurveyApi (val), inlineSurveyHelpers (val)
    -- upvalues: FFlagInlineSurveyBranching (val), HttpService (val), FFlagInlineSurveyEnhancements (val)
    -- upvalues: UserInputService (val), Phase (val), FFlagInlineSurveyPartialResponse (val)
    -- types: a1: table
    local networkImpl = a1.networkImpl
    local eventType = a1.eventType
    local u15, u16 = React.useReducer(inlineSurveyReducer.reducer, a1.hasInvite == true, inlineSurveyReducer.getInitialState)
    local u20 = React.useRef(0)
    local u24 = React.useRef(false)
    local u28 = React.useRef(u15)
    u28.current = u15
    local u33 = React.useRef(a1.onClose)
    u33.current = a1.onClose
    local u38 = React.useRef(a1.onComplete)
    u38.current = a1.onComplete
    local u43 = React.useRef(a1.onEligible)
    u43.current = a1.onEligible
    local u48 = React.useRef(false)
    local v1 = {networkImpl, eventType}
    local u57 = React.useCallback(
        function()
            -- Line: 75
            -- upvalues: u20 (val), u24 (val), u48 (val), u16 (val), inlineSurveyApi (upval), networkImpl (val)
            -- upvalues: eventType (val)
            local u2 = u20.current + 1
            u20.current = u2
            u24.current = false
            u48.current = false

            u16({type = "fetchRequested"})

            ;((inlineSurveyApi.fetchInlineSurvey(networkImpl, eventType)):andThen(function(a1)
                -- Line: 82
                -- upvalues: u20 (upval), u2 (val), u16 (upval)
                if u20.current ~= u2 then
                    return
                end

                u16({type = "questionsReceived", response = a1})
            end)):catch(function(a1) -- Line: 88; upvalues: u20 (upval), u2 (val), u16 (upval)
                if u20.current ~= u2 then
                    return
                end

                warn("Inline survey fetch failed:", a1)
                u16({type = "fetchFailed"})
            end)
        end,
        v1
    )
    local v2 = {networkImpl}
    local u63 = React.useCallback(
        function()
            -- Line: 97
            -- upvalues: u28 (val), u24 (val), inlineSurveyHelpers (upval), FFlagInlineSurveyBranching (upval)
            -- upvalues: HttpService (upval), u16 (val), u20 (val), inlineSurveyApi (upval), networkImpl (val)
            local current = u28.current

            if u24.current then
                return
            end

            local v1 = current.questions[current.index]
            local surveyId = current.surveyId

            if v1 ~= nil and surveyId ~= nil then
                local v2 = inlineSurveyHelpers.mergeCurrentAnswerIntoBatch(current.answersByQuestionId, v1, current.answer)
                local questions = if not FFlagInlineSurveyBranching then
                    current.questions
                else
                    inlineSurveyHelpers.getVisitedQuestions(current.questions, v2)

                if not inlineSurveyHelpers.canSubmitAll(questions, v2) then
                    return
                end

                local idempotencyKey = current.idempotencyKey or HttpService:GenerateGUID(false)
                local v3 = inlineSurveyHelpers.buildSubmitPayload(surveyId, questions, v2, idempotencyKey)

                if #v3.answers == 0 then
                    u16({type = "submitSucceeded"})
                    return
                end

                local u54 = u20.current + 1
                u20.current = u54
                u24.current = true

                u16({type = "submitStarted", idempotencyKey = idempotencyKey})

                ;((inlineSurveyApi.submitSurveyResponse(networkImpl, v3)):andThen(function(a1)
                    -- Line: 131
                    -- upvalues: u20 (upval), u54 (val), u24 (upval), u16 (upval)
                    if u20.current ~= u54 then
                        return
                    end

                    u24.current = false
                    u16({type = "submitSucceeded"})
                end)):catch(function(a1) -- Line: 138; upvalues: u20 (upval), u54 (val), u24 (upval), u16 (upval)
                    if u20.current ~= u54 then
                        return
                    end

                    u24.current = false
                    warn("Inline survey submit failed:", a1)
                    u16({type = "submitFailed"})
                end)
            end
        end,
        v2
    )
    local v3 = {u63}
    v1 = React.useCallback(
        function()
            -- Line: 149
            -- upvalues: u28 (val), u24 (val), FFlagInlineSurveyEnhancements (upval), u63 (val)
            -- upvalues: inlineSurveyHelpers (upval), UserInputService (upval), u16 (val)
            local current = u28.current

            if current.questions[current.index] ~= nil and not u24.current then
                if not FFlagInlineSurveyEnhancements then
                    u63()
                    return
                end

                if not inlineSurveyHelpers.canAdvance(current.questions, current.index, current.answersByQuestionId, current.answer) then
                    return
                end

                local FocusedTextBox = UserInputService:GetFocusedTextBox()

                if FocusedTextBox ~= nil then
                    FocusedTextBox:ReleaseFocus()
                end

                if inlineSurveyHelpers.isLastQuestion(current.questions, current.index, current.answer) then
                    u63()
                    return
                end

                u16({type = "next"})
            end
        end,
        v3
    )
    local v4 = {u63, u57}
    v2 = React.useCallback(
        function() -- Line: 174; upvalues: u28 (val), u63 (val), u57 (val)
            if u28.current.errorType == "submit" then
                u63()
                return
            end

            u57()
        end,
        v4
    )
    v3 = React.useCallback(
        function(a1) -- Line: 182; upvalues: u16 (val)
            u16({type = "setAnswer", answer = a1})
        end,
        {}
    )
    local v5 = {networkImpl}
    local u87 = React.useCallback(
        function()
            -- Line: 187
            -- upvalues: u24 (val), u28 (val), Phase (upval), HttpService (upval), inlineSurveyHelpers (upval)
            -- upvalues: inlineSurveyApi (upval), networkImpl (val)
            if u24.current then
                return
            end

            local current = u28.current
            local surveyId = current.surveyId

            if surveyId ~= nil and current.phase ~= Phase.Completed then
                local idempotencyKey = current.idempotencyKey or HttpService:GenerateGUID(false)
                local v1 = inlineSurveyHelpers.buildSubmitPayload(
                    surveyId,
                    current.questions,
                    current.answersByQuestionId,
                    idempotencyKey,
                    {finished = false}
                )

                if #v1.answers == 0 then
                    return
                end

                ;(inlineSurveyApi.submitSurveyResponse(networkImpl, v1)):catch(function(a1) -- Line: 207
                    warn("Inline survey partial submit failed:", a1)
                end)
            end
        end,
        v5
    )
    local v6 = if not FFlagInlineSurveyPartialResponse then {} else {u87}
    local v7 = React.useCallback(
        function()
            -- Line: 212
            -- upvalues: FFlagInlineSurveyEnhancements (upval), UserInputService (upval)
            -- upvalues: FFlagInlineSurveyPartialResponse (upval), u87 (val), u20 (val), u24 (val), u16 (val)
            if FFlagInlineSurveyEnhancements then
                local FocusedTextBox = UserInputService:GetFocusedTextBox()

                if FocusedTextBox ~= nil then
                    FocusedTextBox:ReleaseFocus()
                end
            end

            if FFlagInlineSurveyPartialResponse then
                u87()
            end

            u20.current = u20.current + 1
            u24.current = false

            u16({type = "dismissed"})
        end,
        v6
    )
    v5 = React.useCallback(
        function() -- Line: 224; upvalues: u16 (val)
            u16({type = "inviteAccepted"})
        end,
        {}
    )
    v6 = React.useCallback(
        function() -- Line: 228; upvalues: u20 (val), u24 (val), u16 (val)
            u20.current = u20.current + 1
            u24.current = false

            u16({type = "inviteDeclined"})
        end,
        {}
    )
    local v8 = {u57}

    React.useEffect(
        function() -- Line: 235; upvalues: u57 (val), u20 (val)
            u57()
            return function() -- Line: 237; upvalues: u20 (upval)
                local v1 = u20
                v1.current = v1.current + 1
            end
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    v8 = {u15.phase}

    useEffect_2(
        function() -- Line: 242; upvalues: u15 (val), Phase (upval), u38 (val), u33 (val), u48 (val), u43 (val)
            if u15.phase == Phase.Completed and u38.current then
                u38.current()
                return
            end

            if u15.phase == Phase.Closed and u33.current then
                u33.current()
                return
            end

            if u15.phase == Phase.Started then
                if not u48.current and u43.current then
                    u48.current = true
                    u43.current()
                end
            elseif u15.phase == Phase.Invite and not u48.current and u43.current then
                u48.current = true
                u43.current()
            end
        end,
        v8
    )

    return {
        state = u15,
        setAnswer = v3,
        submit = v1,
        retry = v2,
        dismiss = v7,
        acceptInvite = v5,
        declineInvite = v6,
    }
end