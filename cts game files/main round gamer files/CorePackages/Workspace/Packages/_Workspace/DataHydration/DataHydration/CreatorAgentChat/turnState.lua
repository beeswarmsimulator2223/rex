-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.turnState
-- Decompile time: 28.73 ms

require(script.Parent.types)

local FFlagBuildExperienceThoughtStatus = require(script.Parent.FFlagBuildExperienceThoughtStatus)

local function getSequenceIndex(a1) -- Line: 43
    local sequenceNumber = if a1 == nil then nil else a1.sequenceNumber

    if typeof(sequenceNumber) == "number" and not (sequenceNumber < 0) then
        return sequenceNumber + 1
    end

    return nil
end

local function getMessageId(a1) -- Line: 51
    local messageId = a1.messageId

    if typeof(messageId) == "string" and messageId ~= "" then
        return messageId
    end

    return nil
end

local function cloneArray(a1) -- Line: 56; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, j)
    end

    return v1
end

local function contentBlocksToText(a1) -- Line: 64; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.type == "text" and typeof(j.text) == "string" then
            table.insert(v1, j.text)
        end
    end

    return table.concat(v1)
end

local function messageMapToText(a1, a2)
    -- Line: 74
    -- upvalues: contentBlocksToText (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = {}

    for i, j in a2 do
        v1 = a1[j]

        if v1 ~= nil then
            table.insert(v2, (contentBlocksToText(v1)))
        end
    end

    return table.concat(v2)
end

local function ensureMessageOrder(a1, a2) -- Line: 85; types: a1: table, a2: string
    for i, j in a1 do
        if j == a2 then
            return a1
        end
    end

    local v1 = {}

    for k, n in a1 do
        table.insert(v1, n)
    end

    table.insert(v1, a2)

    return v1
end

local function replaceMessageContent(a1, a2, a3, a4) -- Line: 96; types: a1: table, a2: table, a3: string, a4: table
    local v1 = table.clone(a1)
    local v2 = {}

    for i, j in a4 do
        table.insert(v2, j)
    end

    v1[a3] = v2
    v2 = v1

    for k, n in a2 do
        if n == a3 then
            return v2, a2
        end
    end

    local v3 = {}

    for m, i5 in a2 do
        table.insert(v3, i5)
    end

    table.insert(v3, a3)

    return v2, v3
end

local function appendMessageContent(a1, a2, a3, a4) -- Line: 107; types: a1: table, a2: table, a3: string
    local v1
    local v2 = table.clone(a1)
    local v3 = v2[a3]

    if v3 == nil then
        v1 = {}
    else
        for i, j in v3 do
            table.insert(
                {},
                j
            )
        end
    end

    table.insert(v1, a4)

    v2[a3] = v1
    local v4 = v2

    for k, n in a2 do
        if n == a3 then
            return v4, a2
        end
    end

    local v5 = {}

    for m, i5 in a2 do
        table.insert(v5, i5)
    end

    table.insert(v5, a3)

    return v4, v5
end

local function buildActivityItems(a1, a2)
    -- Line: 121
    -- upvalues: FFlagBuildExperienceThoughtStatus (val)
    -- types: a1: table, a2: table
    local v1, v2
    local v3 = {}
    local v4 = {}

    for i in a1 do
        table.insert(v4, i)
    end

    table.sort(v4)

    local v5 = nil
    local v6 = nil
    local v7, v8 = a1, a2

    for j, k in v4, v5, v6 do
        v2 = v7[k]

        if v2.kind == "agent_message" then
            table.insert(
                v3,
                {kind = "agent_message", text = v2.text}
            )
        elseif not FFlagBuildExperienceThoughtStatus then
            if v2.kind == "tool_call" then
                v1 = v8[v2.toolCallId]
                table.insert(
                    v3,
                    {
                        kind = "tool_call",
                        toolCallId = v2.toolCallId,
                        title = if not v1 then nil else v1.title,
                        status = if not v1 then nil else v1.status,
                    }
                )
            end
        elseif v2.kind == "thought" then
            table.insert(
                v3,
                {kind = "thought", text = v2.text}
            )
        elseif v2.kind == "tool_call" then
            v1 = v8[v2.toolCallId]
            table.insert(
                v3,
                {
                    kind = "tool_call",
                    toolCallId = v2.toolCallId,
                    title = if not v1 then nil else v1.title,
                    status = if not v1 then nil else v1.status,
                }
            )
        end
    end

    return v3
end

local function refreshActivityItems(a1) -- Line: 159; upvalues: buildActivityItems (val)
    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
end

local function recordActivitySlotAtIndex(a1, a2, a3)
    -- Line: 163
    -- upvalues: buildActivityItems (val)
    -- types: a2: number
    if a2 <= 0 then
        return
    end

    local v1 = table.clone(a1.activitySlots)
    v1[a2] = a3
    a1.activitySlots = v1
    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
end

local function recordActivitySlot(a1, a2, a3) -- Line: 174; upvalues: buildActivityItems (val)
    local sequenceNumber = if a2 == nil then nil else a2.sequenceNumber
    local v1 = if typeof(sequenceNumber) ~= "number" then
        nil
    else
        if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

    if v1 == nil or v1 <= 0 then
        return
    end

    local v2 = table.clone(a1.activitySlots)
    v2[v1] = a3
    a1.activitySlots = v2
    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
end

local function recordToolCallSequenceSlot(a1, a2, a3)
    -- Line: 183
    -- upvalues: buildActivityItems (val)
    -- types: a3: string
    local sequenceNumber = if a2 == nil then nil else a2.sequenceNumber
    local v1 = if typeof(sequenceNumber) ~= "number" then
        nil
    else
        if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

    if v1 == nil or v1 <= 0 then
        return
    end

    local v2 = table.clone(a1.activitySlots)
    v2[v1] = {kind = "tool_call", toolCallId = a3}
    a1.activitySlots = v2
    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
end

local function hasToolCallActivitySlot(a1, a2) -- Line: 187; types: a2: string
    for i, j in a1.activitySlots do
        if j.kind == "tool_call" and j.toolCallId == a2 then
            return true
        end
    end

    return false
end

local function clearPendingAgentMessage(a1) -- Line: 196
    a1.pendingAgentMessageId = nil
    a1.pendingAgentMessageContent = {}
    a1.pendingAgentMessageSequenceIndex = nil
end

local function appendPendingAgentMessage(a1, a2, a3, a4)
    -- Line: 202
    -- upvalues: contentBlocksToText (val), buildActivityItems (val)
    -- types: a2: string
    local v1

    if a1.pendingAgentMessageId ~= nil and a1.pendingAgentMessageId ~= a2 then
        v1 = contentBlocksToText(a1.pendingAgentMessageContent)

        if v1 ~= "" then
            local pendingAgentMessageSequenceIndex = a1.pendingAgentMessageSequenceIndex

            if pendingAgentMessageSequenceIndex ~= nil then
                local v2 = {kind = "agent_message", text = v1}

                if not (pendingAgentMessageSequenceIndex <= 0) then
                    local v3 = table.clone(a1.activitySlots)
                    v3[pendingAgentMessageSequenceIndex] = v2
                    a1.activitySlots = v3
                    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
                end
            end
        end

        a1.pendingAgentMessageId = nil
        a1.pendingAgentMessageContent = {}
        a1.pendingAgentMessageSequenceIndex = nil
    end

    v1 = {}

    for i, j in a1.pendingAgentMessageContent do
        table.insert(v1, j)
    end

    table.insert(v1, a3)

    a1.pendingAgentMessageId = a2
    a1.pendingAgentMessageContent = v1

    if a1.pendingAgentMessageSequenceIndex == nil then
        local sequenceNumber = if a4 == nil then nil else a4.sequenceNumber
        a1.pendingAgentMessageSequenceIndex = if typeof(sequenceNumber) ~= "number" then
            nil
        else
            if not (sequenceNumber < 0) then sequenceNumber + 1 else nil
    end
end

local function flushPendingAgentMessageToActivity(a1)
    -- Line: 228
    -- upvalues: contentBlocksToText (val), buildActivityItems (val)
    local v1 = contentBlocksToText(a1.pendingAgentMessageContent)

    if v1 ~= "" then
        local pendingAgentMessageSequenceIndex = a1.pendingAgentMessageSequenceIndex

        if pendingAgentMessageSequenceIndex ~= nil then
            local v2 = {kind = "agent_message", text = v1}

            if not (pendingAgentMessageSequenceIndex <= 0) then
                local v3 = table.clone(a1.activitySlots)
                v3[pendingAgentMessageSequenceIndex] = v2
                a1.activitySlots = v3
                a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
            end
        end
    end

    a1.pendingAgentMessageId = nil
    a1.pendingAgentMessageContent = {}
    a1.pendingAgentMessageSequenceIndex = nil
end

local function flushPendingAgentMessageToAssistant(a1)
    -- Line: 239
    -- upvalues: appendMessageContent (val), messageMapToText (val)
    local v1, v2
    local pendingAgentMessageId = a1.pendingAgentMessageId

    if pendingAgentMessageId == nil then
        a1.pendingAgentMessageId = nil
        a1.pendingAgentMessageContent = {}
        a1.pendingAgentMessageSequenceIndex = nil

        return
    end

    local assistantMessages = a1.assistantMessages
    local assistantMessageOrder = a1.assistantMessageOrder

    for i, j in a1.pendingAgentMessageContent do
        v2, v1 = appendMessageContent(assistantMessages, assistantMessageOrder, pendingAgentMessageId, j)
        assistantMessages = v2
        assistantMessageOrder = v1
    end

    a1.assistantMessages = assistantMessages
    a1.assistantMessageOrder = assistantMessageOrder
    a1.assistantText = messageMapToText(assistantMessages, assistantMessageOrder)
    a1.pendingAgentMessageId = nil
    a1.pendingAgentMessageContent = {}
    a1.pendingAgentMessageSequenceIndex = nil
end

local function extractRobloxMeta(a1) -- Line: 257
    local _meta = a1._meta and a1._meta._roblox

    if typeof(_meta) == "table" then
        return _meta
    end

    return nil
end

local function recordEventMeta(a1, a2, a3) -- Line: 262; types: a2: number?
    if typeof(a2) == "number" and not (a2 < 0) then
        local v1
        local _meta = a3._meta and a3._meta._roblox

        if (if typeof(_meta) ~= "table" then nil else _meta) == nil then
            return
        end

        local turnId = v1.turnId
        local emittedTime = v1.emittedTime
        local referenceId = v1.referenceId
        local v2 = false

        if typeof(turnId) == "number" then
            v2 = turnId > 0
        end

        local v3 = false

        if typeof(emittedTime) == "string" then
            v3 = emittedTime ~= ""
        end

        local v4 = false

        if typeof(referenceId) == "string" then
            v4 = referenceId ~= ""
        end

        if not v2 and not v3 and not v4 then
            return
        end

        local v5 = if a1.eventMetaBySequenceId == nil then
            {}
        else
            table.clone(a1.eventMetaBySequenceId)
        local v6 = if v5[a2] == nil then {} else table.clone(v5[a2])

        if v2 then
            v6.turnId = turnId
        end

        if v3 then
            v6.emittedTime = emittedTime
        end

        if v4 then
            v6.referenceId = referenceId
        end

        v5[a2] = v6
        a1.eventMetaBySequenceId = v5
    end
end

local function extractReferenceId(a1) -- Line: 307
    local _meta = a1._meta and a1._meta._roblox
    local v1 = if typeof(_meta) ~= "table" then nil else _meta
    local referenceId = if typeof(v1) ~= "table" then nil else v1.referenceId

    if typeof(referenceId) == "string" and referenceId ~= "" then
        return referenceId
    end

    return nil
end

local function applyToolCallUpdate(a1, a2, a3) -- Line: 313; upvalues: buildActivityItems (val)
    local toolCallId = a2.toolCallId

    if typeof(toolCallId) == "string" and toolCallId ~= "" then
        local sequenceNumber, v1, v2
        local v3 = a1.toolCalls[toolCallId]
        local v4 = v3 == nil
        local v5 = if v3 == nil then {toolCallId = toolCallId} else table.clone(v3)

        if a2.title ~= nil then
            v5.title = a2.title
        end

        if a2.kind ~= nil then
            v5.kind = a2.kind
        end

        if a2.status ~= nil then
            v5.status = a2.status
        end

        if a2.rawInput ~= nil then
            v5.rawInput = a2.rawInput
        end

        if a2.rawOutput ~= nil then
            v5.rawOutput = a2.rawOutput
        end

        if a2.content ~= nil then
            v5.content = a2.content
        end

        local _meta = a2._meta and a2._meta._roblox
        local v6 = if typeof(_meta) ~= "table" then nil else _meta
        local turnId = if typeof(v6) ~= "table" then nil else v6.turnId
        local v7 = if typeof(turnId) ~= "number" then nil else if not (turnId > 0) then nil else turnId

        if v7 ~= nil then
            v5.turnId = v7
        end

        local _meta_2 = a2._meta and a2._meta._roblox
        local v8 = if typeof(_meta_2) ~= "table" then nil else _meta_2
        local referenceId = if typeof(v8) ~= "table" then nil else v8.referenceId
        v6 = if typeof(referenceId) ~= "string" then
            nil
        else
            if referenceId == "" then nil else referenceId

        if v6 ~= nil then
            v5.referenceId = v6
        end

        v8 = table.clone(a1.toolCalls)
        v8[toolCallId] = v5
        a1.toolCalls = v8

        if v4 then
            a1.toolCallCount = a1.toolCallCount + 1
        end

        if not v4 then
            v2 = nil

            for i, j in a1.activitySlots, v2 do
                if j.kind == "tool_call" and j.toolCallId == toolCallId then
                    if true then
                        a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
                        return
                    end

                    sequenceNumber = if a3 == nil then nil else a3.sequenceNumber
                    v1 = if typeof(sequenceNumber) ~= "number" then
                        nil
                    else
                        if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

                    if v1 == nil or v1 <= 0 then
                        return
                    end

                    v2 = table.clone(a1.activitySlots)
                    v2[v1] = {kind = "tool_call", toolCallId = toolCallId}
                    a1.activitySlots = v2
                    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)

                    return
                end
            end

            if false then
                a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
                return
            end
        end

        sequenceNumber = if a3 == nil then nil else a3.sequenceNumber
        v1 = if typeof(sequenceNumber) ~= "number" then
            nil
        else
            if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

        if v1 == nil or v1 <= 0 then
            return
        end

        v2 = table.clone(a1.activitySlots)
        v2[v1] = {kind = "tool_call", toolCallId = toolCallId}
        a1.activitySlots = v2
        a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
    end
