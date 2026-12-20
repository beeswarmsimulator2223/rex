-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createMonetizationToolController
-- Decompile time: 49.19 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)
local FFlagBuildExperienceMonetizationFailureCauses = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)
require(script.Parent.localToolOverlay)

local toolControllerUtils = require(script.Parent.toolControllerUtils)
local monetizationFailureCauses = require(BuildExperience.utils.monetizationFailureCauses)
local debug = CreatorAgentChat.debug
local u49 = {
    outcome = "unverified",
    errorMessage = "The request timed out and its outcome is unknown. List again before retrying.",
}

local function describeRejection(a1) -- Line: 86
    if typeof(a1) == "table" and typeof(a1.errorMessage) == "string" then
        return a1.errorMessage
    end

    return (tostring(a1))
end

local function awaitPromise(a1, a2) -- Line: 95; upvalues: chatConstants (val), u49 (val); types: a2: number?
    local v1, v2 = a1:timeout(a2 or chatConstants.CAS_RPC_TIMEOUT_SECONDS, u49):await()

    if v1 then
        if v2 ~= nil then
            return v2, nil, nil
        end

        return nil, "The request returned no result.", nil
    end

    if v2 == nil then
        return nil, "The request returned no result.", nil
    end

    local errorMessage_2 = if typeof(v2) ~= "table" then
        tostring(v2)
    else
        if typeof(v2.errorMessage) ~= "string" then tostring(v2) else v2.errorMessage

    return nil, errorMessage_2, v2
end

local function detailCodeForFailure(a1, a2) -- Line: 109; types: a1: string
    if typeof(a2) == "table" and a2.outcome == "unverified" then
        return "outcome_unknown"
    end

    return a1 .. "_failed"
end

local function isRetryableFailure(a1, a2, a3) -- Line: 121; types: a1: string
    if a2 == nil and typeof(a3) == "table" then
        if a3.retryable == true then
            return true
        end

        local cause = a3.cause
        local v1 = false

        if a1 == "create" then
            v1 = false

            if a3.outcome == "failed" then
                v1 = false

                if typeof(cause) == "table" then
                    v1 = cause.responseCode == 429
                end
            end
        end

        return v1
    end

    return false
end

