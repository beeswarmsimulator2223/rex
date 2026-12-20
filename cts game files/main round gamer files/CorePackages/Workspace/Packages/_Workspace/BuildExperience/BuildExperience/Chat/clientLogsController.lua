-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.clientLogsController
-- Decompile time: 6.18 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local chatConstants = require(script.Parent.chatConstants)
local clientLogsCollector = require(script.Parent.clientLogsCollector)
local toolControllerUtils = require(script.Parent.toolControllerUtils)
local StudioClientLogsTool = CreatorAgentChat.StudioClientLogsTool
local debug = CreatorAgentChat.debug
local awaitRequestState = toolControllerUtils.awaitRequestState

local function getClientLogsReason(a1) -- Line: 33
    if typeof(a1) ~= "table" then
        return nil
    end

    if typeof(a1.reason) == "string" and a1.reason ~= "" then
        return a1.reason
    end

    return nil
end

local function fetchLatestSavedVersion(a1) -- Line: 40; upvalues: Parent (val); types: a1: number?
    if a1 == nil then
        return nil
    end

    local v1, v2 = require(Parent.DataHydration.PlaceVersionHistory).getPlaceVersionHistoryStore().fetchPageHistory(a1):await()

    if v1 and typeof(v2) == "table" and typeof(v2.placeVersions) == "table" then
        local v3 = v2.placeVersions[1]

        if typeof(v3) ~= "table" then
            return nil
        end

        return (tonumber(v3.version))
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 57
    -- upvalues: debug (val), fetchLatestSavedVersion (val), clientLogsCollector (val), awaitRequestState (val)
    -- upvalues: chatConstants (val), StudioClientLogsTool (val)
    -- types: a2: table, a3: function?
    local function canHandleClientLogs() -- Line: 62; upvalues: a3 (val)
        local v1 = true

        if a3 ~= nil then
            v1 = a3()
        end

        return v1
    end

    local function submitClientLogsResult(a1_2)
        -- Line: 66
        -- upvalues: debug (upval), fetchLatestSavedVersion (upval), a1 (val), a3 (val), a2 (val)
        -- upvalues: clientLogsCollector (upval), awaitRequestState (upval), chatConstants (upval)
        -- types: a1_2: table
        debug.log(
            "info",
            "ask_for_logs tool_result collecting",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                reason = a1_2.reason,
            }
        )

        local v1 = os.clock()
        local v2 = fetchLatestSavedVersion(a1.placeId)
        local v3 = true

        if a3 ~= nil then
            v3 = a3()
        end

        if not v3 then
            a2[a1_2.toolCallId] = nil
            return
        end

        local v4 = clientLogsCollector.collectToolResultContent({universeId = a1.universeId, placeId = a1.placeId, minimumPlaceVersion = v2})
        v3 = math.floor(((os.clock()) - v1) * 1000 + 0.5)
        local v5 = a1.submitActiveToolResult(v4, false, a1_2.turnId, a1_2.referenceId)

        if v5 == nil then
            debug.log(
                "warn",
                "ask_for_logs tool_result submit aborted (no active session)",
                {toolCallId = a1_2.toolCallId, collectDurationMs = v3}
            )
            return
        end

        local v6 = os.clock()
        local v7 = awaitRequestState(v5.state, os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS)
        local v8 = math.floor(((os.clock()) - v6) * 1000 + 0.5)

        if v7.status ~= "succeeded" then
            debug.log(
                "warn",
                "ask_for_logs tool_result submit failed",
                {
                    sessionId = a1_2.sessionId,
                    toolCallId = a1_2.toolCallId,
                    turnId = a1_2.turnId,
                    referenceId = a1_2.referenceId,
                    collectDurationMs = v3,
                    submitDurationMs = v8,
                    state = debug.formatRequestState(v7),
                }
            )
            return
        end

        debug.log(
            "info",
            "ask_for_logs tool_result submitted",
            {
                sessionId = a1_2.sessionId,
                toolCallId = a1_2.toolCallId,
                turnId = a1_2.turnId,
                referenceId = a1_2.referenceId,
                collectDurationMs = v3,
                submitDurationMs = v8,
            }
        )
    end

    return {
        syncClientLogsRequest = function(a1)
            -- Line: 124
            -- upvalues: a3 (val), StudioClientLogsTool (upval), a2 (val), submitClientLogsResult (val)
            local v1, v2, v3
            local v4 = true

            if a3 ~= nil then
                v4 = a3()
            end

            if not v4 then
                return false
            end

            v4, v1, v2, v3 = StudioClientLogsTool.findClientLogsRequestInTurnState(a1, a2)

            if v4 == nil then
                return false
            end

            a2[v4] = true
            local u19 = {sessionId = a1.sessionId, toolCallId = v4, turnId = v2, referenceId = v3}
            u19.reason = if typeof(v1) == "table" then
                if typeof(v1.reason) ~= "string" then
                    nil
                else
                    if v1.reason == "" then nil else v1.reason
            else
                nil

            task.spawn(function() -- Line: 143; upvalues: submitClientLogsResult (upval), u19 (val)
                submitClientLogsResult(u19)
            end)

            return true
        end,
    }
end