-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.createChatSessionTestFixtures
-- Decompile time: 13.58 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local types = require(script.Parent.Parent.types)

local function makeRequestHandle() -- Line: 24; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal({status = "pending"})
    return {
        state = v1,
        dispose = function() -- Line: 34
        end,
    },
        function(a1) -- Line: 26; upvalues: u4 (val); types: a1: userdata
            u4({status = "succeeded", result = a1})
        end,
        function(a1) -- Line: 29; upvalues: u4 (val); types: a1: string
            u4({status = "failed", error = a1})
        end
end

local function makeTurnHandle(a1) -- Line: 61; upvalues: Signals (val); types: a1: string
    local u11, u12 = Signals.createSignal({
        status = "queued",
        assistantText = "",
        toolCallCount = 0,
        isDone = false,
        sessionId = a1,
        assistantMessages = {},
        assistantMessageOrder = {},
        pendingAgentMessageContent = {},
        activitySlots = {},
        activityItems = {},
        toolCalls = {},
    })
    local v1, u17 = Signals.createSignal(false)
    local u18 = false
    local u19 = nil
    local u20 = {}
    local u21 = 0
    local u22 = {}
    local u23 = nil
    local u24 = nil
    local u25 = 0

    return {
        state = u11,
        getTurnId = function() -- Line: 114; upvalues: u19 (ref)
            return u19
        end,
        onNotification = function(a1) -- Line: 117; upvalues: u21 (ref), u20 (val)
            u21 = u21 + 1
            local u3 = u21
            u20[u3] = a1

            return function() -- Line: 121; upvalues: u20 (upval), u3 (val)
                u20[u3] = nil
            end
        end,
        getLatestProcessedSequenceNumber = function() -- Line: 125; upvalues: u23 (ref)
            return u23
        end,
        hasSequenceGap = function() -- Line: 128; upvalues: u25 (ref)
            return u25 > 0
        end,
        noteProcessedSequenceNumber = function(a1) -- Line: 93; upvalues: u22 (val), u23 (ref), u24 (ref), u25 (ref); types: a1: number
            if u22[a1] == true then
                return
            end

            u22[a1] = true

            if u23 == nil then
                u23 = a1
                u24 = a1

                return
            end

            if u23 < a1 then
                u25 = u25 + (a1 - u23 - 1)
                u23 = a1

                return
            end

            if not (a1 < u24) then
                u25 = u25 - 1
                return
            end

            u25 = u25 + (u24 - a1 - 1)
            u24 = a1
        end,
        isAccepted = v1,
        cancel = function() -- Line: 133; upvalues: u18 (ref), u11 (val), u12 (val)
            u18 = true
            local v1 = table.clone(u11(false))
            v1.status = "cancelled"
            v1.isDone = true

            u12(v1)
        end,
        wasCancelled = function() -- Line: 154; upvalues: u18 (ref)
            return u18
        end,
        setTurnId = function(a1) -- Line: 157; upvalues: u19 (ref); types: a1: number?
            u19 = a1
        end,
        setLatestProcessedSequenceNumber = function(a1) -- Line: 160; upvalues: u22 (val), u23 (ref), u24 (ref), u25 (ref); types: a1: number
            if u22[a1] == true then
                return
            end

            u22[a1] = true

            if u23 == nil then
                u23 = a1
                u24 = a1

                return
            end

            if u23 < a1 then
                u25 = u25 + (a1 - u23 - 1)
                u23 = a1

                return
            end

            if not (a1 < u24) then
                u25 = u25 - 1
                return
            end

            u25 = u25 + (u24 - a1 - 1)
            u24 = a1
        end,
        emitNotification = function() -- Line: 163; upvalues: u20 (val)
            for i, j in u20 do
                j()
            end
        end,
        markStreaming = function() -- Line: 168; upvalues: u11 (val), u12 (val)
            local v1 = table.clone(u11(false))
            v1.status = "streaming"

            u12(v1)
        end,
        markAccepted = function() -- Line: 173; upvalues: u17 (val)
            u17(true)
        end,
        fail = function() -- Line: 176; upvalues: u11 (val), u12 (val)
            local v1 = table.clone(u11(false))
            v1.status = "failed"
            v1.isDone = true

            u12(v1)
        end,
    },
        function(a1) -- Line: 142; upvalues: u11 (val), u12 (val)
            local v1

            if a1 == nil then
                v1 = table.clone(u11(false))
                v1.status = "succeeded"
                v1.isDone = true
            else
                v1 = a1
            end

            u12(v1)
        end
end

