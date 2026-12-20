-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.createCreatorAgentChatStore
-- Decompile time: 47.86 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local SignalsUtils = require(Parent.SignalsUtils)
local FFlagBuildAgentAdCampaignCard = require(script.Parent.FFlagBuildAgentAdCampaignCard)
local FFlagBuildExperiencePromptQueue = require(script.Parent.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceGameListLiveHeader = require(script.Parent.FFlagBuildExperienceGameListLiveHeader)
local FFlagBuildAgentAdCampaignToolCallStatusFallback = require(Parent.SharedFlags).FFlagBuildAgentAdCampaignToolCallStatusFallback
local decodeAdCampaignToolCallStatusResult = if not FFlagBuildAgentAdCampaignToolCallStatusFallback then
    nil
else
    require(script.Parent.decodeAdCampaignToolCallStatusResult)
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)
local classifyRequestFailure = require(script.Parent.classifyRequestFailure)
local historyIngest = require(script.Parent.CasStore.historyIngest)
local ingestFrameHandler = require(script.Parent.CasStore.ingestFrameHandler)
local sessionRegistry = require(script.Parent.CasStore.sessionRegistry)
local constants = require(script.Parent.ChatSession.constants)
local createTurnHandle = require(script.Parent.createTurnHandle)
local experimentOverride = require(script.Parent.experimentOverride)
local onTerminal = require(script.Parent.onTerminal)
local rpcDecoder = require(script.Parent.rpcDecoder)
local getFundingError = require(script.Parent.getFundingError)

require(script.Parent.types)

local withCsrfRetry = require(DataHydration.withCsrfRetry)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset
local FFlagBuildExperienceChatOpenId = SharedFlags.FFlagBuildExperienceChatOpenId
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary

local function validateModelTier(a1) -- Line: 57
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= "default" then
            v1 = a1 == "advanced"
        end
    end

    assert(v1, "invalid model tier")
end

local function getNoRtnConnectionState(a1) -- Line: 62
    return nil
end

local function noopSetRtnConnectionState(a1) -- Line: 66; types: a1: string?
end

local function normalizeNextPageToken(a1) -- Line: 68
    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return nil
end

local function appendSessionListEntries(a1, a2) -- Line: 75; types: a1: table, a2: table
    local sessionId, sessionId_2
    local v1 = {}
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        sessionId_2 = j.sessionId

        if typeof(sessionId_2) == "string" and sessionId_2 ~= "" then
            v1[sessionId_2] = true
        end

        table.insert(v2, j)
    end

    for k, n in a2 do
        sessionId = n.sessionId

        if typeof(sessionId) == "string" and sessionId ~= "" and not v1[sessionId] then
            v1[sessionId] = true
            table.insert(v2, n)
        end
    end

    return v2
end

local function normalizePrompt(a1) -- Line: 100
    if typeof(a1) == "string" then
        return {{type = "text", text = a1}}
    end

    return a1
end

local u123 = {}

function u123.debug() -- Line: 108
end

function u123.info() -- Line: 109
end

function u123.warning() -- Line: 110
end

function u123.error() -- Line: 111
end