end

local function applyToolCallContentChunk(a1, a2, a3) -- Line: 362; upvalues: buildActivityItems (val)
    local toolCallId = a2.toolCallId
    local content = a2.content

    if typeof(toolCallId) == "string" and toolCallId ~= "" and typeof(content) == "table" then
        local sequenceNumber, v1, v2, v3
        local v4 = a1.toolCalls[toolCallId]
        local v5 = v4 == nil
        local v6 = if v4 == nil then {toolCallId = toolCallId} else table.clone(v4)
        local content_2 = v6.content

        if content_2 == nil then
            v3 = {}
        else
            for i, j in content_2 do
                table.insert(
                    {},
                    j
                )
            end
        end

        table.insert(v3, content)

        v6.content = v3
        local v7 = table.clone(a1.toolCalls)
        v7[toolCallId] = v6
        a1.toolCalls = v7

        if v5 then
            a1.toolCallCount = a1.toolCallCount + 1
        end

        if not v5 then
            v2 = nil

            for k, n in a1.activitySlots, v2 do
                if n.kind == "tool_call" and n.toolCallId == toolCallId then
                    if true then
                        a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
                        return
                    end

                    sequenceNumber = if a3 == nil then nil else a3.sequenceNumber
                    v1 = if typeof(sequenceNumber) ~= "number" then
                        nil
                    else
                        if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

                    if v1 == nil or v1 <= 0 then
                        return
                    end

                    v2 = table.clone(a1.activitySlots)
                    v2[v1] = {kind = "tool_call", toolCallId = toolCallId}
                    a1.activitySlots = v2
                    a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)

                    return
                end
            end

            if false then
                a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
                return
            end
        end

        sequenceNumber = if a3 == nil then nil else a3.sequenceNumber
        v1 = if typeof(sequenceNumber) ~= "number" then
            nil
        else
            if not (sequenceNumber < 0) then sequenceNumber + 1 else nil

        if v1 == nil or v1 <= 0 then
            return
        end

        v2 = table.clone(a1.activitySlots)
        v2[v1] = {kind = "tool_call", toolCallId = toolCallId}
        a1.activitySlots = v2
        a1.activityItems = buildActivityItems(a1.activitySlots, a1.toolCalls)
    end
