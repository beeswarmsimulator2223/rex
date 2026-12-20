-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.askUserController
-- Decompile time: 30.72 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Signals = require(Parent.Signals)

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)
require(script.Parent.localToolOverlay)

local toolControllerUtils = require(script.Parent.toolControllerUtils)
local StudioAskUserTool = CreatorAgentChat.StudioAskUserTool
local debug = CreatorAgentChat.debug
local awaitRequestState = toolControllerUtils.awaitRequestState
local getToolCallOrder = toolControllerUtils.getToolCallOrder

local function getSelectedOptionId(a1) -- Line: 60; types: a1: table?
    if a1 == nil then
        return nil
    end

    if a1.options == nil then
        if a1.option ~= nil then
            return a1.option.id
        end

        return nil
    end

    local v1 = {}

    for i, j in a1.options do
        table.insert(v1, j.id)
    end

    return v1
end

local function makeAnswerStackPrompt(a1, a2)
    -- Line: 77
    -- upvalues: getSelectedOptionId (val)
    -- types: a1: table, a2: table?
    return {
        question = a1.questions[a1.currentIndex],
        selectedOptionId = getSelectedOptionId(a2),
        customResponseText = if a2 == nil then nil else a2.customResponseText,
        toolCallId = a1.toolCallId,
        callOrder = a1.callOrder,
        isLastQuestion = #a1.questions <= a1.currentIndex,
    }
end

local function buildOptimisticAskUserTool(a1, a2)
    -- Line: 88
    -- upvalues: getSelectedOptionId (val)
    -- types: a1: table, a2: boolean?
    local v1
    local v2 = {}

    for i, j in a1.selections do
        v1 = {
            selectedOptionId = getSelectedOptionId(j),
            customResponseText = j.customResponseText,
        }
        v2[i] = v1
    end

    return {
        toolCallId = a1.toolCallId,
        callOrder = a1.callOrder,
        currentIndex = a1.currentIndex,
        isSubmitting = if a2 == nil then a1.submitted else a2,
        selections = v2,
        drafts = a1.drafts,
    }
end

local function toggleOptionInSelection(a1, a2) -- Line: 106; types: a1: table?
    local options = if a1 == nil then {} else if a1.options == nil then {} else a1.options
    local v1 = {}
    local v2 = false

    for i, j in options do
        if j.id ~= a2.id then
            table.insert(v1, j)
        else
            v2 = true
        end
    end

    if not v2 then
        table.insert(v1, a2)
    end

    return {options = v1}
end

local function createAnswerStackSync(a1, a2, a3)
    -- Line: 129
    -- upvalues: StudioAskUserTool (val), debug (val), getToolCallOrder (val), Signals (val)
    -- types: a1: function, a2: function, a3: function
    local u3 = nil
    local u4 = nil
    local u5 = false

    return function(a1_2)
        -- Line: 138
        -- upvalues: StudioAskUserTool (upval), a3 (val), u5 (ref), debug (upval), u3 (ref), u4 (ref), a1 (val)
        -- upvalues: a2 (val), getToolCallOrder (upval), Signals (upval)
        local v1, v2, v3, v4
        v1, v2, _, v3, v4 = StudioAskUserTool.findQuestionsInTurnState(a1_2, a3())

        if v1 ~= nil and v2 ~= nil then
            local v5, v6, v7, v8
            u5 = true

            if a1_2.sessionId ~= u3 then
                u3 = a1_2.sessionId
                u4 = v2
                v7 = {
                    currentIndex = 1,
                    submitted = false,
                    sessionId = a1_2.sessionId,
                    toolCallId = v2,
                    callOrder = getToolCallOrder(a1_2, v2),
                    turnId = v3,
                    referenceId = v4,
                    questions = v1,
                    selections = {},
                }
                v8 = {}

                for i, j in v7.questions do
                    v5, v6 = Signals.createSignal(nil)
                    v8[j.id] = {getText = v5, setText = v6}
                end

                v7.drafts = v8
                a2(v7)

                a1({
                    question = v7.questions[v7.currentIndex],
                    selectedOptionId = nil,
                    toolCallId = v7.toolCallId,
                    callOrder = v7.callOrder,
                    isLastQuestion = #v7.questions <= v7.currentIndex,
                })

                debug.log(
                    "info",
                    "ask_user answer stack displayed",
                    {
                        toolCallId = v2,
                        turnId = v3,
                        referenceId = v4,
                        questions = debug.formatStudioAskUserQuestions(v1),
                        turn = debug.formatTurnState(a1_2),
                    }
                )
            elseif v2 ~= u4 then
                u3 = a1_2.sessionId
                u4 = v2
                v7 = {
                    currentIndex = 1,
                    submitted = false,
                    sessionId = a1_2.sessionId,
                    toolCallId = v2,
                    callOrder = getToolCallOrder(a1_2, v2),
                    turnId = v3,
                    referenceId = v4,
                    questions = v1,
                    selections = {},
                }
                v8 = {}

                for k, n in v7.questions do
                    v5, v6 = Signals.createSignal(nil)
                    v8[n.id] = {getText = v5, setText = v6}
                end

                v7.drafts = v8
                a2(v7)

                a1({
                    question = v7.questions[v7.currentIndex],
                    selectedOptionId = nil,
                    toolCallId = v7.toolCallId,
                    callOrder = v7.callOrder,
                    isLastQuestion = #v7.questions <= v7.currentIndex,
                })

                debug.log(
                    "info",
                    "ask_user answer stack displayed",
                    {
                        toolCallId = v2,
                        turnId = v3,
                        referenceId = v4,
                        questions = debug.formatStudioAskUserQuestions(v1),
                        turn = debug.formatTurnState(a1_2),
                    }
                )
            end

            return true
        end

        if u5 then
            debug.log(
                "info",
                "ask_user answer stack cleared",
                {turn = debug.formatTurnState(a1_2)}
            )

            u5 = false
            u3 = nil
            u4 = nil

            a1(nil)
            a2(nil)
        end

        return false
    end
