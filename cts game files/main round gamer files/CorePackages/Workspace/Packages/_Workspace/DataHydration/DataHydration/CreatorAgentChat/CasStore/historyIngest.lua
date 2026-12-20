-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.CasStore.historyIngest
-- Decompile time: 3.54 ms

local AcpProtocol = require(script.Parent.Parent.Acp.AcpProtocol)
require(script.Parent.Parent.createTurnHandle)
require(script.Parent.Parent.types)

local u19 = {
    agent_message = true,
    agent_message_chunk = true,
    tool_call_update = true,
    tool_call_content_chunk = true,
    state_change = true,
}

local function getHistorySequenceId(a1) -- Line: 18
    local sequenceId = a1.sequenceId

    if typeof(sequenceId) == "number" then
        return sequenceId
    end

    return nil
end

local function isAssistantSessionUpdate(a1) -- Line: 23; upvalues: u19 (val)
    local sessionUpdate = a1.sessionUpdate
    local v1 = false

    if typeof(sessionUpdate) == "string" then
        v1 = u19[sessionUpdate] == true
    end

    return v1
end

local function orderHistoryItems(a1) -- Line: 34; types: a1: table
    local sequenceId, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {update = j, originalIndex = i}
        sequenceId = j.sequenceId
        v1.sequenceId = if typeof(sequenceId) ~= "number" then nil else sequenceId

        table.insert(v2, v1)
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 44
            if a1.sequenceId ~= nil and a2.sequenceId ~= nil then
                return a1.sequenceId < a2.sequenceId
            end

            return a1.originalIndex < a2.originalIndex
        end
    )

    return v2
end

return {
    ingestSessionHistory = function(a1, a2, a3, a4)
        -- Line: 59
        -- upvalues: orderHistoryItems (val), u19 (val), AcpProtocol (val)
        -- types: a1: table, a2: string, a3: table, a4: number?
        local sequenceId, sessionUpdate, v1
        local v2 = false

        if typeof(a2) == "string" then
            v2 = a2 ~= ""
        end

        assert(v2, "sessionId is required")

        local v3 = a1.getActiveTurnInternals(a2)

        if v3 == nil then
            return {}
        end

        v2 = {}
        local v4, v5, v6 = a4, a2, a1

        for i, j in orderHistoryItems(a3) do
            sequenceId = j.sequenceId

            if sequenceId ~= nil then
                if v4 ~= nil and not (v4 < sequenceId) then
                    continue
                end

                sessionUpdate = j.update.sessionUpdate
                v1 = false

                if typeof(sessionUpdate) == "string" then
                    v1 = u19[sessionUpdate] == true
                end

                if if not v1 then
                    v3.noteProcessedSequenceNumber(sequenceId)
                else
                    v3.dispatchFrame(
                        {
                            kind = "notification",
                            notification = {
                                method = AcpProtocol.Notifications.SessionUpdate,
                                params = {sessionId = v5, update = j.update},
                            },
                        },
                        {sequenceNumber = sequenceId},
                        false
                    ) then
                    table.insert(v2, sequenceId)
                end

                if v3.isDone() then
                    v6.onTurnDone(v3)
                    return v2
                end
            end
        end

        return v2
    end,
}