return function(a1, a2, a3, a4, a5)
    -- Line: 135
    -- upvalues: HttpClient (val), chatConstants (val), FFlagBuildExperienceDevProductRecovery (val)
    -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (val), monetizationFailureCauses (val), Promise (val)
    -- upvalues: debug (val), u49 (val), toolControllerUtils (val)
    -- types: a1: table, a3: table
    local tool = a1.tool
    local TOOL_NAME = tool.TOOL_NAME
    local u7 = nil
    local u8 = {}
    local u9 = 0
    local u10 = {}
    local u11 = 0

    local function isGenerationCurrent(a1) -- Line: 150; upvalues: u9 (ref); types: a1: number
        return u9 == a1
    end

    local function isFlowCurrent(a1) -- Line: 154; upvalues: u7 (ref), u9 (ref); types: a1: table
        local v1 = false

        if u7 == a1 then
            local generation = a1.generation
            v1 = u9 == generation
        end

        return v1
    end

    local function isAutomaticWorkCurrent(a1, a2)
        -- Line: 158
        -- upvalues: u9 (ref), u11 (ref)
        -- types: a1: number, a2: number
        return u9 == a1 and u11 == a2
    end

    local function awaitReply(a1, a2)
        -- Line: 162
        -- upvalues: HttpClient (upval), chatConstants (upval), u10 (val)
        -- types: a2: string
        local v1 = (HttpClient.asPromise(a1)):timeout(chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        u10[v1] = a2
        local v2, v3 = v1:awaitStatus()
        u10[v1] = nil

        return v2, v3
    end

    local function cancelReplies(a1) -- Line: 170; upvalues: u10 (val); types: a1: string?
        local v1 = a1

        for i, j in table.clone(u10) do
            if v1 == nil or j == v1 then
                u10[i] = nil
                i:cancel()
            end
        end
    end

    local function invalidateAutomaticWork()
        -- Line: 179
        -- upvalues: u11 (ref), u8 (val), a3 (val), cancelReplies (val)
        u11 = u11 + 1

        for i in u8 do
            a3[i] = nil
        end

        table.clear(u8)
        cancelReplies("automatic")
    end

    local function invalidateAsyncWork()
        -- Line: 188
        -- upvalues: u9 (ref), u11 (ref), u8 (val), a3 (val), cancelReplies (val)
        u9 = u9 + 1
        u11 = u11 + 1

        for i in u8 do
            a3[i] = nil
        end

        table.clear(u8)
        cancelReplies("automatic")
        cancelReplies("afterDecision")
    end

    local function proposalFromFlow(a1_2, a2, a3)
        -- Line: 194
        -- upvalues: a1 (val), FFlagBuildExperienceDevProductRecovery (upval)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), monetizationFailureCauses (upval)
        -- types: a1_2: table, a2: boolean, a3: boolean
        local v1
        local input = a1_2.input
        local v2 = {
            toolCallId = a1_2.toolCallId,
            callOrder = a1_2.callOrder,
            action = input.action,
            name = input.name,
            description = input.description,
            priceInRobux = input.priceInRobux,
            itemKind = a1.itemKind,
            itemId = a1.itemIdOf(input),
            isApproved = a2,
            isRejected = a3,
        }
        v2.isPending = if not FFlagBuildExperienceDevProductRecovery then nil else a1_2.isPending

        if not FFlagBuildExperienceDevProductRecovery then
            v1 = nil
        else
            v1 = false

            if a1_2.resultError ~= nil then
                v1 = not a3
            end
        end

        v2.hasError = v1
        v1 = if not FFlagBuildExperienceDevProductRecovery then
            nil
        else
            if not FFlagBuildExperienceMonetizationFailureCauses then
                nil
            else
                if a1_2.resultError == nil then
                    nil
                else
                    if a3 then
                        nil
                    else
                        monetizationFailureCauses.classify(a1_2.resultError)
                            or (if a1_2.canRetry ~= true then nil else "rateLimited")
        v2.errorCause = v1

        if not FFlagBuildExperienceDevProductRecovery then
            v1 = nil
        else
            v1 = false

            if a1_2.canRetry == true then
                v1 = not a3
            end
        end

        v2.canRetry = v1

        if a1.cardFields ~= nil then
            for i, j in a1.cardFields(input) do
                v2[i] = j
            end
        end

        return v2
    end

    local function submitAutomaticResult(a1, a2_2, a3_2, a4, a5, a6)
        -- Line: 229
        -- upvalues: u9 (ref), u11 (ref), a2 (val), u8 (val), a3 (val), HttpClient (upval), chatConstants (upval)
        -- upvalues: u10 (val), Promise (upval), debug (upval), TOOL_NAME (val)
        -- types: a1: string, a2_2: table, a3_2: table, a4: boolean, a5: number, a6: number
        if not (u9 == a5 and u11 == a6) then
            return
        end

        local v1 = a2.submitActiveToolResult(a3_2, a4, a2_2.turnId, a2_2.referenceId)

        if v1 == nil then
            u8[a1] = nil

            if u9 == a5 then
                a3[a1] = nil
            end

            return
        end

        local v2 = (HttpClient.asPromise(v1)):timeout(chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        u10[v2] = "automatic"
        local v3, v4 = v2:awaitStatus()
        u10[v2] = nil
        local v5 = v3
        local v6 = v4

        if not (u9 == a5) or not (u11 == a6) then
            return
        end

        u8[a1] = nil

        if v5 == Promise.Status.Resolved then
            a3[a1] = true
            return
        end

        a3[a1] = nil
        local log = debug.log
        local v7 = {toolCallId = a1, status = v5}
        local errorMessage_2 = if typeof(v6) ~= "table" then
            tostring(v6)
        else
            if typeof(v6.errorMessage) ~= "string" then tostring(v6) else v6.errorMessage
        v7.reason = errorMessage_2

        log("warn", TOOL_NAME .. " automatic submit failed", v7)
    end

    local function runList(a1_2, a2_2, a3, a4)
        -- Line: 265
        -- upvalues: u9 (ref), u11 (ref), a2 (val), monetizationFailureCauses (upval), a1 (val), chatConstants (upval)
        -- upvalues: u49 (upval), tool (val), submitAutomaticResult (val)
        -- types: a1_2: string, a2_2: table, a3: number, a4: number
        local noUniverse, v1, v2, v3

        if not (u9 == a3 and u11 == a4) then
            return
        end

        local v4 = nil

        if a2.universeId ~= nil then
            local errorMessage_2, v5
            v3, v5 = a1.list(a2.universeId)
            local v6, v7 = v3:timeout(v5 or chatConstants.CAS_RPC_TIMEOUT_SECONDS, u49):await()

            if not v6 then
                if v7 ~= nil then
                    v1 = nil
                    errorMessage_2 = if typeof(v7) ~= "table" then
                        tostring(v7)
                    else
                        if typeof(v7.errorMessage) ~= "string" then
                            tostring(v7)
                        else
                            v7.errorMessage
                else
                    v1 = nil
                    errorMessage_2 = "The request returned no result."
                end
            elseif v7 == nil then
                v1 = nil
                errorMessage_2 = "The request returned no result."
            else
                v1 = v7
                errorMessage_2 = nil
            end

            v4 = v1
            noUniverse = errorMessage_2
        else
            noUniverse = monetizationFailureCauses.MESSAGES.noUniverse
        end

        if not (u9 == a3 and u11 == a4) then
            return
        end

        v1 = {status = "ok", action = "list"}

        if v4 == nil then
            v1 = {
                status = "error",
                action = "list",
                detailCode = "list_failed",
                message = noUniverse or "The list request failed.",
            }
        else
            for i, j in v4 do
                v1[i] = j
            end
        end

        v2, v3 = tool.formatResultContent(v1)
        submitAutomaticResult(a1_2, a2_2, v2, v3 or v4 == nil, a3, a4)
    end

    local function recoverFailedSubmission(a1, a2, a3_2)
        -- Line: 307
        -- upvalues: u7 (ref), u9 (ref), a4 (val), FFlagBuildExperienceDevProductRecovery (upval)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), toolControllerUtils (upval), a3 (val)
        -- upvalues: proposalFromFlow (val), a5 (val)
        -- types: a1: table, a2: string?, a3_2: number?
        local v1 = false

        if u7 == a1 then
            local generation = a1.generation
            v1 = u9 == generation
        end

        if not v1 then
            a4.removeDevProductAction(a1.toolCallId)
            return
        end

        if not a1.toolCallPresent then
            a4.removeDevProductTool(a1.toolCallId)
            a4.removeDevProductAction(a1.toolCallId)

            u7 = nil

            return
        end

        if FFlagBuildExperienceDevProductRecovery
            and FFlagBuildExperienceMonetizationFailureCauses
            and a1.attempted
            and toolControllerUtils.isConversationGone(a3_2) then
            a1.isPending = false
            a1.canRetry = false
            a3[a1.toolCallId] = true

            a4.markSubmitted(a1.toolCallId)
            a4.setDevProductTool((proposalFromFlow(a1, true, false)))
            a4.removeDevProductAction(a1.toolCallId)

            u7 = nil

            if a5 ~= nil then
                a5(a2, a3_2)
            end

            return
        end

        a1.submitted = false

        if a5 == nil then
            return
        end

        a4.setDevProductTool((proposalFromFlow(a1, false, false)))
        a5(a2, a3_2)
    end

    local function submitResult(a1, a2_2, a3_2, a4_2)
        -- Line: 347
        -- upvalues: u7 (ref), u9 (ref), a2 (val), HttpClient (upval), chatConstants (upval), u10 (val), Promise (upval)
        -- upvalues: recoverFailedSubmission (val), debug (upval), TOOL_NAME (val), a3 (val), a4 (val)
        -- types: a1: table, a2_2: table, a3_2: boolean, a4_2: string?
        local v1
        local v2 = false

        if u7 == a1 then
            local generation = a1.generation
            v2 = u9 == generation
        end

        if not v2 then
            return
        end

        v2 = a2.submitActiveToolResult(a2_2, a3_2, a1.turnId, a1.referenceId)
        local v3 = "no session"
        local v4 = nil

        if v2 ~= nil then
            local v5
            local v6 = (HttpClient.asPromise(v2)):timeout(chatConstants.CAS_RPC_TIMEOUT_SECONDS)
            u10[v6] = "afterDecision"
            v1, v5 = v6:awaitStatus()
            u10[v6] = nil
            v3 = v1
            v4 = v5
        end

        local v7 = false

        if u7 == a1 then
            local generation_2 = a1.generation
            v7 = u9 == generation_2
        end

        if not v7 then
            return
        end

        if v3 == Promise.Status.Resolved then
            a3[a1.toolCallId] = true
            a4.markSubmitted(a1.toolCallId)
            a4.removeDevProductAction(a1.toolCallId)

            if u7 == a1 then
                u7 = nil
            end

            return
        end

        recoverFailedSubmission(a1, a4_2, if typeof(v4) ~= "table" then nil else v4.responseCode)

        local log = debug.log
        v1 = {
            sessionId = a1.sessionId,
            toolCallId = a1.toolCallId,
            action = a1.input.action,
            status = v3,
        }
        v1.reason = if typeof(v4) ~= "table" then
            tostring(v4)
        else
            if typeof(v4.errorMessage) ~= "string" then tostring(v4) else v4.errorMessage

        log("warn", TOOL_NAME .. " tool_result submit failed", v1)
    end

    local function submitApproval(a1_2)
        -- Line: 383
        -- upvalues: u7 (ref), u9 (ref), monetizationFailureCauses (upval), a1 (val), chatConstants (upval), u49 (upval)
        -- upvalues: FFlagBuildExperienceDevProductRecovery (upval)
        -- upvalues: FFlagBuildExperienceMonetizationFailureCauses (upval), a4 (val), proposalFromFlow (val), tool (val)
        -- upvalues: submitResult (val)
        -- types: a1_2: table
        local v1, v2
        local v3 = false

        if u7 == a1_2 then
            local generation = a1_2.generation
            v3 = u9 == generation
        end

        if not v3 then
            return
        end

        if not a1_2.attempted then
            local noUniverse, v4
            a1_2.attempted = true
            v3 = nil
            v2 = nil
            local v5 = nil

            if a1_2.universeId ~= nil then
                v4 = a1.mutate(a1_2.universeId, a1_2.input)

                if v4 ~= nil then
                    local errorMessage_2, v6, v7
                    local v8, v9 = v4:timeout((if not (a1_2.input.imageAssetId ~= nil) then nil else chatConstants.CAS_RPC_TIMEOUT_SECONDS * 2) or chatConstants.CAS_RPC_TIMEOUT_SECONDS, u49):await()

                    if not v8 then
                        if v9 ~= nil then
                            v6 = nil
                            errorMessage_2 = if typeof(v9) ~= "table" then
                                tostring(v9)
                            else
                                if typeof(v9.errorMessage) ~= "string" then
                                    tostring(v9)
                                else
                                    v9.errorMessage
                            v7 = v9
                        else
                            v6 = nil
                            errorMessage_2 = "The request returned no result."
                            v7 = nil
                        end
                    else
                        if v9 == nil then
                            v6 = nil
                            errorMessage_2 = "The request returned no result."
                        else
                            v6 = v9
                            errorMessage_2 = nil
                        end

                        v7 = nil
                    end

                    v3 = v6
                    noUniverse = errorMessage_2
                    v2 = v7
                else
                    noUniverse = "The write was not sent."
                end
            else
                noUniverse = monetizationFailureCauses.MESSAGES.noUniverse
            end

            v4 = false

            if u7 == a1_2 then
                local generation_2 = a1_2.generation
                v4 = u9 == generation_2
            end

            if not v4 then
                return
            end

            if v3 == nil and typeof(v2) == "table" then
                v3 = v2[a1.resultKey]
            end

            if noUniverse ~= nil then
                local action = a1_2.input.action
                v5 = if typeof(v2) ~= "table" then
                    action .. "_failed"
                else
                    if v2.outcome ~= "unverified" then action .. "_failed" else "outcome_unknown"
            end

            a1_2.result = v3
            a1_2.resultError = noUniverse
            a1_2.resultDetailCode = v5

            if FFlagBuildExperienceDevProductRecovery
                and FFlagBuildExperienceMonetizationFailureCauses
                and noUniverse ~= nil then
                local action_2 = a1_2.input.action

                if v3 ~= nil or typeof(v2) ~= "table" then
                    v4 = false
                elseif v2.retryable ~= true then
                    local cause = v2.cause
                    v4 = false

                    if action_2 == "create" then
                        v4 = false

                        if v2.outcome == "failed" then
                            v4 = false

                            if typeof(cause) == "table" then
                                v4 = cause.responseCode == 429
                            end
                        end
                    end
                else
                    v4 = true
                end

                if v4 then
                    a1_2.attempted = false
                    a1_2.submitted = false
                    a1_2.isPending = false
                    a1_2.canRetry = true

                    a4.setDevProductTool((proposalFromFlow(a1_2, false, false)))

                    return
                end
            end
        end

        if FFlagBuildExperienceDevProductRecovery then
            a1_2.isPending = false

            if a4.getOptimisticLocalTools(false).devProductByToolCallId[a1_2.toolCallId] ~= nil then
                a4.setDevProductTool((proposalFromFlow(a1_2, true, false)))
            end
        end

        v3 = {action = a1_2.input.action}
        v3[a1.resultKey] = a1_2.result

        if a1_2.resultError ~= nil then
            v3.status = "error"
            v3.detailCode = a1_2.resultDetailCode
            v3.message = a1_2.resultError
        else
            v3.status = "ok"
        end

        v1, v2 = tool.formatResultContent(v3)
        submitResult(a1_2, v1, v2 or a1_2.resultError ~= nil, nil)
    end

    local function submitRejection(a1, a2)
        -- Line: 452
        -- upvalues: u7 (ref), u9 (ref), a4 (val), proposalFromFlow (val), submitApproval (val), submitResult (val)
        -- upvalues: tool (val)
        -- types: a1: table, a2: string?
        local v1 = false

        if u7 == a1 then
            local generation = a1.generation
            v1 = u9 == generation
        end

        if not v1 then
            return
        end

        if not a1.attempted then
            submitResult(a1, tool.formatRejectionContent(a1.input.action, a2), false, a2)
            return
        end

        a4.setDevProductTool((proposalFromFlow(a1, true, false)))
        submitApproval(a1)
    end

    local function settle(a1, a2, a3)
        -- Line: 464
        -- upvalues: u7 (ref), u9 (ref), FFlagBuildExperienceDevProductRecovery (upval), a4 (val)
        -- upvalues: proposalFromFlow (val), submitApproval (val), submitRejection (val)
        -- types: a1: table, a2: boolean, a3: string?
        local v1 = false

        if u7 == a1 then
            local generation = a1.generation
            v1 = u9 == generation
        end

        if v1 and not a1.submitted then
            a1.submitted = true

            if FFlagBuildExperienceDevProductRecovery then
                a1.isPending = a2
                a1.canRetry = false
            end

            a4.setDevProductTool((proposalFromFlow(a1, a2, not a2)))

            task.spawn(function()
                -- Line: 474
                -- upvalues: a2 (val), submitApproval (upval), a1 (val), submitRejection (upval), a3 (val)
                if a2 then
                    submitApproval(a1)
                    return
                end

                submitRejection(a1, a3)
            end)

            return true
        end

        return false
    end

    local function clearMutationFlow() -- Line: 484; upvalues: u7 (ref), a4 (val)
        local v1 = u7

        if v1 ~= nil then
            a4.removeDevProductTool(v1.toolCallId)
            a4.removeDevProductAction(v1.toolCallId)
        end

        u7 = nil
    end

    return {
        syncRequests = function(a1)
            -- Line: 493
            -- upvalues: u7 (ref), u8 (val), u11 (ref), a3 (val), cancelReplies (val), tool (val), u9 (ref), a4 (val)
            -- upvalues: submitAutomaticResult (val), runList (val), toolControllerUtils (upval), a2 (val)
            -- upvalues: proposalFromFlow (val), settle (val), debug (upval), TOOL_NAME (val)
            local u179, v1

            if u7 ~= nil then
                u7.toolCallPresent = a1.toolCalls[u7.toolCallId] ~= nil
            end

            for i in u8 do
                if a1.toolCalls[i] == nil then
                    u11 = u11 + 1

                    for j in u8 do
                        a3[j] = nil
                    end

                    table.clear(u8)
                    cancelReplies("automatic")
                    break
                end
            end

            local u48, v2, v3, v4 = tool.findRequestInTurnState(a1, a3)

            if u48 == nil then
                if u7 ~= nil and not u7.submitted and not u7.attempted then
                    u9 = u9 + 1
                    u11 = u11 + 1

                    for i6 in u8 do
                        a3[i6] = nil
                    end

                    table.clear(u8)
                    cancelReplies("automatic")
                    cancelReplies("afterDecision")

                    local v5 = u7

                    if v5 ~= nil then
                        a4.removeDevProductTool(v5.toolCallId)
                        a4.removeDevProductAction(v5.toolCallId)
                    end

                    u7 = nil
                end

                return false
            end

            if u8[u48] then
                return true
            end

            local u95 = {turnId = v3, referenceId = v4}
            local v6, u103 = tool.parseInput(v2)

            if v6 ~= nil and v6.createAndGoLive == true then
                v6 = nil
                u103 = "createAndGoLive is not supported yet. Create without it and ask the creator to activate the product separately."
            end

            if v6 == nil then
                u8[u48] = true
                local u108 = u9
                local u109 = u11

                task.spawn(function()
                    -- Line: 526
                    -- upvalues: tool (upval), u103 (ref), submitAutomaticResult (upval), u48 (val), u95 (val)
                    -- upvalues: u108 (val), u109 (val)
                    local v1 = tool.formatResultContent({
                        status = "error",
                        action = "unknown",
                        detailCode = "invalid_arguments",
                        message = u103,
                    })
                    submitAutomaticResult(u48, u95, v1, true, u108, u109)
                end)

                return true
            end

            if tool.getActionKind(v6.action) == "read" then
                a3[u48] = true
                u8[u48] = true

                task.spawn(runList, u48, u95, u9, u11)

                return true
            end

            if u7 == nil then
                if u7 == nil then
                    if u7 ~= nil then
                        u9 = u9 + 1
                        u11 = u11 + 1

                        for m in u8 do
                            a3[m] = nil
                        end

                        table.clear(u8)
                        cancelReplies("automatic")
                        cancelReplies("afterDecision")

                        v1 = u7

                        if v1 ~= nil then
                            a4.removeDevProductTool(v1.toolCallId)
                            a4.removeDevProductAction(v1.toolCallId)
                        end

                        u7 = nil
                    end

                    u179 = {
                        submitted = false,
                        attempted = false,
                        toolCallPresent = true,
                        isPending = false,
                        sessionId = a1.sessionId,
                        toolCallId = u48,
                    }
                    u179.callOrder = toolControllerUtils.getToolCallOrder(a1, u48)
                    u179.turnId = v3
                    u179.referenceId = v4
                    u179.universeId = a2.universeId
                    u179.input = v6
                    u179.generation = u9
                    u7 = u179

                    a4.setDevProductTool((proposalFromFlow(u179, false, false)))

                    a4.setDevProductAction(
                        u48,
                        function() -- Line: 571; upvalues: settle (upval), u179 (val)
                            settle(u179, true, nil)
                        end,
                        function() -- Line: 573; upvalues: settle (upval), u179 (val)
                            settle(u179, false, nil)
                        end
                    )

                    debug.log(
                        "info",
                        TOOL_NAME .. " proposal displayed",
                        {toolCallId = u48, turnId = v3, action = v6.action}
                    )
                elseif u48 ~= u7.toolCallId then
                    if u7 ~= nil then
                        u9 = u9 + 1
                        u11 = u11 + 1

                        for i5 in u8 do
                            a3[i5] = nil
                        end

                        table.clear(u8)
                        cancelReplies("automatic")
                        cancelReplies("afterDecision")

                        v1 = u7

                        if v1 ~= nil then
                            a4.removeDevProductTool(v1.toolCallId)
                            a4.removeDevProductAction(v1.toolCallId)
                        end

                        u7 = nil
                    end

                    u179 = {
                        submitted = false,
                        attempted = false,
                        toolCallPresent = true,
                        isPending = false,
                        sessionId = a1.sessionId,
                        toolCallId = u48,
                    }
                    u179.callOrder = toolControllerUtils.getToolCallOrder(a1, u48)
                    u179.turnId = v3
                    u179.referenceId = v4
                    u179.universeId = a2.universeId
                    u179.input = v6
                    u179.generation = u9
                    u7 = u179

                    a4.setDevProductTool((proposalFromFlow(u179, false, false)))

                    a4.setDevProductAction(
                        u48,
                        function() -- Line: 571; upvalues: settle (upval), u179 (val)
                            settle(u179, true, nil)
                        end,
                        function() -- Line: 573; upvalues: settle (upval), u179 (val)
                            settle(u179, false, nil)
                        end
                    )

                    debug.log(
                        "info",
                        TOOL_NAME .. " proposal displayed",
                        {toolCallId = u48, turnId = v3, action = v6.action}
                    )
                end

                return true
            end

            if not u7.submitted and not u7.attempted then
                if u7 == nil then
                    if u7 ~= nil then
                        u9 = u9 + 1
                        u11 = u11 + 1

                        for k in u8 do
                            a3[k] = nil
                        end

                        table.clear(u8)
                        cancelReplies("automatic")
                        cancelReplies("afterDecision")

                        v1 = u7

                        if v1 ~= nil then
                            a4.removeDevProductTool(v1.toolCallId)
                            a4.removeDevProductAction(v1.toolCallId)
                        end

                        u7 = nil
                    end

                    u179 = {
                        submitted = false,
                        attempted = false,
                        toolCallPresent = true,
                        isPending = false,
                        sessionId = a1.sessionId,
                        toolCallId = u48,
                    }
                    u179.callOrder = toolControllerUtils.getToolCallOrder(a1, u48)
                    u179.turnId = v3
                    u179.referenceId = v4
                    u179.universeId = a2.universeId
                    u179.input = v6
                    u179.generation = u9
                    u7 = u179

                    a4.setDevProductTool((proposalFromFlow(u179, false, false)))

                    a4.setDevProductAction(
                        u48,
                        function() -- Line: 571; upvalues: settle (upval), u179 (val)
                            settle(u179, true, nil)
                        end,
                        function() -- Line: 573; upvalues: settle (upval), u179 (val)
                            settle(u179, false, nil)
                        end
                    )

                    debug.log(
                        "info",
                        TOOL_NAME .. " proposal displayed",
                        {toolCallId = u48, turnId = v3, action = v6.action}
                    )
                elseif u48 ~= u7.toolCallId then
                    if u7 ~= nil then
                        u9 = u9 + 1
                        u11 = u11 + 1

                        for n in u8 do
                            a3[n] = nil
                        end

                        table.clear(u8)
                        cancelReplies("automatic")
                        cancelReplies("afterDecision")

                        v1 = u7

                        if v1 ~= nil then
                            a4.removeDevProductTool(v1.toolCallId)
                            a4.removeDevProductAction(v1.toolCallId)
                        end

                        u7 = nil
                    end

                    u179 = {
                        submitted = false,
                        attempted = false,
                        toolCallPresent = true,
                        isPending = false,
                        sessionId = a1.sessionId,
                        toolCallId = u48,
                    }
                    u179.callOrder = toolControllerUtils.getToolCallOrder(a1, u48)
                    u179.turnId = v3
                    u179.referenceId = v4
                    u179.universeId = a2.universeId
                    u179.input = v6
                    u179.generation = u9
                    u7 = u179

                    a4.setDevProductTool((proposalFromFlow(u179, false, false)))

                    a4.setDevProductAction(
                        u48,
                        function() -- Line: 571; upvalues: settle (upval), u179 (val)
                            settle(u179, true, nil)
                        end,
                        function() -- Line: 573; upvalues: settle (upval), u179 (val)
                            settle(u179, false, nil)
                        end
                    )

                    debug.log(
                        "info",
                        TOOL_NAME .. " proposal displayed",
                        {toolCallId = u48, turnId = v3, action = v6.action}
                    )
                end

                return true
            end

            return true
        end,
        stopPending = function()
            -- Line: 585
            -- upvalues: u7 (ref), u8 (val), u11 (ref), a3 (val), cancelReplies (val), u10 (val), u9 (ref), a4 (val)
            local v1, v2
            local v3 = u7

            if v3 == nil then
                v1 = true

                if u7 == nil then
                    v1 = true

                    if next(u8) == nil then
                        v1 = next(u10) ~= nil
                    end
                end

                if v1 then
                    u9 = u9 + 1
                    u11 = u11 + 1

                    for k in u8 do
                        a3[k] = nil
                    end

                    table.clear(u8)
                    cancelReplies("automatic")
                    cancelReplies("afterDecision")
                end

                if v3 ~= nil then
                    v3.submitted = true
                    a3[v3.toolCallId] = nil
                    v2 = u7

                    if v2 ~= nil then
                        a4.removeDevProductTool(v2.toolCallId)
                        a4.removeDevProductAction(v2.toolCallId)
                    end

                    u7 = nil
                end

                return v1
            end

            if not v3.submitted and not v3.attempted then
                v1 = true

                if u7 == nil then
                    v1 = true

                    if next(u8) == nil then
                        v1 = next(u10) ~= nil
                    end
                end

                if v1 then
                    u9 = u9 + 1
                    u11 = u11 + 1

                    for i in u8 do
                        a3[i] = nil
                    end

                    table.clear(u8)
                    cancelReplies("automatic")
                    cancelReplies("afterDecision")
                end

                if v3 ~= nil then
                    v3.submitted = true
                    a3[v3.toolCallId] = nil
                    v2 = u7

                    if v2 ~= nil then
                        a4.removeDevProductTool(v2.toolCallId)
                        a4.removeDevProductAction(v2.toolCallId)
                    end

                    u7 = nil
                end

                return v1
            end

            if next(u8) ~= nil then
                u11 = u11 + 1

                for j in u8 do
                    a3[j] = nil
                end

                table.clear(u8)
                cancelReplies("automatic")
            end

            return v1
        end,
        trySubmitComposerText = function(a1) -- Line: 609; upvalues: u7 (ref), settle (val); types: a1: string
            local v1 = u7
            local v2 = false

            if v1 ~= nil then
                v2 = settle(v1, false, a1)
            end

            return v2
        end,
    }
end