end

return {
    applySessionUpdate = function(a1, a2, a3)
        -- Line: 391
        -- upvalues: recordEventMeta (val), FFlagBuildExperienceThoughtStatus (val)
        -- upvalues: flushPendingAgentMessageToAssistant (val), flushPendingAgentMessageToActivity (val)
        -- upvalues: messageMapToText (val), appendPendingAgentMessage (val), applyToolCallUpdate (val)
        -- upvalues: applyToolCallContentChunk (val), buildActivityItems (val)
        local v1, v2
        local sessionUpdate = a2.sessionUpdate
        local v3 = table.clone(a1)

        recordEventMeta(v3, if a3 == nil then nil else a3.sequenceNumber, a2)

        if v3.status == "queued" then
            v3.status = "streaming"
        end

        if sessionUpdate ~= "agent_message_chunk" then
            if not FFlagBuildExperienceThoughtStatus or sessionUpdate ~= "agent_thought_chunk" then
                if sessionUpdate ~= "state_change" or a2.state ~= "idle" then
                    flushPendingAgentMessageToActivity(v3)
                else
                    flushPendingAgentMessageToAssistant(v3)
                end
            end
        end

        if sessionUpdate == "agent_message" then
            local messageId = a2.messageId
            v1 = if typeof(messageId) ~= "string" then
                nil
            else
                if messageId == "" then nil else messageId
            local content = a2.content

            if v1 ~= nil and typeof(content) == "table" then
                local assistantMessages = v3.assistantMessages
                local assistantMessageOrder = v3.assistantMessageOrder
                local v4 = table.clone(assistantMessages)
                local v5 = {}

                for i, j in content do
                    table.insert(v5, j)
                end

                v4[v1] = v5
                v2 = v4

                for k, n in assistantMessageOrder do
                    if n == v1 then
                        v3.assistantMessages = v2
                        v3.assistantMessageOrder = assistantMessageOrder
                        v3.assistantText = messageMapToText(v3.assistantMessages, v3.assistantMessageOrder)

                        return v3
                    end
                end

                v5 = {}

                for m, i5 in assistantMessageOrder do
                    table.insert(v5, i5)
                end

                table.insert(v5, v1)

                v3.assistantMessages = v2
                v3.assistantMessageOrder = v5
                v3.assistantText = messageMapToText(v3.assistantMessages, v3.assistantMessageOrder)

                return v3
            end

            return v3
        end

        if sessionUpdate == "agent_message_chunk" then
            local messageId_2 = a2.messageId
            v1 = if typeof(messageId_2) ~= "string" then
                nil
            else
                if messageId_2 == "" then nil else messageId_2
            local content_2 = a2.content

            if v1 ~= nil and typeof(content_2) == "table" then
                appendPendingAgentMessage(v3, v1, content_2, a3)
                return v3
            end

            return v3
        end

        if sessionUpdate == "tool_call_update" then
            applyToolCallUpdate(v3, a2, a3)
            return v3
        end

        if sessionUpdate == "tool_call_content_chunk" then
            applyToolCallContentChunk(v3, a2, a3)
            return v3
        end

        if sessionUpdate == "state_change" then
            if a2.state ~= "running" and a2.state ~= "requires_action" then
                if a2.state ~= "idle" then
                    return v3
                end

                local stop_reason = a2.stop_reason

                if typeof(stop_reason) ~= "string" then
                    v3.stopReason = "end_turn"
                else
                    v3.stopReason = stop_reason
                end

                v3.status = if v3.stopReason ~= "cancelled" then "succeeded" else "cancelled"
                v3.isDone = true

                return v3
            end

            v3.status = "streaming"

            return v3
        end

        if sessionUpdate ~= "agent_thought_chunk" then
            if sessionUpdate == "session_info_update" then
                v3.infoUpdate = {title = a2.title}
            end

            return v3
        end

        local content_3 = a2.content

        if FFlagBuildExperienceThoughtStatus
            and typeof(content_3) == "table"
            and typeof(content_3.text) == "string"
            and content_3.text ~= "" then
            local v6 = {}
            local messageId_3 = a2.messageId
            v6.messageId = if typeof(messageId_3) ~= "string" then
                nil
            else
                if messageId_3 == "" then nil else messageId_3
            v6.text = content_3.text
            v3.latestThought = v6
            v6 = {kind = "thought", text = content_3.text}
            local sequenceNumber_2 = if a3 == nil then nil else a3.sequenceNumber
            v2 = if typeof(sequenceNumber_2) ~= "number" then
                nil
            else
                if not (sequenceNumber_2 < 0) then sequenceNumber_2 + 1 else nil

            if v2 == nil or v2 <= 0 then
                return v3
            end

            local v7 = table.clone(v3.activitySlots)
            v7[v2] = v6
            v3.activitySlots = v7
            v3.activityItems = buildActivityItems(v3.activitySlots, v3.toolCalls)

            return v3
        end

        return v3
    end,
    createEmptyTurnState = function(a1, a2) -- Line: 19; types: a1: string
        return {
            status = "queued",
            assistantText = "",
            toolCallCount = 0,
            isDone = false,
            sessionId = a1,
            requestId = a2,
            assistantMessages = {},
            assistantMessageOrder = {},
            pendingAgentMessageContent = {},
            activitySlots = {},
            activityItems = {},
            toolCalls = {},
            eventMetaBySequenceId = {},
        }
    end,
    extractTurnId = function(a1) -- Line: 301
        local _meta = a1._meta and a1._meta._roblox
        local v1 = if typeof(_meta) ~= "table" then nil else _meta
        local turnId = if typeof(v1) ~= "table" then nil else v1.turnId

        if typeof(turnId) == "number" and turnId > 0 then
            return turnId
        end

        return nil
    end,
}