return {
    Types = types,
    makeRequestHandle = makeRequestHandle,
    makeImmediateSuccess = function(a1) -- Line: 39; upvalues: makeRequestHandle (val)
        local v1, v2 = makeRequestHandle()
        v2(a1)

        return v1
    end,
    makeImmediateFailure = function(a1) -- Line: 45; upvalues: makeRequestHandle (val); types: a1: string
        local v1, v2
        v1, _, v2 = makeRequestHandle()

        v2(a1)

        return v1
    end,
    makeImmediateFailureWithCode = function(a1, a2) -- Line: 51; upvalues: Signals (val); types: a1: string, a2: number
        return {
            state = Signals.createSignal({status = "failed", error = a1, errorCode = a2}),
            dispose = function() -- Line: 56
            end,
        }
    end,
    makeTurnHandle = makeTurnHandle,
    defaultDeps = function() -- Line: 185; upvalues: makeRequestHandle (val), makeTurnHandle (val)
        local u0 = {}
        local u1 = {}
        local u2 = {}
        local u3 = {}
        local u4 = {}
        local u5 = {}
        local u6 = {}
        local u7 = {}
        local u8 = {}
        local u9 = {}

        return {
            deps = {
                rpcTimeoutSeconds = 5,
                initialize = function(a1) -- Line: 211; upvalues: u0 (val), makeRequestHandle (upval)
                    table.insert(u0, #u0 + 1)

                    local v1, v2 = makeRequestHandle()
                    v2({protocolVersion = 2})

                    return v1
                end,
                sessionNew = function(a1) -- Line: 215; upvalues: u1 (val), makeRequestHandle (upval)
                    table.insert(u1, a1)

                    local v1, v2 = makeRequestHandle()
                    v2({sessionId = "cas-session-1"})

                    return v1
                end,
                sessionLoad = function(a1, a2) -- Line: 219; upvalues: u2 (val), u3 (val), makeRequestHandle (upval)
                    local v1, v2
                    table.insert(
                        u2,
                        {sessionId = a1, params = a2}
                    )

                    local v3 = u3[#u2] or {}

                    if v3.history == nil and v3.nextHistoryPageToken == nil then
                        local v4
                        v2, v4 = makeRequestHandle()

                        v4({history = v3})

                        return v2
                    end

                    v1, v2 = makeRequestHandle()
                    v2(v3)

                    return v1
                end,
                sessionPrompt = function(a1) -- Line: 227; upvalues: u4 (val), makeTurnHandle (upval), u8 (val), u9 (val)
                    table.insert(u4, a1)

                    local v1, v2 = makeTurnHandle(a1.sessionId)
                    table.insert(u8, v1)
                    table.insert(u9, v2)

                    return v1
                end,
                ingestSessionHistory = function(a1, a2, a3) -- Line: 234; upvalues: u5 (val), u6 (val), u7 (val), u8 (val)
                    local sequenceId, v1
                    table.insert(
                        u5,
                        {sessionId = a1, history = a2, afterSequenceId = a3}
                    )

                    local v2 = u6[#u5]

                    if v2 ~= nil then
                        return v2
                    end

                    local v3 = {}
                    local v4 = nil
                    local v5 = nil
                    local v6 = a3

                    for i, j in a2, v4, v5 do
                        sequenceId = j.sequenceId

                        if typeof(sequenceId) == "number" then
                            if v6 == nil or v6 < sequenceId then
                                if u7[sequenceId] ~= true then
                                    u7[sequenceId] = true
                                    table.insert(v3, sequenceId)
                                end

                                v1 = u8[#u8]

                                if v1 ~= nil and v1.noteProcessedSequenceNumber ~= nil then
                                    v1.noteProcessedSequenceNumber(sequenceId)
                                end
                            end
                        end
                    end

                    return v3
                end,
                submitToolResult = function(a1) -- Line: 260; upvalues: makeRequestHandle (upval)
                    local v1, v2 = makeRequestHandle()
                    v2(nil)

                    return v1
                end,
                getActiveTurnHandle = function(a1) -- Line: 263; upvalues: u8 (val)
                    return u8[#u8]
                end,
                onCasSessionIdChanged = function(a1) -- Line: 266
                end,
            },
            initializeCalls = u0,
            sessionNewCalls = u1,
            sessionLoadCalls = u2,
            sessionLoadResults = u3,
            sessionPromptCalls = u4,
            ingestSessionHistoryCalls = u5,
            ingestSessionHistoryResults = u6,
            turnHandles = u8,
            finishLastTurn = function(a1) -- Line: 280; upvalues: u9 (val)
                local v1 = u9[#u9]

                if v1 ~= nil then
                    v1(a1)
                end
            end,
        }
    end,
    awaitTurnHandle = function(a1, a2) -- Line: 289; types: a2: number?
        local v1 = os.clock() + (a2 or 3)

        while a1.getTurnHandle(false) == nil do
            if a1.getSetupError(false) ~= nil or v1 < os.clock() then
                break
            end

            task.wait()
        end
    end,
    waitFor = function(a1, a2) -- Line: 299; types: a1: function, a2: number?
        local v1 = os.clock() + (a2 or 3)

        while not a1() do
            if v1 < os.clock() then
                break
            end

            task.wait()
        end
    end,
}