return function(a1)
    -- Line: 114
    -- upvalues: withCsrfRetry (val), HttpClient (val), AcpProtocol (val), u123 (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), SignalsUtils (val), rpcDecoder (val)
    -- upvalues: FFlagBuildExperienceChatOpenId (val), Signals (val), onTerminal (val), appendSessionListEntries (val)
    -- upvalues: FFlagBuildExperiencePromptQueue (val), getNoRtnConnectionState (val), noopSetRtnConnectionState (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val), decodeAdCampaignToolCallStatusResult (val), createTurnHandle (val)
    -- upvalues: experimentOverride (val), FFlagBuildExperienceLibrary (val)
    -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (val), classifyRequestFailure (val), getFundingError (val)
    -- upvalues: historyIngest (val), FFlagBuildExperienceGameListLiveHeader (val), sessionRegistry (val)
    -- upvalues: constants (val), ingestFrameHandler (val), FFlagBuildAgentAdCampaignToolCallStatusFallback (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local network = u2.network

    if not network then
        network = withCsrfRetry(HttpClient.createRequestInternalNetwork())
    end

    local baseUrl = u2.baseUrl

    if not baseUrl then
        baseUrl = AcpProtocol.acpUrl()
    end

    local logger = u2.logger

    if not logger then
        logger = u123
    end

    local function authHeaders() -- Line: 121; upvalues: u2 (val)
        if u2.getAuthHeaders then
            return (u2.getAuthHeaders())
        end

        return {}
    end

    local u20 = 0

    local function nextId() -- Line: 126; upvalues: u2 (val), u20 (ref)
        if u2.generateRequestId then
            return u2.generateRequestId()
        end

        u20 = u20 + 1

        return u20
    end

    local function createActiveTurns() -- Line: 134
        return {activeBySession = {}, activeByRequestId = {}, publicBySession = {}, pendingCancels = {}}
    end

    local u24 = createActiveTurns()
    local u30 = if not FFlagDataHydrationAccountReset then
        function(a1) -- Line: 145; upvalues: u24 (val)
            return u24
        end
    else
        SignalsUtils.createSessionScopedSignal(createActiveTurns)

    local function requestIdKey(a1) -- Line: 149
        if a1 == nil then
            return nil
        end

        return (tostring(a1))
    end

    local function unregisterHandle(a1) -- Line: 153; upvalues: u30 (val)
        for i, j in u30(false).activeBySession do
            if j == a1 then
                u30(false).activeBySession[i] = nil
                u30(false).publicBySession[i] = nil
                break
            end
        end

        local requestId = a1.requestId
        local v1 = if requestId ~= nil then tostring(requestId) else nil

        if v1 and u30(false).activeByRequestId[v1] == a1 then
            u30(false).activeByRequestId[v1] = nil
        end
    end

    local function rpcCall(a1, a2, a3, a4)
        -- Line: 167
        -- upvalues: logger (val), HttpClient (upval), network (val), baseUrl (val), u2 (val), rpcDecoder (upval)
        -- types: a2: string, a4: function?
        logger:debug((("[CAS] -> %* id=%*"):format(a2, (tostring(a1)))))
        return HttpClient.createRequest({
            method = "POST",
            networkImpl = network,
            url = baseUrl,
            headers = if not u2.getAuthHeaders then {} else u2.getAuthHeaders(),
            body = {jsonrpc = "2.0", id = a1, method = a2, params = a3 or {}},
            analyticsKey = "cas." .. a2:gsub("/", "-"):lower(),
            decode = rpcDecoder(a4),
        })
    end

    local function rpcCallSync(a1, a2, a3)
        -- Line: 190
        -- upvalues: rpcCall (val), u2 (val), u20 (ref)
        -- types: a1: string, a3: function?
        local v1

        if not u2.generateRequestId then
            u20 = u20 + 1
            v1 = u20
        else
            v1 = u2.generateRequestId()
        end

        return rpcCall(v1, a1, a2, a3)
    end

    local function submitToolResult(a1)
        -- Line: 194
        -- upvalues: u2 (val), u20 (ref), AcpProtocol (upval), HttpClient (upval), network (val), baseUrl (val)
        -- upvalues: rpcDecoder (upval)
        local v1
        local v2 = false

        if typeof(a1.sessionId) == "string" then
            v2 = a1.sessionId ~= ""
        end

        assert(v2, "sessionId is required")

        v2 = false

        if typeof(a1.content) == "table" then
            v2 = typeof(a1.content.text) == "string"
        end

        assert(v2, "content.text is required")

        if a1.turnId ~= nil then
            v2 = false

            if typeof(a1.turnId) == "number" then
                v2 = 0 < a1.turnId
            end

            assert(v2, "turnId must be a positive number")
        end

        if a1.referenceId ~= nil then
            v2 = false

            if typeof(a1.referenceId) == "string" then
                v2 = a1.referenceId ~= ""
            end

            assert(v2, "referenceId must be a string")
        end

        if not u2.generateRequestId then
            u20 = u20 + 1
            v1 = u20
        else
            v1 = u2.generateRequestId()
        end

        v2 = {
            sessionId = a1.sessionId,
            tool_name = AcpProtocol.AskTool.Name,
            content = a1.content,
            isError = if a1.isError == nil then false else a1.isError,
        }

        if a1.turnId ~= nil then
            v2.turnId = a1.turnId
        end

        if a1.referenceId ~= nil then
            v2.referenceId = a1.referenceId
        end

        return (HttpClient.createRequest({
            method = "POST",
            analyticsKey = "cas.ask-tool-result",
            networkImpl = network,
            url = baseUrl,
            headers = if not u2.getAuthHeaders then {} else u2.getAuthHeaders(),
            body = {jsonrpc = "2.0", id = v1, result = v2},
            decode = rpcDecoder(),
        }))
    end

    local function initialize(a1) -- Line: 234; upvalues: rpcCallSync (val), AcpProtocol (upval)
        return rpcCallSync(
            AcpProtocol.Methods.Initialize,
            a1 or {protocolVersion = AcpProtocol.ProtocolVersion}
        )
    end

    local function sessionNew(a1)
        -- Line: 258
        -- upvalues: FFlagDataHydrationAccountReset (upval), rpcCallSync (val), AcpProtocol (upval)
        -- upvalues: FFlagBuildExperienceChatOpenId (upval)
        assert(a1 ~= nil, "sessionNew requires params")
        assert(typeof(a1.project) == "table", "sessionNew requires params.project")
        assert(typeof(a1.project.universeId) == "number", "sessionNew requires params.project.universeId")
        assert(typeof(a1.project.placeId) == "number", "sessionNew requires params.project.placeId")

        if FFlagDataHydrationAccountReset then
            local model = a1.model
            local v1 = true

            if model ~= nil then
                v1 = true

                if model ~= "default" then
                    v1 = model == "advanced"
                end
            end

            assert(v1, "invalid model tier")
        end

        return rpcCallSync(
            AcpProtocol.Methods.SessionNew,
            AcpProtocol.buildSessionNewWireParams({
                cwd = a1.cwd or "/",
                mcpServers = a1.mcpServers,
                project = a1.project,
                model = if not FFlagDataHydrationAccountReset then nil else a1.model,
                experiment = a1.experiment,
                application = a1.application,
                chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else a1.chatOpenId,
            })
        )
    end

    local u57, u58 = Signals.createSignal({})
    local u62, u63 = Signals.createSignal(nil)
    local pending, pending_2 = Signals.createSignal("pending")
    local v1, u73 = Signals.createSignal(nil)
    local u74 = nil
    local u75 = nil
    local u76 = 0
    local u79 = {getSessions = u57, getNextPageToken = u62, getStatus = pending, getLoadMoreStatus = v1}

    function u79.refresh()
        -- Line: 292
        -- upvalues: u74 (ref), u76 (ref), u75 (ref), pending_2 (val), u73 (val), AcpProtocol (upval), rpcCall (val)
        -- upvalues: u2 (val), u20 (ref), onTerminal (upval), u58 (val), u63 (val)
        local v1

        if u74 ~= nil then
            if u74.state(false).status == "pending" then
                return u74
            end

            u74 = nil
        end

        u76 = u76 + 1
        local u10 = u76
        u75 = nil

        pending_2("pending")
        u73(nil)

        local SessionList = AcpProtocol.Methods.SessionList

        if not u2.generateRequestId then
            u20 = u20 + 1
            v1 = u20
        else
            v1 = u2.generateRequestId()
        end

        local v2 = rpcCall(
            v1,
            SessionList,
            {},
            nil
        )
        u74 = v2

        onTerminal(
            v2.state,
            function(a1)
                -- Line: 309
                -- upvalues: u10 (val), u76 (upval), u74 (upval), u58 (upval), u63 (upval), pending_2 (upval)
                if u10 ~= u76 then
                    return
                end

                u74 = nil
                local sessions = a1.sessions or {}
                local nextPageToken = a1.nextPageToken
                local v1 = if typeof(nextPageToken) ~= "string" then
                    nil
                else
                    if nextPageToken == "" then nil else nextPageToken

                u58(sessions)
                u63(v1)
                pending_2("succeeded")
            end,
            function(a1) -- Line: 319; upvalues: u10 (val), u76 (upval), u74 (upval), pending_2 (upval)
                if u10 ~= u76 then
                    return
                end

                u74 = nil
                pending_2("failed")
            end
        )

        return v2
    end

    function u79.loadMore()
        -- Line: 329
        -- upvalues: u62 (val), u74 (ref), u75 (ref), pending (val), u76 (ref), u73 (val), AcpProtocol (upval)
        -- upvalues: rpcCall (val), u2 (val), u20 (ref), onTerminal (upval), appendSessionListEntries (upval), u57 (val)
        -- upvalues: u58 (val), u63 (val)
        local v1
        local v2 = u62(false)

        if v2 == nil or u74 ~= nil or u75 ~= nil or pending(false) ~= "succeeded" then
            return nil
        end

        local u12 = u76
        u73("pending")

        local SessionList = AcpProtocol.Methods.SessionList

        if not u2.generateRequestId then
            u20 = u20 + 1
            v1 = u20
        else
            v1 = u2.generateRequestId()
        end

        local v3 = rpcCall(
            v1,
            SessionList,
            {pageToken = v2} or {},
            nil
        )
        u75 = v3

        onTerminal(
            v3.state,
            function(a1)
                -- Line: 351
                -- upvalues: u12 (val), u76 (upval), u75 (upval), appendSessionListEntries (upval), u57 (upval)
                -- upvalues: u58 (upval), u63 (upval), u73 (upval)
                if u12 ~= u76 then
                    return
                end

                u75 = nil
                local sessions = a1.sessions or {}
                local nextPageToken = a1.nextPageToken
                local v1 = if typeof(nextPageToken) ~= "string" then
                    nil
                else
                    if nextPageToken == "" then nil else nextPageToken
                local v2 = appendSessionListEntries(u57(false), sessions)

                u58(v2)
                u63(v1)
                u73("succeeded")
            end,
            function(a1) -- Line: 362; upvalues: u12 (val), u76 (upval), u75 (upval), u73 (upval)
                if u12 ~= u76 then
                    return
                end

                u75 = nil
                u73("failed")
            end
        )

        return v3
    end

    local function sessionLoad(a1, a2)
        -- Line: 389
        -- upvalues: rpcCallSync (val), AcpProtocol (upval)
        -- types: a1: string, a2: table?
        local v1 = false

        if typeof(a1) == "string" then
            v1 = a1 ~= ""
        end

        assert(v1, "sessionId is required")

        local SessionLoad = AcpProtocol.Methods.SessionLoad
        local v2 = {sessionId = a1}
        v2.cwd = a2 and a2.cwd or "/"
        v2.mcpServers = a2 and a2.mcpServers
        v2.historyPageToken = a2 and a2.historyPageToken

        return rpcCallSync(SessionLoad, v2)
    end

    local v2 = getNoRtnConnectionState
    local v3 = noopSetRtnConnectionState

    if FFlagBuildExperiencePromptQueue then
        local v4, v5 = Signals.createSignal(nil)
        v2 = v4
        v3 = v5
    end

    local function postSessionCancel(a1)
        -- Line: 432
        -- upvalues: rpcCallSync (val), AcpProtocol (upval)
        -- types: a1: string
        return rpcCallSync(
            AcpProtocol.Methods.SessionCancel,
            {sessionId = a1}
        )
    end

    local function sessionCancel(a1)
        -- Line: 436
        -- upvalues: u30 (val), FFlagDataHydrationAccountReset (upval), AcpProtocol (upval), rpcCall (val), u2 (val)
        -- upvalues: u20 (ref), onTerminal (upval), unregisterHandle (val)
        -- types: a1: string
        local v1
        local v2 = false

        if typeof(a1) == "string" then
            v2 = a1 ~= ""
        end

        assert(v2, "sessionId is required")

        local u13 = u30(false)
        local u16 = u13.activeBySession[a1]
        local v3 = u13.pendingCancels[a1]

        if FFlagDataHydrationAccountReset and v3 ~= nil and v3.turn == u16 then
            return v3.handle
        end

        local SessionCancel = AcpProtocol.Methods.SessionCancel

        if not u2.generateRequestId then
            u20 = u20 + 1
            v1 = u20
        else
            v1 = u2.generateRequestId()
        end

        local v4 = rpcCall(
            v1,
            SessionCancel,
            {sessionId = a1},
            nil
        )
        local u45 = {handle = v4, turn = u16}

        if FFlagDataHydrationAccountReset then
            u13.pendingCancels[a1] = u45
        end

        onTerminal(
            v4.state,
            function()
                -- Line: 455
                -- upvalues: u13 (val), a1 (val), u45 (val), FFlagDataHydrationAccountReset (upval), u16 (val)
                -- upvalues: u30 (upval), unregisterHandle (upval)
                if u13.pendingCancels[a1] == u45 then
                    u13.pendingCancels[a1] = nil
                end

                local v1 = if not FFlagDataHydrationAccountReset then
                    u30(false).activeBySession[a1]
                else
                    u16

                if v1 then
                    v1.markCancelled()
                    unregisterHandle(v1)
                end
            end,
            function() -- Line: 450; upvalues: u13 (val), a1 (val), u45 (val)
                if u13.pendingCancels[a1] == u45 then
                    u13.pendingCancels[a1] = nil
                end
            end
        )

        return v4
    end

    local function registerTurnHandle(a1, a2, a3, a4)
        -- Line: 543
        -- upvalues: u30 (val), createTurnHandle (upval), FFlagDataHydrationAccountReset (upval), sessionCancel (val)
        -- types: a1: string, a4: table?
        local u6 = u30(false)
        local v1, v2 = createTurnHandle(
            a1,
            a2,
            function()
                -- Line: 550
                -- upvalues: FFlagDataHydrationAccountReset (upval), u30 (upval), u6 (val), sessionCancel (upval)
                -- upvalues: a1 (val)
                if not FFlagDataHydrationAccountReset or (u30(false)) == u6 then
                    sessionCancel(a1)
                end
            end,
            a3,
            a4
        )
        u30(false).activeBySession[a1] = v2
        u30(false).publicBySession[a1] = v1

        if a2 ~= nil then
            u30(false).activeByRequestId[tostring(a2)] = v2
        end

        if FFlagDataHydrationAccountReset then
            function v1.isCurrentOwner() -- Line: 561; upvalues: u30 (upval), u6 (val)
                return (u30(false)) == u6
            end
        end

        return v1
    end

    local function sessionPrompt(a1)
        -- Line: 568
        -- upvalues: FFlagDataHydrationAccountReset (upval), u2 (val), u20 (ref), registerTurnHandle (val), u30 (val)
        -- upvalues: AcpProtocol (upval), experimentOverride (upval), rpcCall (val), FFlagBuildExperienceLibrary (upval)
        -- upvalues: onTerminal (upval), FFlagBuildExperiencePromptFailureTelemetry (upval)
        -- upvalues: classifyRequestFailure (upval), getFundingError (upval), unregisterHandle (val)
        local v1
        local v2 = a1

        if v2 then
            v2 = false

            if typeof(a1.sessionId) == "string" then
                v2 = a1.sessionId ~= ""
            end
        end

        assert(v2, "sessionId is required")
        assert(a1.prompt, "prompt is required")

        if FFlagDataHydrationAccountReset then
            local model = a1.model
            v1 = true

            if model ~= nil then
                v1 = true

                if model ~= "default" then
                    v1 = model == "advanced"
                end
            end

            assert(v1, "invalid model tier")

            local _meta = a1._meta
                and a1._meta._roblox and a1._meta._roblox.model
            v1 = true

            if a1.model ~= nil then
                v1 = true

                if _meta ~= nil then
                    v1 = _meta == a1.model
                end
            end

            assert(v1, "conflicting model tiers")
        end

        local sessionId_2 = a1.sessionId

        if not u2.generateRequestId then
            u20 = u20 + 1
            v2 = u20
        else
            v2 = u2.generateRequestId()
        end

        v1 = registerTurnHandle(sessionId_2, v2, nil, nil)
        local u70 = u30(false).activeBySession[sessionId_2]
        local buildSessionPromptWireParams = AcpProtocol.buildSessionPromptWireParams
        local v3 = {sessionId = sessionId_2}
        local prompt_2 = a1.prompt
        v3.prompt = if typeof(prompt_2) ~= "string" then prompt_2 else {{type = "text", text = prompt_2}}
        v3.meta = a1._meta
        v3.model = if not FFlagDataHydrationAccountReset then nil else a1.model
        v3.experiment = if FFlagDataHydrationAccountReset then
            a1.experiment
        else
            if not experimentOverride.isEnabled() then nil else a1.experiment
        local v4 = buildSessionPromptWireParams(v3)
        local u117 = rpcCall(v2, AcpProtocol.Methods.SessionPrompt, v4)
        local markAccepted = if not FFlagBuildExperienceLibrary then nil else u70.markAccepted

        onTerminal(
            u117.state,
            markAccepted,
            function(a1, a2)
                -- Line: 595
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), classifyRequestFailure (upval)
                -- upvalues: u117 (val), u70 (val), FFlagDataHydrationAccountReset (upval), getFundingError (upval)
                -- upvalues: unregisterHandle (upval)
                local u9 = if not FFlagBuildExperiencePromptFailureTelemetry then
                    nil
                else
                    classifyRequestFailure(u117.state(false))
                task.defer(function()
                    -- Line: 599
                    -- upvalues: u70 (upval), FFlagDataHydrationAccountReset (upval), getFundingError (upval)
                    -- upvalues: u117 (upval), a1 (val), a2 (val), u9 (val), unregisterHandle (upval)
                    if u70.isDone() then
                        return
                    end

                    local v1 = nil
                    local v2 = nil

                    if FFlagDataHydrationAccountReset then
                        local v3, v4 = getFundingError(u117.state(false))
                        v1 = v3
                        v2 = v4
                    end

                    u70.fail(a1, a2, u9, v1, v2)

                    if u70.isDone() then
                        unregisterHandle(u70)
                    end
                end)
            end
        )

        return v1
    end

    local function getActiveTurnHandle(a1) -- Line: 634; upvalues: u30 (val); types: a1: string
        return u30(false).publicBySession[a1]
    end

    local function ingestSessionHistory(a1, a2, a3)
        -- Line: 638
        -- upvalues: historyIngest (upval), u30 (val), unregisterHandle (val)
        -- types: a1: string, a2: table, a3: number?
        return historyIngest.ingestSessionHistory(
            {
                getActiveTurnInternals = function(a1) -- Line: 644; upvalues: u30 (upval); types: a1: string
                    return u30(false).activeBySession[a1]
                end,
                onTurnDone = unregisterHandle,
            },
            a1,
            a2,
            a3
        )
    end

    local u123_2 = nil
    local u124 = nil

    if FFlagBuildExperienceGameListLiveHeader then
        local v6, v7 = Signals.createSignal(0)
        u123_2 = v6
        u124 = v7
    end

    local u158 = sessionRegistry.createSessionRegistry({
        onCasSessionRegistered = if not FFlagBuildExperienceGameListLiveHeader then
            nil
        else
            function() -- Line: 661; upvalues: u124 (ref), u123_2 (ref)
                task.defer(function() -- Line: 663; upvalues: u124 (upval), u123_2 (upval)
                    u124(u123_2(false) + 1)
                end)
            end,
        initialize = initialize,
        sessionNew = sessionNew,
        sessionLoad = sessionLoad,
        sessionPrompt = sessionPrompt,
        ingestSessionHistory = ingestSessionHistory,
        submitToolResult = submitToolResult,
        getActiveTurnHandle = getActiveTurnHandle,
        onCasSessionIdChanged = function(a1) -- Line: 675; types: a1: string?
        end,
        rpcTimeoutSeconds = constants.getRpcTimeoutSeconds(),
    })

    return {
        initialize = initialize,
        unreadSummary = function() -- Line: 238; upvalues: rpcCallSync (val), AcpProtocol (upval)
            return rpcCallSync(
                AcpProtocol.Methods.UnreadSummary,
                {}
            )
        end,
        unreadList = function(a1) -- Line: 242; upvalues: rpcCallSync (val), AcpProtocol (upval)
            local v1 = true

            if a1.kind ~= "game" then
                v1 = a1.kind == "playtest"
            end

            assert(v1, "kind must be game or playtest")

            return rpcCallSync(AcpProtocol.Methods.UnreadList, a1)
        end,
        unreadAck = function(a1) -- Line: 247; upvalues: rpcCallSync (val), AcpProtocol (upval)
            local v1 = true

            if a1.kind ~= "game" then
                v1 = a1.kind == "playtest"
            end

            assert(v1, "kind must be game or playtest")

            v1 = false

            if typeof(a1.universeId) == "string" then
                v1 = a1.universeId ~= ""
            end

            assert(v1, "universeId is required")

            return rpcCallSync(
                AcpProtocol.Methods.UnreadAck,
                {kind = a1.kind, universeId = a1.universeId, event = a1.event}
            )
        end,
        sessionNew = sessionNew,
        sessionList = function(a1) -- Line: 280; upvalues: rpcCallSync (val), AcpProtocol (upval)
            return rpcCallSync(
                AcpProtocol.Methods.SessionList,
                a1 or {}
            )
        end,
        getSessionListStore = function() -- Line: 701; upvalues: u79 (val)
            return u79
        end,
        sessionFindByUniverse = function(a1) -- Line: 381; upvalues: rpcCallSync (val), AcpProtocol (upval)
            assert(typeof(a1) == "table", "sessionFindByUniverse requires params")

            local v1 = false

            if typeof(a1.universeId) == "number" then
                v1 = a1.universeId ~= 0
            end

            assert(v1, "universeId is required")

            return rpcCallSync(AcpProtocol.Methods.SessionFindByUniverse, a1)
        end,
        sessionLoad = sessionLoad,
        sessionReadTasks = function(a1) -- Line: 402; upvalues: rpcCallSync (val), AcpProtocol (upval); types: a1: string
            local v1 = false

            if typeof(a1) == "string" then
                v1 = a1 ~= ""
            end

            assert(v1, "sessionId is required")

            return rpcCallSync(
                AcpProtocol.Methods.SessionReadTasks,
                {sessionId = a1}
            )
        end,
        queueGet = function(a1)
            -- Line: 409
            -- upvalues: FFlagBuildExperiencePromptQueue (upval), rpcCallSync (val), AcpProtocol (upval)
            assert(FFlagBuildExperiencePromptQueue, "the prompt queue is off")

            local v1 = false

            if typeof(a1) == "table" then
                v1 = typeof(a1.sessionId) == "string"
            end

            assert(v1, "sessionId is required")

            return rpcCallSync(AcpProtocol.Methods.QueueGet, a1)
        end,
        queueApply = function(a1)
            -- Line: 415
            -- upvalues: FFlagBuildExperiencePromptQueue (upval), rpcCallSync (val), AcpProtocol (upval)
            assert(FFlagBuildExperiencePromptQueue, "the prompt queue is off")

            local v1 = false

            if typeof(a1) == "table" then
                v1 = typeof(a1.sessionId) == "string"
            end

            assert(v1, "sessionId is required")

            v1 = false

            if typeof(a1.ops) == "table" then
                v1 = #a1.ops > 0
            end

            assert(v1, "ops is required")

            return rpcCallSync(AcpProtocol.Methods.QueueApply, a1)
        end,
        getRtnConnectionState = v2,
        noteRtnConnectionState = v3,
        sessionPrompt = sessionPrompt,
        submitToolResult = submitToolResult,
        sessionCancel = sessionCancel,
        sessionDelete = function(a1)
            -- Line: 468
            -- upvalues: AcpProtocol (upval), rpcCall (val), u2 (val), u20 (ref), onTerminal (upval), u30 (val)
            -- upvalues: unregisterHandle (val)
            -- types: a1: string
            local v1
            local v2 = false

            if typeof(a1) == "string" then
                v2 = a1 ~= ""
            end

            assert(v2, "sessionId is required")

            local SessionDelete = AcpProtocol.Methods.SessionDelete

            if not u2.generateRequestId then
                u20 = u20 + 1
                v1 = u20
            else
                v1 = u2.generateRequestId()
            end

            local v3 = rpcCall(
                v1,
                SessionDelete,
                {sessionId = a1},
                nil
            )
            onTerminal(
                v3.state,
                function()
                    -- Line: 471
                    -- upvalues: u30 (upval), a1 (val), AcpProtocol (upval), unregisterHandle (upval)
                    local v1 = u30(false).activeBySession[a1]

                    if v1 then
                        v1.fail("Session deleted before prompt response", AcpProtocol.ErrorCodes.Gone)
                        unregisterHandle(v1)
                    end
                end
            )

            return v3
        end,
        sessionUpdateInfo = function(a1, a2)
            -- Line: 481
            -- upvalues: rpcCallSync (val), AcpProtocol (upval)
            -- types: a1: string, a2: string?
            local v1 = false

            if typeof(a1) == "string" then
                v1 = a1 ~= ""
            end

            assert(v1, "sessionId is required")

            return rpcCallSync(
                AcpProtocol.Methods.SessionUpdateInfo,
                {sessionId = a1, title = a2}
            )
        end,
        sessionSaveAndPublish = function(a1) -- Line: 486; upvalues: rpcCallSync (val), AcpProtocol (upval)
            assert(typeof(a1) == "table", "sessionSaveAndPublish requires params")

            local v1 = false

            if typeof(a1.placeId) == "number" then
                v1 = 0 < a1.placeId
            end

            assert(v1, "placeId must be a positive number")

            v1 = true

            if a1.title ~= nil then
                v1 = typeof(a1.title) == "string"
            end

            assert(v1, "title must be a string")

            v1 = true

            if a1.description ~= nil then
                v1 = typeof(a1.description) == "string"
            end

            assert(v1, "description must be a string")

            return rpcCallSync(AcpProtocol.Methods.SessionSaveAndPublish, a1)
        end,
        adCampaignEligibility = function(a1) -- Line: 496; upvalues: rpcCallSync (val), AcpProtocol (upval)
            assert(typeof(a1) == "table", "adCampaignEligibility requires params")

            local v1 = false

            if typeof(a1.universeId) == "number" then
                v1 = 0 < a1.universeId
            end

            assert(v1, "universeId must be a positive number")

            return rpcCallSync(AcpProtocol.Methods.AdCampaignEligibility, a1, (require(script.Parent.decodeAdCampaignEligibilityResult)))
        end,
        adCampaignCheckFunds = function(a1) -- Line: 531; upvalues: rpcCallSync (val), AcpProtocol (upval)
            assert(typeof(a1) == "table", "adCampaignCheckFunds requires params")

            local v1 = true

            if a1.campaignOption ~= "feedback" then
                v1 = a1.campaignOption == "plays"
            end

            assert(v1, "campaignOption must be feedback or plays")

            return rpcCallSync(AcpProtocol.Methods.AdCampaignCheckFunds, a1, (require(script.Parent.decodeAdCampaignCheckFundsResult)))
        end,
        adCampaignCreate = function(a1)
            -- Line: 505
            -- upvalues: FFlagBuildAgentAdCampaignCard (upval), rpcCallSync (val), AcpProtocol (upval)
            assert(typeof(a1) == "table", "adCampaignCreate requires params")

            local v1 = false

            if typeof(a1.universeId) == "number" then
                v1 = 0 < a1.universeId
            end

            assert(v1, "universeId must be a positive number")

            v1 = false

            if typeof(a1.idempotencyKey) == "string" then
                v1 = a1.idempotencyKey ~= ""
            end

            assert(v1, "idempotencyKey is required")

            local decodeAdCampaignCreateResult = require(script.Parent.decodeAdCampaignCreateResult)

            if FFlagBuildAgentAdCampaignCard and a1.toolCallId ~= nil then
                local v2 = false

                if typeof(a1.toolCallId) == "string" then
                    v2 = a1.toolCallId ~= ""
                end

                assert(v2, "toolCallId is required")

                return rpcCallSync(
                    AcpProtocol.Methods.AdCampaignCreate,
                    a1,
                    function(a1_2) -- Line: 512; upvalues: decodeAdCampaignCreateResult (val), a1 (val)
                        local v1, v2 = decodeAdCampaignCreateResult(a1_2)

                        if v1 ~= nil
                            and v1.toolCallId ~= nil
                            and v1.toolCallId ~= a1.toolCallId then
                            return nil, "Ad campaign create response does not match the requested tool call"
                        end

                        return v1, v2
                    end
                )
            end

            return rpcCallSync(AcpProtocol.Methods.AdCampaignCreate, a1, decodeAdCampaignCreateResult)
        end,
        adCampaignToolCallStatus = if not FFlagBuildAgentAdCampaignToolCallStatusFallback then
            nil
        else
            function(a1)
                -- Line: 523
                -- upvalues: rpcCallSync (val), AcpProtocol (upval), decodeAdCampaignToolCallStatusResult (upval)
                assert(typeof(a1) == "table", "adCampaignToolCallStatus requires params")

                local v1 = false

                if typeof(a1.toolCallId) == "string" then
                    v1 = a1.toolCallId ~= ""
                end

                assert(v1, "toolCallId is required")

                return rpcCallSync(AcpProtocol.Methods.AdCampaignToolCallStatus, a1, decodeAdCampaignToolCallStatusResult)
            end,
        ingestSessionHistory = ingestSessionHistory,
        ingestFrame = function(a1, a2)
            -- Line: 679
            -- upvalues: ingestFrameHandler (upval), logger (val), u158 (val), u30 (val), unregisterHandle (val)
            ingestFrameHandler.ingestFrame(
                {
                    logger = logger,
                    getSessionByCasSessionId = u158.getSessionByCasSessionId,
                    getSessionForProject = u158.getSessionForProject,
                    getActiveTurnBySession = function(a1) -- Line: 684; upvalues: u30 (upval); types: a1: string
                        return u30(false).activeBySession[a1]
                    end,
                    getActiveTurnByRequestId = function(a1) -- Line: 687; upvalues: u30 (upval); types: a1: string
                        return u30(false).activeByRequestId[a1]
                    end,
                    onTurnDone = unregisterHandle,
                },
                a1,
                a2
            )
        end,
        resumeTurnFromHistory = function(a1, a2, a3)
            -- Line: 618
            -- upvalues: u30 (val), registerTurnHandle (val)
            -- types: a1: string, a3: table?
            local v1 = false

            if typeof(a1) == "string" then
                v1 = a1 ~= ""
            end

            assert(v1, "sessionId is required")

            if a2.isDone then
                return nil
            end

            local v2 = u30(false).publicBySession[a1]

            if v2 ~= nil then
                return v2
            end

            return (registerTurnHandle(a1, nil, a2, a3))
        end,
        getActiveTurnHandle = getActiveTurnHandle,
        getSessionForProject = u158.getSessionForProject,
        findChatSession = if not FFlagBuildExperienceGameListLiveHeader then
            nil
        else
            function(a1, a2) -- Line: 729; upvalues: u123_2 (ref), u158 (val); types: a1: string
                u123_2(a2)
                return u158.getSessionByCasSessionId(a1)
            end,
    }
end