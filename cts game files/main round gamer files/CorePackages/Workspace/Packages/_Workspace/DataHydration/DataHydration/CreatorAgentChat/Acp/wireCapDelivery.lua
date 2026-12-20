-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Acp.wireCapDelivery
-- Decompile time: 15.13 ms

local NotificationService = game:GetService("NotificationService")
local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local AcpProtocol = require(script.Parent.AcpProtocol)
local debug = require(script.Parent.Parent.debug)
local parseFrame = require(script.Parent.parseFrame)
local FFlagBuildExperiencePromptQueue = require(script.Parent.Parent.FFlagBuildExperiencePromptQueue)

require(script.Parent.Parent.types)

local u42 = nil
local u43 = 0
local u44 = nil
local u45 = 0

local function isConnectionState(a1) -- Line: 29
    local v1 = false

    if typeof(a1) == "EnumItem" then
        v1 = a1.EnumType == Enum.ConnectionState
    end

    return v1
end

local function previewString(a1) -- Line: 33; types: a1: string
    if #a1 <= 4000 then
        return a1
    end

    return (string.sub(a1, 1, 4000)) .. "…"
end

local function summarizeDetail(a1, a2) -- Line: 40
    if typeof(a1) == "string" then
        return {
            shape = "string",
            length = #a1,
            preview = if not (#a1 <= 4000) then (string.sub(a1, 1, 4000)) .. "…" else a1,
            detailType = a2,
        }
    end

    if typeof(a1) ~= "table" then
        return {shape = typeof(a1), value = tostring(a1), detailType = a2}
    end

    local v1 = {}

    for i in a1 do
        table.insert(v1, i)
    end

    table.sort(v1)

    return {shape = "table", keys = v1, detailType = a2}
end

local function extractRawFrame(a1) -- Line: 70
    local v1

    if typeof(a1) == "string" then
        return a1
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    for i, j in {"frame", "payload", "message", "data", "body"} do
        v1 = a1[j]

        if typeof(v1) == "string" and v1 ~= "" then
            return v1
        end
    end

    return nil
end

local function extractRtnSequenceNumber(a1) -- Line: 86
    if typeof(a1) ~= "table" then
        return nil
    end

    return a1.sequence_number
end

local function describeParsedFrame(a1) -- Line: 93
    if typeof(a1) ~= "table" then
        return {kind = "unknown"}
    end

    if a1.kind == "notification" and typeof(a1.notification) == "table" then
        local v1 = {kind = "notification", method = a1.notification.method}
        local params = a1.notification.params

        if typeof(params) == "table" then
            v1.sessionId = params.sessionId
            local update = params.update

            if typeof(update) == "table" then
                if typeof(update.sessionUpdate) == "string" then
                    v1.sessionUpdate = update.sessionUpdate
                end

                if update.sessionUpdate == "state_change" then
                    v1.state = update.state
                    v1.stopReason = update.stop_reason
                end
            end
        end

        return v1
    end

    if a1.kind == "response" and typeof(a1.response) == "table" then
        return {
            kind = "response",
            id = a1.response.id,
            hasError = typeof(a1.response.error) == "table",
        }
    end

    return {kind = a1.kind}
end

local function onCapConnectionState(a1, a2, a3, a4)
    -- Line: 129
    -- upvalues: FFlagBuildExperiencePromptQueue (val), debug (val), AcpProtocol (val)
    if FFlagBuildExperiencePromptQueue and a1.noteRtnConnectionState ~= nil then
        a1.noteRtnConnectionState(a2.Name)
    end

    debug.log(
        "info",
        "CAP RTN connection state",
        {
            namespace = AcpProtocol.CapRtnNamespace,
            connectionState = tostring(a2),
            sequenceNumber = a3,
            seqByNamespace = a4,
        }
    )
end

local function onSignalRConnectionState(a1, a2, a3) -- Line: 146; upvalues: AcpProtocol (val), debug (val)
    local v1 = if typeof(a3) ~= "table" then nil else a3[AcpProtocol.CapRtnNamespace]
    debug.log(
        "info",
        "SignalR connection state",
        {
            connectionState = tostring(a1),
            sequenceNumber = a2,
            capNamespace = AcpProtocol.CapRtnNamespace,
            capSequenceNumber = v1,
        }
    )
end

local function onCapEvent(a1, a2, a3)
    -- Line: 160
    -- upvalues: u45 (ref), debug (val), AcpProtocol (val), summarizeDetail (val), extractRawFrame (val)
    -- upvalues: parseFrame (val), describeParsedFrame (val)
    u45 = u45 + 1
    local u5 = u45

    debug.log(
        "info",
        "CAP RTN message received",
        {
            namespace = AcpProtocol.CapRtnNamespace,
            messageIndex = u5,
            sequenceNumber = if typeof(a2) == "table" then a2.sequence_number else nil,
            summary = summarizeDetail(a2, a3),
        }
    )

    local v1 = extractRawFrame(a2)

    if v1 == nil then
        debug.log(
            "warn",
            "CAP RTN message has no parseable frame field",
            {
                hint = "Expected string body or table key frame|payload|message|data|body",
                namespace = AcpProtocol.CapRtnNamespace,
                messageIndex = u5,
                summary = summarizeDetail(a2, a3),
            }
        )
        return
    end

    debug.log(
        "info",
        "CAP RTN raw frame",
        {
            namespace = AcpProtocol.CapRtnNamespace,
            messageIndex = u5,
            length = #v1,
            preview = if not (#v1 <= 4000) then (string.sub(v1, 1, 4000)) .. "…" else v1,
        }
    )

    local v2 = parseFrame(v1)

    if v2 == nil then
        debug.log(
            "warn",
            "CAP frame dropped (parseFrame returned nil)",
            {
                hint = "Expected JSON-RPC notification or response",
                messageIndex = u5,
                preview = if not (#v1 <= 4000) then (string.sub(v1, 1, 4000)) .. "…" else v1,
            }
        )
        return
    end

    local v3 = describeParsedFrame(v2)
    debug.log(
        "info",
        "CAP frame ingested",
        {messageIndex = u5, parsed = v3}
    )

    a1.ingestFrame(
        v2,
        {sequenceNumber = if typeof(a2) == "table" then a2.sequence_number else nil}
    )

    if v2.kind == "response" then
        debug.log(
            "info",
            "CAP response ingested",
            {messageIndex = u5, parsed = v3}
        )
        return
    end

    local sessionId = v3.sessionId

    local function logTurnSnapshot(a1_2)
        -- Line: 219
        -- upvalues: sessionId (val), a1 (val), debug (upval), u5 (val)
        -- types: a1_2: string
        if typeof(sessionId) ~= "string" then
            return
        end

        local v1 = a1.getActiveTurnHandle(sessionId)

        if v1 == nil then
            return
        end

        debug.log(
            "info",
            a1_2,
            {messageIndex = u5, turn = debug.formatTurnState(v1.state(false))}
        )
    end

    if v3.sessionUpdate == "agent_message_chunk" or v3.sessionUpdate == "state_change" then
        logTurnSnapshot((("CAP turn state after %*"):format(v3.sessionUpdate)))
    end
end

local function onNamespaceSignal(a1, a2, a3, a4) -- Line: 238; upvalues: onCapConnectionState (val), onCapEvent (val)
    local v1 = false

    if typeof(a2) == "EnumItem" then
        v1 = a2.EnumType == Enum.ConnectionState
    end

    if v1 then
        onCapConnectionState(a1, a2, a3, a4)
        return
    end

    onCapEvent(a1, a2, a3)
end

local function ensureReceiver() -- Line: 247; upvalues: u42 (ref), RealtimeDelivery (val), NotificationService (val)
    if u42 == nil then
        u42 = RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
    end
end

local function subscribeCapNamespace(a1)
    -- Line: 253
    -- upvalues: AcpProtocol (val), debug (val), u42 (ref), onCapConnectionState (val), onCapEvent (val)
    -- upvalues: onSignalRConnectionState (val)
    local CapRtnNamespace = AcpProtocol.CapRtnNamespace
    debug.log(
        "info",
        "listening on CAP RTN namespace (SignalR topic)",
        {
            via = "NotificationService.RobloxEventReceived + RobloxConnectionChanged",
            namespace = CapRtnNamespace,
        }
    )

    local u14 = u42:observeEvent(
        CapRtnNamespace,
        function(a1_2, a2, a3) -- Line: 260; upvalues: a1 (val), onCapConnectionState (upval), onCapEvent (upval)
            local v1 = a1
            local v2 = false

            if typeof(a1_2) == "EnumItem" then
                v2 = a1_2.EnumType == Enum.ConnectionState
            end

            if v2 then
                onCapConnectionState(v1, a1_2, a2, a3)
                return
            end

            onCapEvent(v1, a1_2, a2)
        end
    )
    local u20 = u42:observeEvent(
        "signalR",
        function(a1, a2, a3) -- Line: 266; upvalues: onSignalRConnectionState (upval)
            local v1 = false

            if typeof(a1) == "EnumItem" then
                v1 = a1.EnumType == Enum.ConnectionState
            end

            if v1 then
                onSignalRConnectionState(a1, a2, a3)
            end
        end
    )

    return function() -- Line: 273; upvalues: u14 (val), u20 (val)
        u14:Disconnect()
        u20:Disconnect()
    end
end

return function(a1)
    -- Line: 279
    -- upvalues: u42 (ref), RealtimeDelivery (val), NotificationService (val), u43 (ref), u44 (ref), u45 (ref)
    -- upvalues: subscribeCapNamespace (val), debug (val), AcpProtocol (val)
    if u42 == nil then
        u42 = RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
    end

    u43 = u43 + 1

    if u44 == nil then
        u45 = 0
        u44 = subscribeCapNamespace(a1)

        debug.log(
            "info",
            "CAP RTN listener active — waiting for SignalR posts",
            {namespace = AcpProtocol.CapRtnNamespace}
        )
    end

    return function()
        -- Line: 291
        -- upvalues: u43 (upval), u44 (upval), debug (upval), AcpProtocol (upval), u45 (upval)
        u43 = u43 - 1

        if u43 <= 0 and u44 then
            u44()

            u44 = nil
            u43 = 0

            debug.log(
                "info",
                "CAP RTN listener stopped",
                {namespace = AcpProtocol.CapRtnNamespace, framesReceivedCount = u45}
            )
        end
    end
end