end

return function(a1, a2, a3, a4)
    -- Line: 190
    -- upvalues: buildOptimisticAskUserTool (val), StudioAskUserTool (val), debug (val), getToolCallOrder (val)
    -- upvalues: Signals (val), awaitRequestState (val), chatConstants (val), toggleOptionInSelection (val)
    -- types: a2: table
    local u4 = nil
    local u5 = nil
    local u6 = nil
    local u7 = nil

    local function setAnswerFlow(a1) -- Line: 201; upvalues: u4 (ref); types: a1: table?
        if a1 == nil and u4 ~= nil then
            local drafts = u4.drafts

            if drafts ~= nil then
                for i, j in drafts do
                    j.setText(nil)
                end
            end
        end

        u4 = a1
    end

    local function setCurrentAnswerStackPrompt(a1)
        -- Line: 213
        -- upvalues: u4 (ref), a3 (val), buildOptimisticAskUserTool (upval), u5 (ref), u6 (ref), u7 (ref)
        local v1 = u4

        if a1 == nil then
            if v1 ~= nil then
                a3.removeAskUserTool(v1.toolCallId)
                a3.removeAnswerAction(v1.toolCallId)
            end

            return
        end

        if v1 ~= nil then
            a3.setAskUserTool((buildOptimisticAskUserTool(v1)))
            a3.setAnswerAction(v1.toolCallId, u5, u6, u7)
        end
    end

    local function getSubmittedToolCallIds() -- Line: 228; upvalues: a2 (val)
        return a2
    end

    local function resetFailedSubmission(a1)
        -- Line: 232
        -- upvalues: a3 (val), buildOptimisticAskUserTool (upval)
        -- types: a1: table
        a1.submitted = false
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))
        a3.clearSubmitted(a1.toolCallId)
    end

    local function recoverFailedSubmission(a1, a2)
        -- Line: 238
        -- upvalues: a3 (val), buildOptimisticAskUserTool (upval), a4 (val)
        -- types: a1: table, a2: number?
        a1.submitted = false
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))
        a3.clearSubmitted(a1.toolCallId)

        if a4 == nil then
            return
        end

        local v1 = a1.selections[a1.currentIndex]
        local customResponseText = if v1 == nil then nil else v1.customResponseText
        a1.selections[a1.currentIndex] = nil

        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))
        a4(customResponseText, a2)
    end

    local u13 = nil
    local u14 = nil
    local u15 = false

    local function u16(a1)
        -- Line: 138
        -- upvalues: StudioAskUserTool (upval), getSubmittedToolCallIds (val), u15 (ref), debug (upval), u13 (ref)
        -- upvalues: u14 (ref), setCurrentAnswerStackPrompt (val), setAnswerFlow (val), getToolCallOrder (upval)
        -- upvalues: Signals (upval)
        local v1, v2, v3, v4
        v1, v2, _, v3, v4 = StudioAskUserTool.findQuestionsInTurnState(a1, getSubmittedToolCallIds())

        if v1 ~= nil and v2 ~= nil then
            local v5, v6, v7, v8
            u15 = true

            if a1.sessionId ~= u13 then
                u13 = a1.sessionId
                u14 = v2
                v7 = {
                    currentIndex = 1,
                    submitted = false,
                    sessionId = a1.sessionId,
                    toolCallId = v2,
                    callOrder = getToolCallOrder(a1, v2),
                    turnId = v3,
                    referenceId = v4,
                    questions = v1,
                    selections = {},
                }
                v8 = {}

                for i, j in v7.questions do
                    v5, v6 = Signals.createSignal(nil)
                    v8[j.id] = {getText = v5, setText = v6}
                end

                v7.drafts = v8
                setAnswerFlow(v7)

                setCurrentAnswerStackPrompt({
                    question = v7.questions[v7.currentIndex],
                    selectedOptionId = nil,
                    toolCallId = v7.toolCallId,
                    callOrder = v7.callOrder,
                    isLastQuestion = #v7.questions <= v7.currentIndex,
                })

                debug.log(
                    "info",
                    "ask_user answer stack displayed",
                    {
                        toolCallId = v2,
                        turnId = v3,
                        referenceId = v4,
                        questions = debug.formatStudioAskUserQuestions(v1),
                        turn = debug.formatTurnState(a1),
                    }
                )
            elseif v2 ~= u14 then
                u13 = a1.sessionId
                u14 = v2
                v7 = {
                    currentIndex = 1,
                    submitted = false,
                    sessionId = a1.sessionId,
                    toolCallId = v2,
                    callOrder = getToolCallOrder(a1, v2),
                    turnId = v3,
                    referenceId = v4,
                    questions = v1,
                    selections = {},
                }
                v8 = {}

                for k, n in v7.questions do
                    v5, v6 = Signals.createSignal(nil)
                    v8[n.id] = {getText = v5, setText = v6}
                end

                v7.drafts = v8
                setAnswerFlow(v7)

                setCurrentAnswerStackPrompt({
                    question = v7.questions[v7.currentIndex],
                    selectedOptionId = nil,
                    toolCallId = v7.toolCallId,
                    callOrder = v7.callOrder,
                    isLastQuestion = #v7.questions <= v7.currentIndex,
                })

                debug.log(
                    "info",
                    "ask_user answer stack displayed",
                    {
                        toolCallId = v2,
                        turnId = v3,
                        referenceId = v4,
                        questions = debug.formatStudioAskUserQuestions(v1),
                        turn = debug.formatTurnState(a1),
                    }
                )
            end

            return true
        end

        if u15 then
            debug.log(
                "info",
                "ask_user answer stack cleared",
                {turn = debug.formatTurnState(a1)}
            )

            u15 = false
            u13 = nil
            u14 = nil

            setCurrentAnswerStackPrompt(nil)
            setAnswerFlow(nil)
        end

        return false
    end

    local u17 = false

    local function submitAskUserResponses(a1_2)
        -- Line: 255
        -- upvalues: StudioAskUserTool (upval), debug (upval), a1 (val), recoverFailedSubmission (val)
        -- upvalues: awaitRequestState (upval), chatConstants (upval), a2 (val), a3 (val)
        -- upvalues: buildOptimisticAskUserTool (upval), u4 (ref)
        -- types: a1_2: table
        local v1
        local v2 = {}

        for i, j in a1_2.questions do
            v1 = a1_2.selections[i]

            if v1 == nil then
                return
            end

            table.insert(
                v2,
                {
                    question = j,
                    option = v1.option,
                    options = v1.options,
                    customResponseText = v1.customResponseText,
                }
            )
        end

        local v3 = StudioAskUserTool.formatToolResultContent(v2)
        debug.log(
            "info",
            "ask_user tool_result submitting",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                questionCount = #a1_2.questions,
            }
        )

        local v4 = os.clock()
        local v5 = a1.submitActiveToolResult(v3, false, a1_2.turnId, a1_2.referenceId)

        if v5 == nil then
            debug.log(
                "warn",
                "ask_user tool_result submit aborted (no active session)",
                {toolCallId = a1_2.toolCallId}
            )

            recoverFailedSubmission(a1_2, nil)

            return
        end

        local v6 = awaitRequestState(v5.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        local v7 = math.floor(((os.clock()) - v4) * 1000 + 0.5)

        if v6.status ~= "succeeded" then
            recoverFailedSubmission(a1_2, v6.errorCode)

            debug.log(
                "warn",
                "ask_user tool_result submit failed",
                {
                    sessionId = a1_2.sessionId,
                    toolCallId = a1_2.toolCallId,
                    turnId = a1_2.turnId,
                    referenceId = a1_2.referenceId,
                    durationMs = v7,
                    state = debug.formatRequestState(v6),
                }
            )

            return
        end

        debug.log(
            "info",
            "ask_user tool_result submitted",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                questionCount = #a1_2.questions,
                durationMs = v7,
            }
        )

        a2[a1_2.toolCallId] = true
        a3.markSubmitted(a1_2.toolCallId)
        a3.removeAnswerAction(a1_2.toolCallId)
        a3.setAskUserTool((buildOptimisticAskUserTool(a1_2, false)))

        if u4 ~= nil then
            local drafts = u4.drafts

            if drafts ~= nil then
                for k, n in drafts do
                    n.setText(nil)
                end
            end
        end

        u4 = nil
    end

    local function submitAskUserCancellation(a1_2)
        -- Line: 319
        -- upvalues: StudioAskUserTool (upval), a2 (val), a3 (val), u4 (ref), a1 (val), debug (upval)
        -- upvalues: awaitRequestState (upval), chatConstants (upval)
        -- types: a1_2: table
        local v1 = StudioAskUserTool.formatCancellationContent()
        a2[a1_2.toolCallId] = true

        a3.markSubmitted(a1_2.toolCallId)
        a3.removeAnswerAction(a1_2.toolCallId)

        local v2 = u4

        if v2 ~= nil then
            a3.removeAskUserTool(v2.toolCallId)
            a3.removeAnswerAction(v2.toolCallId)
        end

        if u4 ~= nil then
            local drafts = u4.drafts

            if drafts ~= nil then
                for i, j in drafts do
                    j.setText(nil)
                end
            end
        end

        u4 = nil
        v2 = a1.submitActiveToolResult(v1, false, a1_2.turnId, a1_2.referenceId)

        if v2 == nil then
            debug.log(
                "warn",
                "ask_user cancel aborted (no active session)",
                {toolCallId = a1_2.toolCallId}
            )
            return
        end

        awaitRequestState(v2.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)
    end

    local function advanceToNextQuestion(a1)
        -- Line: 338
        -- upvalues: a3 (val), buildOptimisticAskUserTool (upval)
        -- types: a1: table
        local currentIndex = a1.currentIndex

        if #a1.questions <= currentIndex then
            return false
        end

        a1.currentIndex = a1.currentIndex + 1
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))

        return true
    end

    function u7() -- Line: 349; upvalues: u4 (ref), a3 (val), buildOptimisticAskUserTool (upval), debug (upval)
        local v1 = u4

        if v1 ~= nil and not v1.submitted and not (v1.currentIndex <= 1) then
            v1.currentIndex = v1.currentIndex - 1
            a3.setAskUserTool((buildOptimisticAskUserTool(v1)))

            debug.log(
                "info",
                "ask_user went back to previous question",
                {toolCallId = v1.toolCallId, questionIndex = v1.currentIndex}
            )
        end
    end

    local function commitCurrentSelectionAndAdvance(a1)
        -- Line: 364
        -- upvalues: a3 (val), buildOptimisticAskUserTool (upval), submitAskUserResponses (val)
        -- types: a1: table
        local v1
        local currentIndex = a1.currentIndex

        if not (#a1.questions <= currentIndex) then
            a1.currentIndex = a1.currentIndex + 1
            a3.setAskUserTool((buildOptimisticAskUserTool(a1)))

            v1 = true
        else
            v1 = false
        end

        if v1 then
            return
        end

        a1.submitted = true
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))
        a3.markSubmitted(a1.toolCallId)

        task.spawn(function() -- Line: 372; upvalues: submitAskUserResponses (upval), a1 (val)
            submitAskUserResponses(a1)
        end)
    end

    function u5(a1, a2, a3_2)
        -- Line: 377
        -- upvalues: u4 (ref), toggleOptionInSelection (upval), a3 (val), buildOptimisticAskUserTool (upval)
        -- upvalues: debug (upval), commitCurrentSelectionAndAdvance (val)
        -- types: a3_2: boolean?
        local v1 = u4

        if v1 ~= nil and not v1.submitted then
            local v2 = v1.questions[v1.currentIndex]

            if v2 ~= nil and v2.id == a1.id then
                if not (v2.responseType == "multi_select") then
                    debug.log(
                        "info",
                        "ask_user answer selected",
                        {
                            toolCallId = v1.toolCallId,
                            questionId = a1.id,
                            questionIndex = v1.currentIndex,
                            optionId = a2.id,
                            optionTitle = a2.title,
                        }
                    )

                    v1.selections[v1.currentIndex] = {option = a2}
                    a3.setAskUserTool((buildOptimisticAskUserTool(v1)))
                    commitCurrentSelectionAndAdvance(v1)

                    return
                end

                if a3_2 then
                    v1.selections[v1.currentIndex] = nil
                end

                v1.selections[v1.currentIndex] = (toggleOptionInSelection(v1.selections[v1.currentIndex], a2))
                a3.setAskUserTool((buildOptimisticAskUserTool(v1)))

                debug.log(
                    "info",
                    "ask_user multi-select toggled",
                    {
                        toolCallId = v1.toolCallId,
                        questionId = a1.id,
                        questionIndex = v1.currentIndex,
                        optionId = a2.id,
                        optionTitle = a2.title,
                    }
                )
            end
        end
    end

    function u6() -- Line: 427; upvalues: u4 (ref), debug (upval), commitCurrentSelectionAndAdvance (val)
        local v1 = u4

        if v1 ~= nil and not v1.submitted then
            local v2 = v1.questions[v1.currentIndex]
            local v3 = v1.selections[v1.currentIndex]
            local v4 = 0

            if v3 ~= nil then
                if v3.options ~= nil then
                    v4 = #v3.options
                elseif v3.option ~= nil then
                    v4 = 1
                end
            end

            if v2 ~= nil and v4 ~= 0 then
                debug.log(
                    "info",
                    "ask_user selection confirmed",
                    {
                        toolCallId = v1.toolCallId,
                        questionId = v2.id,
                        questionIndex = v1.currentIndex,
                        selectedCount = v4,
                    }
                )

                commitCurrentSelectionAndAdvance(v1)
            end
        end
    end

    local function submitCustomAnswer(a1, a2, a3_2)
        -- Line: 458
        -- upvalues: debug (upval), a3 (val), buildOptimisticAskUserTool (upval), submitAskUserResponses (val)
        -- types: a1: table, a3_2: string
        local v1
        local v2 = string.match(a3_2, "^%s*(.-)%s*$") or ""

        if v2 == "" then
            return false
        end

        debug.log(
            "info",
            "ask_user custom answer submitted",
            {
                toolCallId = a1.toolCallId,
                questionId = a2.id,
                questionIndex = a1.currentIndex,
            }
        )

        a1.selections[a1.currentIndex] = {customResponseText = v2}
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))

        local currentIndex_2 = a1.currentIndex

        if not (#a1.questions <= currentIndex_2) then
            a1.currentIndex = a1.currentIndex + 1
            a3.setAskUserTool((buildOptimisticAskUserTool(a1)))

            v1 = true
        else
            v1 = false
        end

        if v1 then
            return true
        end

        a1.submitted = true
        a3.setAskUserTool((buildOptimisticAskUserTool(a1)))
        a3.markSubmitted(a1.toolCallId)

        task.spawn(function() -- Line: 483; upvalues: submitAskUserResponses (upval), a1 (val)
            submitAskUserResponses(a1)
        end)

        return true
    end

    return {
        syncAnswerStack = function(a1) -- Line: 513; upvalues: u16 (val), u17 (ref)
            if not u16(a1) then
                return false
            end

            u17 = true

            return true
        end,
        getSubmittedToolCallIds = getSubmittedToolCallIds,
        hasDisplayedAnswerStack = function() -- Line: 536; upvalues: u17 (ref)
            return u17
        end,
        stopPendingAnswer = function() -- Line: 521; upvalues: u4 (ref), submitAskUserCancellation (val)
            local u0 = u4

            if u0 ~= nil and not u0.submitted then
                u0.submitted = true
                task.spawn(function() -- Line: 527; upvalues: submitAskUserCancellation (upval), u0 (val)
                    submitAskUserCancellation(u0)
                end)

                return true
            end

            return false
        end,
        trySubmitComposerText = function(a1) -- Line: 489; upvalues: u4 (ref), submitCustomAnswer (val); types: a1: string
            local v1 = u4

            if v1 ~= nil and not v1.submitted then
                local v2 = v1.questions[v1.currentIndex]

                if v2 == nil then
                    return false
                end

                return (submitCustomAnswer(v1, v2, a1))
            end

            return false
        end,
        trySubmitAnswerText = function(a1, a2, a3)
            -- Line: 501
            -- upvalues: u4 (ref), submitCustomAnswer (val)
            -- types: a1: string, a2: string, a3: string
            local v1 = u4

            if v1 ~= nil and not v1.submitted and v1.toolCallId == a1 then
                local v2 = v1.questions[v1.currentIndex]

                if v2 ~= nil and v2.id == a2 then
                    return (submitCustomAnswer(v1, v2, a3))
                end

                return false
            end

            return false
        end,
    }
end