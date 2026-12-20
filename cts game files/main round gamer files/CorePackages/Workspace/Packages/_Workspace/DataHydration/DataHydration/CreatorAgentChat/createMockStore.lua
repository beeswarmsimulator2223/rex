-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.createMockStore
-- Decompile time: 39.05 ms

local HttpService = game:GetService("HttpService")
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)

require(script.Parent.types)

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local createCreatorAgentChatStore = require(script.Parent.createCreatorAgentChatStore)
local FFlagBuildExperiencePromptQueue = require(script.Parent.FFlagBuildExperiencePromptQueue)

require(script.Parent.Queue.mockQueueServerTypes)

local function isoNow() -- Line: 92
    return DateTime.now():ToIsoDate()
end

local function jsonError(a1, a2, a3, a4)
    -- Line: 96
    -- upvalues: HttpService (val)
    -- types: a2: number, a3: string, a4: number
    return {
        statusCode = a4,
        responseBody = HttpService:JSONEncode({jsonrpc = "2.0", id = a1, error = {code = a2, message = a3}}),
    }
end

local function jsonOk(a1, a2) -- Line: 107; upvalues: HttpService (val)
    return {
        statusCode = 200,
        responseBody = HttpService:JSONEncode({jsonrpc = "2.0", id = a1, result = a2}),
    }
end

local function streamWords(a1) -- Line: 114; types: a1: string
    local v1 = {}
    local v2 = true

    for i in a1:gmatch("%S+") do
        if not v2 then
            table.insert(v1, " " .. i)
        else
            table.insert(v1, i)

            v2 = false
        end
    end

    return v1
end

local function httpStatusForCode(a1) -- Line: 129; upvalues: AcpProtocol (val); types: a1: number
    if a1 == AcpProtocol.ErrorCodes.NotFound then
        return 404
    end

    if a1 == AcpProtocol.ErrorCodes.Gone then
        return 410
    end

    if a1 == AcpProtocol.ErrorCodes.Conflict then
        return 409
    end

    if a1 == AcpProtocol.ErrorCodes.UpstreamUnavailable then
        return 502
    end

    if a1 == AcpProtocol.ErrorCodes.Unauthorized then
        return 401
    end

    if a1 == AcpProtocol.ErrorCodes.Forbidden then
        return 403
    end

    if a1 == AcpProtocol.ErrorCodes.InternalError then
        return 500
    end

    return 400
end

