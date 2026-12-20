-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.clientDataModelController
-- Decompile time: 7.71 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local chatConstants = require(script.Parent.chatConstants)
local clientDataModelCollector = require(script.Parent.clientDataModelCollector)
local toolControllerUtils = require(script.Parent.toolControllerUtils)
local StudioClientDataModelTools = CreatorAgentChat.StudioClientDataModelTools
local debug = CreatorAgentChat.debug

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: StudioClientDataModelTools (val), clientDataModelCollector (val), debug (val)
    -- upvalues: toolControllerUtils (val), chatConstants (val)
    -- types: a2: table, a3: function?
    local u4 = a3

    if not u4 then
        function u4() -- Line: 35
            return true
        end
    end

    local u5 = {}

    local function clearPending(a1) -- Line: 40; upvalues: u5 (val), a2 (val); types: a1: string
        u5[a1] = nil
        a2[a1] = nil
    end

    local function collectResult(a1)
        -- Line: 45
        -- upvalues: StudioClientDataModelTools (upval), clientDataModelCollector (upval)
        -- types: a1: table
        if a1.toolName == StudioClientDataModelTools.SEARCH_TOOL_NAME then
            return clientDataModelCollector.searchClientDataModel(a1.rawInput)
        end

        return clientDataModelCollector.inspectClientInstance(a1.rawInput)
    end

    local function submitResult(a1_2)
        -- Line: 52
        -- upvalues: u4 (val), u5 (val), a2 (val), debug (upval), collectResult (val)
        -- upvalues: StudioClientDataModelTools (upval), a1 (val), toolControllerUtils (upval), chatConstants (upval)
        -- types: a1_2: table
        if not u4() then
            local toolCallId = a1_2.toolCallId
            u5[toolCallId] = nil
            a2[toolCallId] = nil

            return
        end

        debug.log(
            "info",
            ("%* tool_result collecting"):format(a1_2.toolName),
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
            }
        )

        local v1 = os.clock()
        local success, err = pcall(collectResult, a1_2)

        if not success then
            err = {status = "collection_failed", message = "The client DataModel could not be inspected."}
        end

        local v2 = StudioClientDataModelTools.formatResultContent(err)
        local v3 = math.floor(((os.clock()) - v1) * 1000 + 0.5)

        if not u4() then
            local toolCallId_2 = a1_2.toolCallId
            u5[toolCallId_2] = nil
            a2[toolCallId_2] = nil

            return
        end

        local v4 = a1.submitActiveToolResult(v2, false, a1_2.turnId, a1_2.referenceId)

        if v4 == nil then
            local toolCallId_3 = a1_2.toolCallId
            u5[toolCallId_3] = nil
            a2[toolCallId_3] = nil

            debug.log(
                "warn",
                ("%* tool_result submit aborted (no active session)"):format(a1_2.toolName),
                {toolCallId = a1_2.toolCallId, collectDurationMs = v3}
            )

            return
        end

        local v5 = os.clock()
        local v6 = toolControllerUtils.awaitRequestState(v4.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        local v7 = math.floor(((os.clock()) - v5) * 1000 + 0.5)
        u5[a1_2.toolCallId] = nil

        if v6.status == "succeeded" then
            debug.log(
                "info",
                ("%* tool_result submitted"):format(a1_2.toolName),
                {
                    sessionId = a1_2.sessionId,
                    toolCallId = a1_2.toolCallId,
                    turnId = a1_2.turnId,
                    referenceId = a1_2.referenceId,
                    collectDurationMs = v3,
                    submitDurationMs = v7,
                }
            )
            return
        end

        if v6.status ~= "pending" then
            a2[a1_2.toolCallId] = nil
        else
            v4.dispose()
        end

        debug.log(
            "warn",
            ("%* tool_result submit failed"):format(a1_2.toolName),
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                collectDurationMs = v3,
                submitDurationMs = v7,
                state = debug.formatRequestState(v6),
            }
        )
    end

    local function syncRequest(a1, a2_2, a3)
        -- Line: 122
        -- upvalues: u4 (val), a2 (val), u5 (val), debug (upval), submitResult (val)
        -- types: a2_2: string, a3: function
        if not u4() then
            return false
        end

        local v1, v2, v3, v4 = a3(a1, a2)

        if v1 == nil then
            return false
        end

        a2[v1] = true
        u5[v1] = true
        local u18 = {
            sessionId = a1.sessionId,
            toolCallId = v1,
            toolName = a2_2,
            rawInput = v2,
            turnId = v3,
            referenceId = v4,
        }

        debug.log(
            "info",
            "runtime client tool call accepted",
            {
                sessionId = u18.sessionId,
                toolCallId = u18.toolCallId,
                toolName = u18.toolName,
                turnId = u18.turnId,
                referenceId = u18.referenceId,
                gameId = game.GameId,
                path = if typeof(v2) ~= "table" then nil else v2.path,
            }
        )

        task.spawn(function() -- Line: 154; upvalues: submitResult (upval), u18 (val)
            submitResult(u18)
        end)

        return true
    end

    return {
        revokePending = function() -- Line: 175; upvalues: u5 (val), a2 (val)
            for i in u5 do
                u5[i] = nil
                a2[i] = nil
            end
        end,
        syncClientDataModelRequests = function(a1) -- Line: 160; upvalues: syncRequest (val), StudioClientDataModelTools (upval)
            local v1 = syncRequest(a1, StudioClientDataModelTools.SEARCH_TOOL_NAME, StudioClientDataModelTools.findSearchRequestInTurnState)
            local v2 = syncRequest(a1, StudioClientDataModelTools.INSPECT_TOOL_NAME, StudioClientDataModelTools.findInspectRequestInTurnState)

            return v1 or v2
        end,
    }
end