-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.proposePlanController
-- Decompile time: 12.71 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)
require(script.Parent.localToolOverlay)

local toolControllerUtils = require(script.Parent.toolControllerUtils)
local StudioProposePlanTool = CreatorAgentChat.StudioProposePlanTool
local debug = CreatorAgentChat.debug
local awaitRequestState = toolControllerUtils.awaitRequestState
local getToolCallOrder = toolControllerUtils.getToolCallOrder

local function buildOptimisticPlanTool(a1) -- Line: 42; types: a1: table
    return {
        toolCallId = a1.toolCallId,
        callOrder = a1.proposal.callOrder or 0,
        isAccepted = a1.proposal.isAccepted,
        feedbackText = a1.proposal.feedbackText,
    }
end

local function createPlanProposalSync(a1, a2, a3)
    -- Line: 51
    -- upvalues: StudioProposePlanTool (val), debug (val), getToolCallOrder (val)
    -- types: a1: function, a2: function, a3: function
    local u3 = nil
    local u4 = nil
    local u5 = false

    return function(a1_2)
        -- Line: 60
        -- upvalues: StudioProposePlanTool (upval), a3 (val), u5 (ref), debug (upval), u3 (ref), u4 (ref), a1 (val)
        -- upvalues: a2 (val), getToolCallOrder (upval)
        local v1, v2, v3, v4, v5 = StudioProposePlanTool.findPlanInTurnState(a1_2, a3())

        if v1 ~= nil and v2 ~= nil then
            u5 = true

            if v2 ~= u3 or v3 ~= u4 then
                u3 = v2
                u4 = v3
                local v6 = {
                    submitted = false,
                    sessionId = a1_2.sessionId,
                    toolCallId = v2,
                    turnId = v4,
                    referenceId = v5,
                    proposal = {
                        isAccepted = false,
                        title = v1.title,
                        textContent = v1.textContent,
                        summary = v1.summary,
                        toolCallId = v2,
                        callOrder = getToolCallOrder(a1_2, v2),
                    },
                }

                a2(v6)
                a1(v6.proposal)

                debug.log(
                    "info",
                    "present_plan proposal displayed",
                    {
                        toolCallId = v2,
                        turnId = v4,
                        referenceId = v5,
                        turn = debug.formatTurnState(a1_2),
                    }
                )
            end

            return true
        end

        if u5 then
            debug.log(
                "info",
                "present_plan proposal cleared",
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
    -- Line: 109
    -- upvalues: debug (val), awaitRequestState (val), chatConstants (val), StudioProposePlanTool (val)
    -- upvalues: getToolCallOrder (val)
    -- types: a2: table
    local u4 = nil
    local u5 = nil

    local function setPlanFlow(a1) -- Line: 118; upvalues: u4 (ref); types: a1: table?
        u4 = a1
    end

    local function recoverFailedSubmission(a1, a2, a3_2)
        -- Line: 122
        -- upvalues: a4 (val), a3 (val)
        -- types: a1: table, a2: string?, a3_2: number?
        a1.submitted = false

        if a4 == nil then
            return
        end

        a1.proposal = {
            isAccepted = false,
            title = a1.proposal.title,
            textContent = a1.proposal.textContent,
            summary = a1.proposal.summary,
            toolCallId = a1.proposal.toolCallId,
            callOrder = a1.proposal.callOrder,
        }
        a3.setPlanTool({
            toolCallId = a1.toolCallId,
            callOrder = a1.proposal.callOrder or 0,
            isAccepted = a1.proposal.isAccepted,
            feedbackText = a1.proposal.feedbackText,
        })

        a4(a2, a3_2)
    end

    local function submitPlanResult(a1_2, a2_2, a3_2, a4)
        -- Line: 141
        -- upvalues: debug (upval), a1 (val), recoverFailedSubmission (val), awaitRequestState (upval)
        -- upvalues: chatConstants (upval), a2 (val), a3 (val), u4 (ref)
        -- types: a1_2: table, a2_2: table, a3_2: string, a4: string?
        debug.log(
            "info",
            "present_plan tool_result submitting",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                resultKind = a3_2,
            }
        )

        local v1 = os.clock()
        local v2 = a1.submitActiveToolResult(a2_2, false, a1_2.turnId, a1_2.referenceId)

        if v2 == nil then
            debug.log(
                "warn",
                "present_plan tool_result submit aborted (no active session)",
                {toolCallId = a1_2.toolCallId, resultKind = a3_2}
            )

            recoverFailedSubmission(a1_2, a4, nil)

            return
        end

        local v3 = awaitRequestState(v2.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        local v4 = math.floor(((os.clock()) - v1) * 1000 + 0.5)

        if v3.status ~= "succeeded" then
            recoverFailedSubmission(a1_2, a4, v3.errorCode)

            debug.log(
                "warn",
                "present_plan tool_result submit failed",
                {
                    sessionId = a1_2.sessionId,
                    toolCallId = a1_2.toolCallId,
                    turnId = a1_2.turnId,
                    referenceId = a1_2.referenceId,
                    durationMs = v4,
                    state = debug.formatRequestState(v3),
                    resultKind = a3_2,
                }
            )

            return
        end

        debug.log(
            "info",
            "present_plan tool_result submitted",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                durationMs = v4,
                resultKind = a3_2,
            }
        )

        a2[a1_2.toolCallId] = true
        a3.markSubmitted(a1_2.toolCallId)
        a3.removePlanAction(a1_2.toolCallId)

        u4 = nil
    end

    local function submitPlanAccepted(a1)
        -- Line: 195
        -- upvalues: submitPlanResult (val), StudioProposePlanTool (upval)
        -- types: a1: table
        submitPlanResult(a1, StudioProposePlanTool.formatAcceptedContent(), "accept", nil)
    end

    local function submitPlanFeedback(a1, a2)
        -- Line: 199
        -- upvalues: submitPlanResult (val), StudioProposePlanTool (upval)
        -- types: a1: table, a2: string
        submitPlanResult(a1, StudioProposePlanTool.formatFeedbackContent(a2), "feedback", a2)
    end

    local function setCurrentPlanProposal(a1) -- Line: 203; upvalues: u4 (ref), a3 (val), u5 (ref)
        local v1

        if a1 ~= nil then
            v1 = u4

            if v1 ~= nil then
                a3.setPlanTool({
                    toolCallId = v1.toolCallId,
                    callOrder = v1.proposal.callOrder or 0,
                    isAccepted = v1.proposal.isAccepted,
                    feedbackText = v1.proposal.feedbackText,
                })

                a3.setPlanAction(v1.toolCallId, u5)
            end

            return
        end

        v1 = u4

        if v1 ~= nil then
            a3.removePlanTool(v1.toolCallId)
            a3.removePlanAction(v1.toolCallId)
        end
    end

    local function getSubmittedToolCallIds() -- Line: 220; upvalues: a2 (val)
        return a2
    end

    local u13 = nil
    local u14 = nil
    local u15 = false

    function u5()
        -- Line: 225
        -- upvalues: u4 (ref), setCurrentPlanProposal (val), submitPlanResult (val), StudioProposePlanTool (upval)
        local u0 = u4

        if u0 ~= nil and not u0.submitted then
            u0.submitted = true
            u0.proposal = {
                isAccepted = true,
                title = u0.proposal.title,
                textContent = u0.proposal.textContent,
                summary = u0.proposal.summary,
                toolCallId = u0.proposal.toolCallId,
                callOrder = u0.proposal.callOrder,
            }

            setCurrentPlanProposal(u0.proposal)

            task.spawn(function()
                -- Line: 242
                -- upvalues: u0 (val), submitPlanResult (upval), StudioProposePlanTool (upval)
                submitPlanResult(u0, StudioProposePlanTool.formatAcceptedContent(), "accept", nil)
            end)
        end
    end

    return {
        syncPlanProposal = function(a1)
            -- Line: 60
            -- upvalues: StudioProposePlanTool (upval), getSubmittedToolCallIds (val), u15 (ref), debug (upval)
            -- upvalues: u13 (ref), u14 (ref), setCurrentPlanProposal (val), setPlanFlow (val), getToolCallOrder (upval)
            local v1, v2, v3, v4, v5 = StudioProposePlanTool.findPlanInTurnState(a1, getSubmittedToolCallIds())

            if v1 ~= nil and v2 ~= nil then
                u15 = true

                if v2 ~= u13 or v3 ~= u14 then
                    u13 = v2
                    u14 = v3
                    local v6 = {
                        submitted = false,
                        sessionId = a1.sessionId,
                        toolCallId = v2,
                        turnId = v4,
                        referenceId = v5,
                        proposal = {
                            isAccepted = false,
                            title = v1.title,
                            textContent = v1.textContent,
                            summary = v1.summary,
                            toolCallId = v2,
                            callOrder = getToolCallOrder(a1, v2),
                        },
                    }

                    setPlanFlow(v6)
                    setCurrentPlanProposal(v6.proposal)

                    debug.log(
                        "info",
                        "present_plan proposal displayed",
                        {
                            toolCallId = v2,
                            turnId = v4,
                            referenceId = v5,
                            turn = debug.formatTurnState(a1),
                        }
                    )
                end

                return true
            end

            if u15 then
                debug.log(
                    "info",
                    "present_plan proposal cleared",
                    {turn = debug.formatTurnState(a1)}
                )

                u15 = false
                u13 = nil
                u14 = nil

                setCurrentPlanProposal(nil)
                setPlanFlow(nil)
            end

            return false
        end,
        stopPendingPlan = function() -- Line: 272; upvalues: u4 (ref), a3 (val)
            local v1 = u4

            if v1 ~= nil and not v1.submitted then
                v1.submitted = true
                u4 = nil

                a3.removePlanTool(v1.toolCallId)
                a3.removePlanAction(v1.toolCallId)

                return true
            end

            return false
        end,
        trySubmitComposerText = function(a1)
            -- Line: 248
            -- upvalues: u4 (ref), setCurrentPlanProposal (val), submitPlanResult (val), StudioProposePlanTool (upval)
            -- types: a1: string
            local u1 = u4

            if u1 ~= nil and not u1.submitted then
                u1.submitted = true
                u1.proposal = {
                    isAccepted = false,
                    title = u1.proposal.title,
                    textContent = u1.proposal.textContent,
                    summary = u1.proposal.summary,
                    toolCallId = u1.proposal.toolCallId,
                    callOrder = u1.proposal.callOrder,
                    feedbackText = a1,
                }

                setCurrentPlanProposal(u1.proposal)

                task.spawn(function()
                    -- Line: 266
                    -- upvalues: u1 (val), a1 (val), submitPlanResult (upval), StudioProposePlanTool (upval)
                    submitPlanResult(u1, StudioProposePlanTool.formatFeedbackContent(a1), "feedback", a1)
                end)

                return true
            end

            return false
        end,
    }
end