return function(a1)
    -- Line: 148
    -- upvalues: AcpProtocol (val), streamWords (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), jsonError (val), httpStatusForCode (val), jsonOk (val)
    -- upvalues: HttpService (val), createCreatorAgentChatStore (val)
    -- types: a1: table?
    local u76 = a1

    if not u76 then
        u76 = {}
    end

    local u71 = u76.chunkDelay or 0.04
    local u6 = {}
    local u35 = 0
    local u88 = {}
    local u117 = table.clone(
        u76.initialUnreadGames or {}
    )
    local u122 = table.clone(
        u76.initialUnreadPlaytests or {}
    )

    if u76.initialSessions then
        local sessionId, v1
        local v2 = nil
        local v3 = nil

        for i, j in u76.initialSessions, v2, v3 do
            u35 = u35 + 1
            sessionId = j.sessionId or ("mock_seed_%08d"):format(u35)
            v1 = DateTime.now():ToIsoDate()
            u6[sessionId] = {sessionId = sessionId, title = j.title, createdUtc = v1, updatedUtc = v1}
        end
    end

    local function newSessionId() -- Line: 174; upvalues: u35 (ref)
        u35 = u35 + 1
        return ("mock_%08d"):format(u35)
    end

    local u63 = nil

    local function emitNotification(a1, a2, a3)
        -- Line: 181
        -- upvalues: u63 (ref), AcpProtocol (upval)
        -- types: a1: string, a3: number
        u63.ingestFrame(
            {
                kind = "notification",
                notification = {
                    method = AcpProtocol.Notifications.SessionUpdate,
                    params = {sessionId = a1, update = a2},
                },
            },
            {sequenceNumber = a3}
        )
    end

    local function emitResponse(a1, a2) -- Line: 193; upvalues: u63 (ref); types: a2: table
        u63.ingestFrame({
            kind = "response",
            response = {jsonrpc = "2.0", id = a1, result = a2.result, error = a2.error},
        })
    end

    local function defaultResponder(a1) -- Line: 205; upvalues: streamWords (upval), u71 (val); types: a1: table
        local v1 = ("Sure! I'll work on \"%s\" for you."):format((a1.promptText:sub(1, 60)))

        for i, j in streamWords(v1) do
            a1.emitText(j)
            a1.sleep(u71)
        end

        a1.finish("end_turn")
    end

    local function stringResponder(a1) -- Line: 214; upvalues: streamWords (upval), u71 (val); types: a1: string
        return function(a1_2) -- Line: 215; upvalues: streamWords (upval), a1 (val), u71 (upval)
            for i, j in streamWords(a1) do
                a1_2.emitText(j)
                a1_2.sleep(u71)
            end

            a1_2.finish("end_turn")
        end
    end

    local function pickResponder()
        -- Line: 224
        -- upvalues: u76 (val), defaultResponder (val), streamWords (upval), u71 (val)
        local respond = u76.respond

        if respond == nil then
            return defaultResponder
        end

        if typeof(respond) == "string" then
            return function(a1) -- Line: 215; upvalues: streamWords (upval), respond (val), u71 (upval)
                for i, j in streamWords(respond) do
                    a1.emitText(j)
                    a1.sleep(u71)
                end

                a1.finish("end_turn")
            end
        end

        return respond
    end

    local u77 = 0
    local queue = if not FFlagBuildExperiencePromptQueue then nil else u76.queue

    local function runResponder(a1, a2, a3)
        -- Line: 240
        -- upvalues: u77 (ref), u88 (val), u76 (val), emitNotification (val), queue (val), emitResponse (val), u6 (val)
        -- upvalues: defaultResponder (val), streamWords (upval), u71 (val), AcpProtocol (upval)
        -- types: a2: string, a3: table
        u77 = u77 + 1
        local v1 = tostring(a1)
        local v2 = ("%*:user"):format(v1)
        local u17 = ("%*:assistant"):format(v1)
        local text_2 = ""

        for i, j in a3 do
            if j.type == "text" and typeof(j.text) == "string" then
                text_2 = if text_2 ~= "" then text_2 .. "\n" .. j.text else j.text
            end
        end

        local function emitSessionUpdate(a1)
            -- Line: 252
            -- upvalues: u88 (upval), a2 (val), u76 (upval), emitNotification (upval)
            local v1 = u88[a2] or 0
            u88[a2] = v1 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(a1, v1)
            end

            emitNotification(a2, a1, v1)
        end

        local u31 = false

        local function onTurnEnded(a1)
            -- Line: 264
            -- upvalues: u77 (upval), queue (upval), a2 (val)
            -- types: a1: boolean
            u77 = u77 - 1

            if queue == nil then
                return
            end

            if a1 then
                queue.serverPause("failed")
                return
            end

            queue.dispatchNext(a2)
        end

        local function finishTurn(a1)
            -- Line: 276
            -- upvalues: u31 (ref), u88 (upval), a2 (val), u76 (upval), emitNotification (upval), u77 (upval)
            -- upvalues: queue (upval)
            if u31 then
                return
            end

            u31 = true
            local v1 = {sessionUpdate = "state_change", state = "idle", stop_reason = a1 or "end_turn"}
            local v2 = u88[a2] or 0
            u88[a2] = v2 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v1, v2)
            end

            emitNotification(a2, v1, v2)

            v1 = a1 == "error"
            u77 = u77 - 1

            if queue == nil then
                return
            end

            if v1 then
                queue.serverPause("failed")
                return
            end

            queue.dispatchNext(a2)
        end

        local function failTurn(a1_2, a2)
            -- Line: 289
            -- upvalues: u31 (ref), emitResponse (upval), a1 (val), u77 (upval), queue (upval)
            -- types: a1_2: number, a2: string
            if u31 then
                return
            end

            u31 = true
            emitResponse(
                a1,
                {error = {code = a1_2, message = a2}}
            )

            u77 = u77 - 1

            if queue == nil then
                return
            end

            queue.serverPause("failed")
        end

        local v3 = {sessionUpdate = "state_change", state = "running"}
        local v4 = u88[a2] or 0
        u88[a2] = v4 + 1

        if u76.onSessionUpdate then
            u76.onSessionUpdate(v3, v4)
        end

        emitNotification(a2, v3, v4)

        v3 = {sessionUpdate = "user_message", messageId = v2, content = a3}
        v4 = u88[a2] or 0
        u88[a2] = v4 + 1

        if u76.onSessionUpdate then
            u76.onSessionUpdate(v3, v4)
        end

        emitNotification(a2, v3, v4)

        local u82 = {sessionId = a2, promptText = text_2, promptBlocks = a3, sleep = task.wait}

        function u82.emitText(a1)
            -- Line: 314
            -- upvalues: u17 (val), u88 (upval), a2 (val), u76 (upval), emitNotification (upval)
            local v1 = {
                sessionUpdate = "agent_message_chunk",
                messageId = u17,
                content = {type = "text", text = a1},
            }
            local v2 = u88[a2] or 0
            u88[a2] = v2 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v1, v2)
            end

            emitNotification(a2, v1, v2)
        end

        function u82.emitToolCall(a1)
            -- Line: 321
            -- upvalues: u88 (upval), a2 (val), u76 (upval), emitNotification (upval)
            local v1 = {
                sessionUpdate = "tool_call_update",
                toolCallId = a1.toolCallId,
                title = a1.title,
                kind = a1.kind,
                status = a1.status,
                rawInput = a1.rawInput,
            }
            local v2 = u88[a2] or 0
            u88[a2] = v2 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v1, v2)
            end

            emitNotification(a2, v1, v2)
        end

        function u82.updateToolCall(a1, a2_2)
            -- Line: 331
            -- upvalues: u88 (upval), a2 (val), u76 (upval), emitNotification (upval)
            local v1 = {
                sessionUpdate = "tool_call_update",
                toolCallId = a1,
                status = a2_2.status,
                rawOutput = a2_2.rawOutput,
                content = a2_2.content,
            }
            local v2 = u88[a2] or 0
            u88[a2] = v2 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v1, v2)
            end

            emitNotification(a2, v1, v2)
        end

        function u82.setTitle(a1)
            -- Line: 340
            -- upvalues: u6 (upval), a2 (val), u88 (upval), u76 (upval), emitNotification (upval)
            local v1 = u6[a2]

            if v1 then
                v1.title = a1
                v1.updatedUtc = DateTime.now():ToIsoDate()
            end

            local v2 = {sessionUpdate = "session_info_update", title = a1}
            local v3 = u88[a2] or 0
            u88[a2] = v3 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v2, v3)
            end

            emitNotification(a2, v2, v3)
        end

        function u82.finish(a1)
            -- Line: 348
            -- upvalues: u31 (ref), u88 (upval), a2 (val), u76 (upval), emitNotification (upval), u77 (upval)
            -- upvalues: queue (upval)
            if u31 then
                return
            end

            u31 = true
            local v1 = {sessionUpdate = "state_change", state = "idle", stop_reason = a1 or "end_turn"}
            local v2 = u88[a2] or 0
            u88[a2] = v2 + 1

            if u76.onSessionUpdate then
                u76.onSessionUpdate(v1, v2)
            end

            emitNotification(a2, v1, v2)

            v1 = a1 == "error"
            u77 = u77 - 1

            if queue == nil then
                return
            end

            if v1 then
                queue.serverPause("failed")
                return
            end

            queue.dispatchNext(a2)
        end

        function u82.fail(a1, a2) -- Line: 351; upvalues: failTurn (val)
            failTurn(a1, a2)
        end

        task.spawn(function()
            -- Line: 356
            -- upvalues: u76 (upval), defaultResponder (upval), streamWords (upval), u71 (upval), u82 (val)
            -- upvalues: failTurn (val), AcpProtocol (upval), u31 (ref), u88 (upval), a2 (val), emitNotification (upval)
            -- upvalues: u77 (upval), queue (upval)
            local success, err = pcall(function()
                -- Line: 358
                -- upvalues: u76 (upval), defaultResponder (upval), streamWords (upval), u71 (upval), u82 (upval)
                local respond = u76.respond
                ;(if respond ~= nil then if typeof(respond) ~= "string" then respond else function(a1) -- Line: 215; upvalues: streamWords (upval), respond (val), u71 (upval)
                    for i, j in streamWords(respond) do
                        a1.emitText(j)
                        a1.sleep(u71)
                    end

                    a1.finish("end_turn")
                end else defaultResponder)(u82)

                return nil
            end)

            if not success then
                failTurn(AcpProtocol.ErrorCodes.InternalError, "Mock responder errored: " .. tostring(err))
                return
            end

            if not u31 then
                if u31 then
                    return
                end

                u31 = true
                local v1 = {sessionUpdate = "state_change", state = "idle", stop_reason = "end_turn"}
                local v2 = u88[a2] or 0
                u88[a2] = v2 + 1

                if u76.onSessionUpdate then
                    u76.onSessionUpdate(v1, v2)
                end

                emitNotification(a2, v1, v2)

                u77 = u77 - 1

                if queue == nil then
                    return
                end

                queue.dispatchNext(a2)
            end
        end)
    end

    local function startServerSentTurn(a1, a2, a3)
        -- Line: 371
        -- upvalues: u6 (val), runResponder (val)
        -- types: a1: string, a3: string
        local v1 = {}

        if a2.text ~= nil and a2.text ~= "" then
            table.insert(
                v1,
                {type = "text", text = a2.text}
            )
        end

        if a2.resources ~= nil then
            for i, j in a2.resources do
                table.insert(v1, j)
            end
        end

        if a2.images ~= nil then
            for k, n in a2.images do
                table.insert(
                    v1,
                    {type = "image", uri = n.uri}
                )
            end
        end

        local v2 = u6[a1]

        if v2 ~= nil then
            v2.updatedUtc = DateTime.now():ToIsoDate()
        end

        runResponder(a3, a1, v1)
    end

    if queue ~= nil then
        queue.setServerDispatch({
            isIdle = function(a1) -- Line: 394; upvalues: u77 (ref); types: a1: string
                return u77 == 0
            end,
            start = function(a1, a2, a3) -- Line: 397; upvalues: startServerSentTurn (val); types: a1: string, a3: string
                startServerSentTurn(a1, a2, a3)
            end,
        })
    end

    local function findSession(a1) -- Line: 403; upvalues: u6 (val), AcpProtocol (upval); types: a1: string
        local v1 = u6[a1]

        if v1 ~= nil and v1.closedUtc == nil then
            return v1, nil
        end

        return nil, {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
    end

    local function sessionListEntry(a1) -- Line: 411; types: a1: table
        local v1 = {sessionId = a1.sessionId, title = a1.title, updatedAt = a1.updatedUtc}

        if a1.project ~= nil then
            v1._meta = {_roblox = {universeId = a1.project.universeId}}
        end

        return v1
    end

    local function unreadPage(a1, a2, a3) -- Line: 429; types: a1: table, a2: string?, a3: number
        local v1 = a2 and tonumber(a2) or 0
        local v2 = {}

        for i = v1 + 1, (math.min(v1 + a3, #a1)) do
            table.insert(v2, a1[i])
        end

        local v3 = v1 + #v2
        local v4 = v2

        if v3 < #a1 then
            return v4, (tostring(v3))
        end

        return v4, nil
    end

    local u107 = {}

    u107[AcpProtocol.Methods.UnreadSummary] = function() -- Line: 444; upvalues: u117 (val), u122 (val), u76 (val)
        return {
            hasUnreadGames = #u117 > 0,
            hasUnreadPlaytests = #u122 > 0,
            reasonsVersion = if not u76.supportsUnreadReasons then nil else 1,
        }, nil
    end

    u107[AcpProtocol.Methods.UnreadList] = function(a1)
        -- Line: 452
        -- upvalues: unreadPage (val), u117 (val), u122 (val)
        local v1 = math.clamp(a1.limit or 20, 1, 100)
        local v2, v3 = unreadPage(if a1.kind ~= "game" then u122 else u117, a1.cursor, v1)

        return {entries = v2, nextCursor = v3}, nil
    end

    u107[AcpProtocol.Methods.UnreadAck] = function(a1) -- Line: 458; upvalues: u117 (val), u122 (val), u76 (val)
        local reasons, v1, v2, v3

        for i, j in if a1.kind ~= "game" then u122 else u117 do
            if j.universeId == a1.universeId then
                if u76.supportsUnreadReasons and a1.kind == "game" and a1.event ~= nil then
                    reasons = j.reasons or {"activity"}
                    v2 = {}
                    v3 = reasons

                    for k, n in v3 do
                        if n == "content_rating" then
                            table.insert(v2, n)
                        end
                    end

                    if #v2 > 0 then
                        v3 = {universeId = j.universeId, reasons = v2}
                        v1[i] = v3

                        return {stillUnread = true, cleared = #v2 < #reasons, reasons = v2}, nil
                    end
                end

                table.remove(v1, i)

                return {cleared = true}, nil
            end
        end

        return {cleared = false}, nil
    end

    u107[AcpProtocol.Methods.Initialize] = function() -- Line: 483; upvalues: AcpProtocol (upval)
        return {
            protocolVersion = AcpProtocol.ProtocolVersion,
            capabilities = {
                session = {
                    load = {},
                    prompt = {image = true, audio = false, embeddedContext = true},
                    mcp = {http = {}},
                },
                _meta = {_roblox = {localToolExecution = true}},
            },
            agentInfo = {name = "mock-my-stats-service", version = "0.0.1-mock"},
        }, nil
    end

    u107[AcpProtocol.Methods.SessionNew] = function(a1)
        -- Line: 498
        -- upvalues: AcpProtocol (upval), u35 (ref), u6 (val), FFlagBuildExperiencePromptQueue (upval), u76 (val)
        -- upvalues: FFlagDataHydrationAccountReset (upval)
        local v1 = AcpProtocol.extractSessionNewProject(a1)

        if v1 == nil then
            return nil,
                {
                    message = "_meta._roblox universeId/placeId is required on session/new",
                    code = AcpProtocol.ErrorCodes.InvalidParams,
                }
        end

        u35 = u35 + 1
        local v2 = ("mock_%08d"):format(u35)
        local v3 = DateTime.now():ToIsoDate()
        u6[v2] = {sessionId = v2, createdUtc = v3, updatedUtc = v3, project = v1}
        local queueCapability = if not FFlagBuildExperiencePromptQueue then
            nil
        else
            if u76.queue == nil then nil else u76.queueCapability or {v = 1, dispatch = "server"}

        if FFlagDataHydrationAccountReset and u76.models ~= nil then
            return {
                sessionId = v2,
                _meta = {_roblox = {models = u76.models, queue = queueCapability}},
            }, nil
        end

        if queueCapability ~= nil then
            return {sessionId = v2, _meta = {_roblox = {queue = queueCapability}}}, nil
        end

        return {sessionId = v2}, nil
    end

    u107[AcpProtocol.Methods.SessionList] = function(a1) -- Line: 528; upvalues: u6 (val), sessionListEntry (val)
        local v1 = {}

        for i, j in u6 do
            if j.closedUtc == nil then
                table.insert(v1, (sessionListEntry(j)))
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 535
                local v1 = a1.updatedAt or ""
                return (a2.updatedAt or "") < v1
            end
        )

        return {sessions = v1}, nil
    end

    u107[AcpProtocol.Methods.SessionFindByUniverse] = function(a1)
        -- Line: 540
        -- upvalues: AcpProtocol (upval), u6 (val), sessionListEntry (val)
        if typeof(a1.universeId) == "number" and a1.universeId ~= 0 then
            local v1 = {}

            for i, j in u6 do
                if j.closedUtc == nil
                    and j.project ~= nil
                    and j.project.universeId == a1.universeId then
                    table.insert(v1, (sessionListEntry(j)))
                end
            end

            table.sort(
                v1,
                function(a1, a2) -- Line: 558
                    local v1 = a1.updatedAt or ""
                    return (a2.updatedAt or "") < v1
                end
            )

            return {sessions = v1}, nil
        end

        return nil, {message = "universeId is required", code = AcpProtocol.ErrorCodes.InvalidParams}
    end

    u107[AcpProtocol.Methods.SessionLoad] = function(a1)
        -- Line: 563
        -- upvalues: u6 (val), AcpProtocol (upval), FFlagDataHydrationAccountReset (upval), u76 (val)
        -- upvalues: FFlagBuildExperiencePromptQueue (upval)
        local v1, v2
        local v3 = u6[a1.sessionId]

        if v3 == nil then
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        elseif v3.closedUtc == nil then
            v1 = v3
            v2 = nil
        else
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        end

        if v2 then
            return nil, v2
        end

        local v4 = {}
        v3 = {}
        local v5 = {models = if not FFlagDataHydrationAccountReset then nil else u76.models}
        v5.queue = if not FFlagBuildExperiencePromptQueue then
            nil
        else
            if u76.queue == nil then
                nil
            else
                if a1.historyPageToken ~= nil then
                    nil
                else
                    u76.queueCapability or {v = 1, dispatch = "server"}
        v5.universeId = if v1.project == nil then nil else v1.project.universeId
        v3._roblox = v5
        v4._meta = v3

        return v4, nil
    end

    u107[AcpProtocol.Methods.QueueGet] = function(a1)
        -- Line: 585
        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u76 (val), AcpProtocol (upval), u6 (val)
        local queue

        if (if not FFlagBuildExperiencePromptQueue then nil else u76.queue) == nil then
            return nil, {message = "Method not found", code = AcpProtocol.ErrorCodes.MethodNotFound}
        end

        local v1 = u6[a1.sessionId]
        local v2 = if v1 == nil then
            {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        else
            if v1.closedUtc == nil then
                nil
            else
                {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}

        if v2 then
            return nil, v2
        end

        return queue.get(a1)
    end

    u107[AcpProtocol.Methods.QueueApply] = function(a1)
        -- Line: 596
        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u76 (val), AcpProtocol (upval), u6 (val)
        local queue

        if (if not FFlagBuildExperiencePromptQueue then nil else u76.queue) == nil then
            return nil, {message = "Method not found", code = AcpProtocol.ErrorCodes.MethodNotFound}
        end

        local v1 = u6[a1.sessionId]
        local v2 = if v1 == nil then
            {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        else
            if v1.closedUtc == nil then
                nil
            else
                {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}

        if v2 then
            return nil, v2
        end

        return queue.apply(a1)
    end

    u107[AcpProtocol.Methods.SessionReadTasks] = function(a1) -- Line: 607; upvalues: u6 (val), AcpProtocol (upval)
        local v1 = u6[a1.sessionId]
        local v2 = if v1 == nil then
            {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        else
            if v1.closedUtc == nil then
                nil
            else
                {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}

        if v2 then
            return nil, v2
        end

        return {tasks = {}}, nil
    end

    u107[AcpProtocol.Methods.SessionCancel] = function(a1)
        -- Line: 614
        -- upvalues: u6 (val), AcpProtocol (upval), queue (val), u77 (ref)
        local v1 = u6[a1.sessionId]
        local v2 = if v1 == nil then
            {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        else
            if v1.closedUtc == nil then
                nil
            else
                {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}

        if v2 then
            return nil, v2
        end

        if queue ~= nil and u77 > 0 then
            queue.serverPause("stopped")
        end

        return {}, nil
    end

    u107[AcpProtocol.Methods.SessionDelete] = function(a1) -- Line: 625; upvalues: u6 (val), AcpProtocol (upval)
        local v1 = u6[a1.sessionId]

        if v1 == nil then
            return nil, {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        end

        v1.closedUtc = DateTime.now():ToIsoDate()

        return {}, nil
    end

    u107[AcpProtocol.Methods.SessionUpdateInfo] = function(a1) -- Line: 633; upvalues: u6 (val), AcpProtocol (upval)
        local v1, v2
        local v3 = u6[a1.sessionId]

        if v3 == nil then
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        elseif v3.closedUtc == nil then
            v1 = v3
            v2 = nil
        else
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        end

        if v2 then
            return nil, v2
        end

        if a1.title ~= nil then
            v1.title = a1.title
            v1.updatedUtc = DateTime.now():ToIsoDate()
        end

        return {}, nil
    end

    u107[AcpProtocol.Methods.SessionSaveAndPublish] = function(a1) -- Line: 645
        return {status = "success", version = "1"}, nil
    end

    u107[AcpProtocol.Methods.AdCampaignEligibility] = function(a1) -- Line: 648; upvalues: AcpProtocol (upval)
        if typeof(a1.universeId) == "number" and not (a1.universeId <= 0) then
            return {
                schemaVersion = 2,
                userEligible = true,
                universeEligible = true,
                freeCreditsRemaining = 1,
                cardType = "promote_free",
                ineligibleReasons = {},
                offer = {displayAmountRobux = 0, durationDays = 3},
                offers = {
                    {
                        campaignOption = "feedback",
                        fundingType = "free",
                        durationDays = 3,
                        priceRobux = 500,
                    },
                    {
                        campaignOption = "plays",
                        fundingType = "paid",
                        durationDays = 7,
                        priceRobux = 2000,
                    },
                },
            }, nil
        end

        return nil, {message = "universeId is required", code = AcpProtocol.ErrorCodes.InvalidParams}
    end

    u107[AcpProtocol.Methods.AdCampaignCheckFunds] = function(a1) -- Line: 680; upvalues: AcpProtocol (upval)
        if a1.campaignOption ~= "feedback" and a1.campaignOption ~= "plays" then
            return nil,
                {
                    message = "campaignOption is required",
                    code = AcpProtocol.ErrorCodes.InvalidParams,
                }
        end

        return {canFund = true, fundingSource = "robux"}, nil
    end

    u107[AcpProtocol.Methods.AdCampaignCreate] = function(a1) -- Line: 689; upvalues: AcpProtocol (upval)
        if typeof(a1.universeId) == "number" and not (a1.universeId <= 0) then
            if typeof(a1.idempotencyKey) == "string" and a1.idempotencyKey ~= "" then
                return {
                    campaignId = "mock_campaign_0001",
                    status = "in_review",
                    toolCallId = a1.toolCallId,
                }, nil
            end

            return nil,
                {
                    message = "idempotencyKey is required",
                    code = AcpProtocol.ErrorCodes.InvalidParams,
                }
        end

        return nil, {message = "universeId is required", code = AcpProtocol.ErrorCodes.InvalidParams}
    end

    local function dispatch(a1)
        -- Line: 705
        -- upvalues: AcpProtocol (upval), u6 (val), jsonError (upval), httpStatusForCode (upval)
        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u76 (val), runResponder (val)
        -- upvalues: FFlagDataHydrationAccountReset (upval), jsonOk (upval), u107 (val)
        -- types: a1: table
        local queue, v1, v2, v3

        if a1.method ~= AcpProtocol.Methods.SessionPrompt then
            local err, success
            v1 = u107[a1.method]

            if v1 == nil then
                return (jsonError(a1.id, AcpProtocol.ErrorCodes.MethodNotFound, "Method not found: " .. a1.method, 404))
            end

            success, err, v3 = pcall(
                v1,
                a1.params or {}
            )

            if not success then
                return (jsonError(a1.id, AcpProtocol.ErrorCodes.InternalError, tostring(err), 500))
            end

            if v3 then
                return (jsonError(a1.id, v3.code, v3.message, (httpStatusForCode(v3.code))))
            end

            return (jsonOk(a1.id, err))
        end

        v3 = u6[a1.params.sessionId]

        if v3 == nil then
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        elseif v3.closedUtc == nil then
            v1 = v3
            v2 = nil
        else
            v1 = nil
            v2 = {message = "session not found", code = AcpProtocol.ErrorCodes.NotFound}
        end

        if v2 then
            return (jsonError(a1.id, v2.code, v2.message, (httpStatusForCode(v2.code))))
        end

        local _roblox = if (if not FFlagBuildExperiencePromptQueue then nil else u76.queue) == nil then
            nil
        else
            if typeof(a1.params._meta) ~= "table" then
                nil
            else
                a1.params._meta._roblox

        if queue ~= nil and typeof(_roblox) == "table" and _roblox.queue == "v1" then
            local queueClaim = _roblox.queueClaim
            local v4 = nil

            if typeof(queueClaim) ~= "table" then
                if queue.hasPending() then
                    v4 = "queue_nonempty"
                end
            elseif typeof(queueClaim.claimId) == "string" then
                v4 = queue.submitClaim(queueClaim.claimId)
            elseif queue.hasPending() then
                v4 = "queue_nonempty"
            end

            if v4 ~= nil then
                return (jsonError(a1.id, AcpProtocol.ErrorCodes.Conflict, ("queued prompt refused: %*"):format(v4), (httpStatusForCode(AcpProtocol.ErrorCodes.Conflict))))
            end
        end

        v1.updatedUtc = DateTime.now():ToIsoDate()
        runResponder(
            a1.id,
            a1.params.sessionId,
            a1.params.prompt or {}
        )

        if FFlagDataHydrationAccountReset then
            return {statusCode = 202, responseBody = ""}
        end

        return (jsonOk(
            a1.id,
            {}
        ))
    end

    u63 = (createCreatorAgentChatStore({
        baseUrl = "mock://my-stats/v2",
        network = {
            request = function(a1, a2) -- Line: 760; upvalues: HttpService (upval), dispatch (val)
                local v1 = HttpService:JSONDecode(a1.body or "{}")

                if typeof(v1) == "table"
                    and typeof(v1.result) == "table"
                    and v1.result.tool_name == "ask_tool" then
                    a2(
                        true,
                        {
                            statusCode = 200,
                            responseBody = "{\"jsonrpc\":\"2.0\",\"id\":1,\"result\":{}}",
                        }
                    )
                    return function() -- Line: 768
                    end
                end

                a2(true, (dispatch(v1)))

                return function() -- Line: 771
                end
            end,
        },
    }))

    return u63
end