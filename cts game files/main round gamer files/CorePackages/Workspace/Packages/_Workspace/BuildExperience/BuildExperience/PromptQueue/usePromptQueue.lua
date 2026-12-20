-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.usePromptQueue
-- Decompile time: 60.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local PromptQueueLog = require(script.Parent.PromptQueueLog)

require(script.Parent.PromptQueueSenderTypes)
require(script.Parent.PromptQueueTypes)
require(script.Parent.PromptQueueUiTypes)

local createServerQueuePersistence = require(script.Parent.createServerQueuePersistence)
local createServerQueueSendNow = require(script.Parent.createServerQueueSendNow)
local resolvePromptQueueUserId = require(script.Parent.resolvePromptQueueUserId)
local serverQueueItems = require(script.Parent.serverQueueItems)
local serverQueueStoreRegistry = require(script.Parent.serverQueueStoreRegistry)
local usePromptQueueComposerBridge = require(script.Parent.usePromptQueueComposerBridge)
local createServerQueueTelemetry = require(BuildExperience.Telemetry.createServerQueueTelemetry)
local FFlagBuildExperiencePromptQueueEdit = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueueEdit)
local FFlagBuildExperiencePromptQueueSteer = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueueSteer)
local serverQueueMode = CreatorAgentChat.ServerQueue.serverQueueMode
local u83 = {
    edit = "Couldn't edit. Try again.",
    send_now = "Couldn't send now. Try again.",
    resume = "Couldn't resume. Try again.",
}
local u86 = Signals.createSignal(nil)
local u89 = Signals.createSignal(nil)

local function defaultDelay(a1, a2) -- Line: 117; types: a1: number, a2: function
    local u5 = task.delay(a1, a2)
    return function() -- Line: 119; upvalues: u5 (val)
        pcall(task.cancel, u5)
    end
end

local function useExpiringFlag(a1, a2) -- Line: 126; upvalues: React (val); types: a1: number, a2: function
    local v1, u6 = React.useState(false)
    local u10 = React.useRef(0)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(true)

    React.useEffect(
        function() -- Line: 134; upvalues: u18 (val), u14 (val)
            u18.current = true
            return function() -- Line: 136; upvalues: u18 (upval), u14 (upval)
                u18.current = false

                if u14.current ~= nil then
                    u14.current()

                    u14.current = nil
                end
            end
        end,
        {}
    )

    local v2 = {a1, a2}

    return v1,
        (React.useCallback(
            function(a1_2)
                -- Line: 144
                -- upvalues: u10 (val), u14 (val), u18 (val), u6 (val), a2 (val), a1 (val)
                -- types: a1_2: boolean
                local v1 = u10
                v1.current = v1.current + 1
                local current = u10.current

                if u14.current ~= nil then
                    u14.current()

                    u14.current = nil
                end

                if not u18.current then
                    return
                end

                u6(a1_2)

                if a1_2 then
                    u14.current = a2(
                        a1,
                        function()
                            -- Line: 156
                            -- upvalues: u10 (upval), current (val), u18 (upval), u14 (upval), u6 (upval)
                            if u10.current == current and u18.current then
                                u14.current = nil
                                u6(false)
                            end
                        end
                    )
                end
            end,
            v2
        ))
end

local function trimMessage(a1) -- Line: 167; types: a1: string
    return (string.gsub(a1, "^%s*(.-)%s*$", "%1"))
end

local function defaultCreateStore(a1, a2)
    -- Line: 171
    -- upvalues: createServerQueuePersistence (val), CreatorAgentChat (val)
    -- types: a2: function
    return function(a1_2, a2_2)
        -- Line: 175
        -- upvalues: createServerQueuePersistence (upval), a2 (val), CreatorAgentChat (upval), a1 (val)
        -- types: a1_2: number, a2_2: string
        local v1 = createServerQueuePersistence({userId = a1_2, sessionId = a2_2, log = a2})
        local v2 = CreatorAgentChat.ServerQueue.createQueueTransport(
            a1,
            {application = "build-on-mobile", sessionId = a2_2}
        )

        return {
            store = CreatorAgentChat.ServerQueue.createServerQueueStore({transport = v2, persistence = v1, log = a2}),
            persistence = v1,
        }
    end
end

local function toRestoredItem(a1, a2) -- Line: 191; upvalues: serverQueueItems (val)
    local v1 = serverQueueItems.toQueueItem({
        id = a1.id,
        text = a1.text,
        resources = a1.resources,
        images = a1.images,
    })

    if a2 ~= nil then
        v1.images = if not (#a2.images > 0) then nil else a2.images
        v1.resourceAttachments = if not (#a2.resourceAttachments > 0) then
            nil
        else
            a2.resourceAttachments
    end

    return v1
end

return function(a1, a2)
    -- Line: 210
    -- upvalues: SignalsReact (val), serverQueueMode (val), React (val), resolvePromptQueueUserId (val)
    -- upvalues: PromptQueueLog (val), serverQueueStoreRegistry (val), CreatorAgentChat (val)
    -- upvalues: createServerQueueTelemetry (val), createServerQueuePersistence (val), u86 (val), defaultDelay (val)
    -- upvalues: u89 (val), usePromptQueueComposerBridge (val), createServerQueueSendNow (val), toRestoredItem (val)
    -- upvalues: serverQueueItems (val), useExpiringFlag (val), u83 (val), FFlagBuildExperiencePromptQueueEdit (val)
    -- upvalues: FFlagBuildExperiencePromptQueueSteer (val)
    -- types: a2: table
    local u304, u676
    SignalsReact.useSignalState(serverQueueMode.getUnavailableReason)

    local enabled = if a2.enabled == nil then
        serverQueueMode.isActive(a1.serverQueueCapability, false)
    else
        a2.enabled
    local promptQueueSender = a1.promptQueueSender
    local casSessionId = if not enabled then
        nil
    else
        if promptQueueSender == nil then nil else promptQueueSender.casSessionId

    if casSessionId == "" then
        casSessionId = nil
    end

    local useMemo = React.useMemo
    local v1 = {a2.userId}
    local u30 = useMemo(
        function() -- Line: 222; upvalues: a2 (val), resolvePromptQueueUserId (upval)
            return a2.userId or resolvePromptQueueUserId()
        end,
        v1
    )
    local log = a2.log

    if not log then
        log = PromptQueueLog.print
    end

    local registry = a2.registry

    if not registry then
        registry = serverQueueStoreRegistry.default
    end

    local useMemo_2 = React.useMemo
    local v2 = {enabled, a2.getRpcStore}
    local u50 = useMemo_2(
        function() -- Line: 228; upvalues: enabled (val), a2 (val), CreatorAgentChat (upval)
            if not enabled then
                return nil
            end

            if a2.getRpcStore ~= nil then
                return (a2.getRpcStore())
            end

            return (CreatorAgentChat.getCreatorAgentChatStore())
        end,
        v2
    )
    local useMemo_3 = React.useMemo
    local v3 = {a2.telemetry, a2.universeId, casSessionId}
    local v4 = useMemo_3(
        function() -- Line: 239; upvalues: a2 (val), createServerQueueTelemetry (upval), casSessionId (ref)
            return a2.telemetry
                or createServerQueueTelemetry({
                    universeId = a2.universeId,
                    conversationId = function() -- Line: 243; upvalues: casSessionId (upval)
                        return casSessionId
                    end,
                })
        end,
        v3
    )
    local u65 = React.useRef(v4)
    u65.current = v4
    local u69 = React.useRef(enabled)
    u69.current = enabled

    local function track(a1, a2) -- Line: 252; upvalues: u65 (val); types: a1: string, a2: table?
        u65.current.track(a1, a2)
    end

    local v5, u75 = React.useState(nil)
    local useEffect = React.useEffect
    local v6 = {registry, u30, casSessionId, u50, a2.createStore, log, u75}

    useEffect(
        function()
            -- Line: 260
            -- upvalues: casSessionId (ref), u50 (val), u75 (val), a2 (val), log (val)
            -- upvalues: createServerQueuePersistence (upval), CreatorAgentChat (upval), registry (val), u30 (val)
            -- upvalues: u65 (val), u69 (val)
            if casSessionId ~= nil and u50 ~= nil then
                local u2 = casSessionId
                local createStore = a2.createStore

                if not createStore then
                    local u5 = u50
                    local u6 = log

                    function createStore(a1, a2)
                        -- Line: 175
                        -- upvalues: createServerQueuePersistence (upval), u6 (val), CreatorAgentChat (upval), u5 (val)
                        -- types: a1: number, a2: string
                        local v1 = createServerQueuePersistence({userId = a1, sessionId = a2, log = u6})
                        local v2 = CreatorAgentChat.ServerQueue.createQueueTransport(
                            u5,
                            {application = "build-on-mobile", sessionId = a2}
                        )

                        return {
                            store = CreatorAgentChat.ServerQueue.createServerQueueStore({transport = v2, persistence = v1, log = u6}),
                            persistence = v1,
                        }
                    end
                end

                local v1 = u30
                local u15 = registry.acquire(
                    v1,
                    u2,
                    function() -- Line: 268; upvalues: createStore (val), u30 (upval), u2 (val)
                        local v1 = createStore(u30, u2)
                        return v1.store, v1
                    end
                )

                u75(u15)

                return function()
                    -- Line: 273
                    -- upvalues: u15 (val), u65 (upval), registry (upval), u75 (upval), u69 (upval)
                    local v1, v2

                    if u15.holders == 1 then
                        local v3 = u15.store.getState(false)

                        if 0 < v3.outboxCount or #v3.items > 0 then
                            v2 = {
                                count = tostring(#v3.items),
                                unsent = tostring(v3.outboxCount),
                            }
                            u65.current.track("abandoned", v2)
                        end
                    end

                    registry.release(u15)
                    u75(nil)

                    if v1 and not u69.current then
                        local outboxCount_2 = u15.store.getState(false).outboxCount

                        if outboxCount_2 > 0 then
                            v2 = {reason = "queue_off", unsent = tostring(outboxCount_2)}
                            u65.current.track("abandoned", v2)
                        end

                        u15.extra.persistence.save({})
                    end
                end
            end

            u75(nil)
        end,
        v6
    )

    local store = if v5 == nil then nil else v5.store
    React.useRef(store).current = store
    local u1070 = SignalsReact.useSignalState(if store == nil then u86 else store.getState)
    local u117 = React.useRef(promptQueueSender)
    u117.current = promptQueueSender
    local u128 = React.useRef(a1.isAssistantResponding)
    u128.current = a1.isAssistantResponding
    local u1084 = false

    if u1070 ~= nil then
        u1084 = true

        if not (#u1070.items > 0) then
            u1084 = true

            if u1070.inflight == nil then
                u1084 = 0 < u1070.outboxCount
            end
        end
    end

    local u145 = React.useRef(u1084)
    u145.current = u1084
    local appLifecycle = a2.appLifecycle

    if not appLifecycle then
        appLifecycle = game:GetService("AppLifecycleObserverService")
    end

    local v7, u159 = React.useState(true)
    local v8 = {store, appLifecycle}

    React.useEffect(
        function() -- Line: 316; upvalues: store (val), appLifecycle (val), u159 (val)
            if store == nil then
                return
            end

            local u6 = appLifecycle.OnHide:Connect(function() -- Line: 320; upvalues: u159 (upval)
                u159(false)
            end)
            local u12 = appLifecycle.OnUnhide:Connect(function() -- Line: 323; upvalues: u159 (upval), store (upval)
                u159(true)
                store.retryNow("unhide")
            end)

            store.retryNow("mount")

            return function() -- Line: 329; upvalues: u6 (val), u12 (val)
                u6:Disconnect()
                u12:Disconnect()
            end
        end,
        v8
    )

    local u175 = v7

    if u175 then
        u175 = a2.isVisible ~= false
    end

    local isAssistantResponding = a1.isAssistantResponding
    local v9 = {store, u175, isAssistantResponding}

    React.useEffect(
        function() -- Line: 337; upvalues: store (val), u175 (val), isAssistantResponding (val)
            if store == nil then
                return
            end

            store.setPollContext({visible = u175, turnRunning = isAssistantResponding})
        end,
        v9
    )

    local u193 = React.useRef(isAssistantResponding)
    local useEffect_4 = React.useEffect
    local v10 = {store, isAssistantResponding, a2.delay}

    useEffect_4(
        function()
            -- Line: 347
            -- upvalues: u193 (val), isAssistantResponding (val), store (val), u145 (val), a2 (val)
            -- upvalues: defaultDelay (upval)
            local u18 = nil

            if u193.current and not isAssistantResponding and store ~= nil then
                store.refresh("turn_end")

                if u145.current then
                    u18 = (a2.delay or defaultDelay)(
                        2,
                        function() -- Line: 352; upvalues: store (upval)
                            store.refresh("turn_end_follow_up")
                        end
                    )
                end
            end

            u193.current = isAssistantResponding

            return function() -- Line: 358; upvalues: u18 (ref)
                if u18 ~= nil then
                    u18()
                end
            end
        end,
        v10
    )

    local u208 = React.useRef(isAssistantResponding)
    local useEffect_5 = React.useEffect
    local v11 = {store, isAssistantResponding, a2.delay}

    useEffect_5(
        function()
            -- Line: 369
            -- upvalues: u208 (val), isAssistantResponding (val), store (val), u145 (val), a2 (val)
            -- upvalues: defaultDelay (upval)
            local u18 = nil

            if not u208.current and isAssistantResponding and store ~= nil and u145.current then
                store.refresh("turn_start")

                u18 = (a2.delay or defaultDelay)(
                    1.5,
                    function() -- Line: 373; upvalues: store (upval)
                        store.refresh("turn_start_follow_up")
                    end
                )
            end

            u208.current = isAssistantResponding

            return function() -- Line: 378; upvalues: u18 (ref)
                if u18 ~= nil then
                    u18()
                end
            end
        end,
        v11
    )

    local u230 = SignalsReact.useSignalState(if u50 == nil then u89 else if u50.getRtnConnectionState == nil then u89 else u50.getRtnConnectionState)
    local u234 = React.useRef(u230)
    local v12 = {store, u230}

    React.useEffect(
        function() -- Line: 392; upvalues: u234 (val), u230 (val), store (val), u117 (val)
            local current = u234.current
            u234.current = u230

            if store ~= nil and u230 == "Connected" and current ~= nil and current ~= "Connected" then
                store.retryNow("rtn_reconnect")

                local current_2 = u117.current

                if current_2 ~= nil and current_2.refreshHistory ~= nil then
                    current_2.refreshHistory()
                end
            end
        end,
        v12
    )

    local u253 = usePromptQueueComposerBridge(a1)
    local putBackInComposer = u253.putBackInComposer
    local u258 = React.useRef(nil)
    local useEffect_7 = React.useEffect
    local v13 = {store, casSessionId, a2.delay, log}

    useEffect_7(
        function()
            -- Line: 410
            -- upvalues: store (val), casSessionId (ref), createServerQueueSendNow (upval), u117 (val)
            -- upvalues: CreatorAgentChat (upval), u65 (val), a2 (val), log (val), u258 (val)
            if store ~= nil and casSessionId ~= nil then
                local u11 = createServerQueueSendNow({
                    store = store,
                    getSender = function() -- Line: 416; upvalues: u117 (upval)
                        return u117.current
                    end,
                    onQueueOff = function(a1) -- Line: 419; upvalues: CreatorAgentChat (upval), u65 (upval); types: a1: string
                        CreatorAgentChat.ServerQueue.serverQueueMode.markUnavailable((("claim_%*"):format(a1)))

                        local v1 = {reason = ("claim_%*"):format(a1)}
                        u65.current.track("unavailable", v1)
                    end,
                    delay = a2.delay,
                    emit = function(a1, a2) -- Line: 424; upvalues: u65 (upval); types: a1: string, a2: table
                        local v1 = string.lower((string.gsub(a1, "^QUEUE_", "")))
                        u65.current.track(v1, a2)
                    end,
                    log = log,
                })
                u258.current = u11

                return function() -- Line: 431; upvalues: u11 (val), u258 (upval)
                    u11.destroy()

                    if u258.current == u11 then
                        u258.current = nil
                    end
                end
            end
        end,
        v13
    )

    if u1070 == nil then
        u304 = 0
    else
        local v14 = #u1070.items
        u304 = v14 + (if u1070.inflight == nil then 0 else 1)
    end

    local u309 = React.useRef(u304)
    local u313 = React.useRef(false)
    local v15 = {u304, log}

    React.useEffect(
        function() -- Line: 447; upvalues: u309 (val), u304 (val), u313 (val), u117 (val), u128 (val), log (val)
            local current = u309.current
            u309.current = u304

            if current <= u304 then
                return
            end

            if u313.current then
                u313.current = false
                return
            end

            local current_2 = u117.current

            if current_2 ~= nil and current_2.refreshHistory ~= nil and not u128.current then
                log("[ServerQueue] the server took a prompt: reading the history")
                current_2.refreshHistory()
            end
        end,
        v15
    )

    v15 = {store, putBackInComposer, log}
    React.useEffect(
        function()
            -- Line: 466
            -- upvalues: store (val), toRestoredItem (upval), putBackInComposer (val), log (val), u65 (val)
            -- upvalues: CreatorAgentChat (upval)
            if store == nil then
                return
            end

            return store.subscribeEvents(function(a1)
                -- Line: 470
                -- upvalues: toRestoredItem (upval), putBackInComposer (upval), log (upval), u65 (upval)
                -- upvalues: CreatorAgentChat (upval)
                local v1

                if a1.kind == "rejected" and a1.item ~= nil then
                    local clientCopy = a1.clientCopy
                    local v2 = toRestoredItem(a1.item, clientCopy)

                    task.defer(
                        putBackInComposer,
                        {v2}
                    )

                    log((("[ServerQueue] restored_rejected outcome=%*"):format(a1.outcome or "unknown")))

                    local v3 = {rejected = a1.outcome or "unknown"}
                    u65.current.track("enqueued", v3)

                    return
                end

                if a1.kind == "disabled" then
                    CreatorAgentChat.ServerQueue.serverQueueMode.markUnavailable(a1.reason or "disabled")

                    v1 = {reason = a1.reason or "disabled"}
                    u65.current.track("unavailable", v1)

                    return
                end

                if a1.kind == "outbox_dropped" then
                    log((("[ServerQueue] outbox_dropped outcome=%*"):format(a1.outcome or "unknown")))

                    v1 = {outcome = a1.outcome or "unknown"}
                    u65.current.track("outbox_dropped", v1)
                end
            end)
        end,
        v15
    )

    local u349 = React.useRef(nil)
    local useCallback = React.useCallback
    local v16 = {store, u253.readPrompt, u253.clearComposer, log}
    local u360 = useCallback(
        function(a1)
            -- Line: 498
            -- upvalues: store (val), u253 (val), serverQueueItems (upval), log (val), u349 (val), u65 (val)
            -- types: a1: string
            if store == nil then
                return false
            end

            local v1 = u253.readPrompt(a1)

            if v1 == nil then
                return false
            end

            local v2 = store.getState(false)
            local paused = v2.paused

            if paused then
                paused = false

                if #v2.items == 0 then
                    paused = false

                    if v2.inflight == nil then
                        paused = v2.outboxCount == 0
                    end
                end
            end

            local v3, v4 = store.enqueue(serverQueueItems.toNewItem(v1.text, v1.images, v1.resourceAttachments))

            if not v3 then
                log((("[ServerQueue] queue_rejected reason=%*"):format(v4 or "unknown")))
                return false
            end

            u253.clearComposer()

            if paused then
                store.resume()
            end

            local current = u349.current
            u349.current = nil

            if current ~= nil and v4 ~= nil then
                store.move(v4, current.index)

                if current.resumeAfter then
                    store.resumeInOrder()
                end
            end

            u65.current.track(
                "enqueued",
                {pending = tostring(#(store.getState(false)).items)}
            )

            return true
        end,
        v16
    )
    local u364, u365 = React.useState(0)
    local useEffect_10 = React.useEffect
    local v17 = {store, a1.setQueueRefusalHandler}

    useEffect_10(
        function() -- Line: 544; upvalues: a1 (val), store (val), u365 (val)
            local setQueueRefusalHandler = a1.setQueueRefusalHandler

            if setQueueRefusalHandler ~= nil and store ~= nil then
                setQueueRefusalHandler(function() -- Line: 549; upvalues: store (upval), u365 (upval)
                    store.refresh("queue_nonempty")

                    u365(function(a1) -- Line: 551; types: a1: number
                        return a1 + 1
                    end)
                end)
                return function() -- Line: 555; upvalues: setQueueRefusalHandler (val)
                    setQueueRefusalHandler(nil)
                end
            end
        end,
        v17
    )

    local u378 = React.useRef(0)
    local useEffect_11 = React.useEffect
    local v18 = {u364, u360, a1.composerText}

    useEffect_11(
        function() -- Line: 560; upvalues: u364 (val), u378 (val), u360 (val), a1 (val)
            if u364 == u378.current then
                return
            end

            u378.current = u364
            u360((string.gsub(a1.composerText:getValue(), "^%s*(.-)%s*$", "%1")))
        end,
        v18
    )

    local canSendWhileResponding = a1.canSendWhileResponding
    local u391 = React.useRef(false)
    v18 = React.useCallback(
        function() -- Line: 571; upvalues: u391 (val)
            return u391.current
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v19 = {
        a1.composerText,
        a1.sendMessage,
        canSendWhileResponding,
        isAssistantResponding,
        u1084,
        u360,
    }
    local v20 = useCallback_3(
        function(a1_2)
            -- Line: 575
            -- upvalues: u391 (val), canSendWhileResponding (val), a1 (val), isAssistantResponding (val), u1084 (val)
            -- upvalues: u360 (val)
            -- types: a1_2: function?
            u391.current = false

            if canSendWhileResponding then
                return a1.sendMessage(a1_2)
            end

            if not isAssistantResponding and not u1084 then
                return a1.sendMessage(a1_2)
            end

            local v1 = u360((string.gsub(a1.composerText:getValue(), "^%s*(.-)%s*$", "%1")))
            u391.current = v1

            return v1
        end,
        v19
    )
    local useCallback_4 = React.useCallback
    local v21 = {u360, a1.composerText}
    local v22 = useCallback_4(
        function() -- Line: 599; upvalues: u360 (val), a1 (val)
            return u360((string.gsub(a1.composerText:getValue(), "^%s*(.-)%s*$", "%1")))
        end,
        v21
    )
    local v23 = {store}
    v19 = React.useCallback(
        function(a1) -- Line: 603; upvalues: store (val), u313 (val), u65 (val); types: a1: string
            if store ~= nil then
                u313.current = true
                store.remove(a1)

                u65.current.track(
                    "removed",
                    {}
                )
            end
        end,
        v23
    )
    local v24 = {store}
    v21 = React.useCallback(
        function(a1, a2) -- Line: 611; upvalues: store (val), u65 (val); types: a1: string, a2: number
            if store ~= nil then
                store.move(a1, a2)

                u65.current.track(
                    "reordered",
                    {}
                )
            end
        end,
        v24
    )
    local u440 = React.useRef(nil)
    local u444 = React.useRef(false)
    local v25, u455 = useExpiringFlag(4, a2.delay or defaultDelay)
    local u1192 = React.useRef(nil)
    local v26 = {u455}
    local u465 = React.useCallback(
        function(a1) -- Line: 627; upvalues: u1192 (val), u83 (upval), u455 (val); types: a1: string
            u1192.current = u83[a1]
            u455(true)
        end,
        v26
    )
    local u1197, u470 = React.useState(nil)
    local u474 = React.useRef(0)
    local u478 = React.useRef(nil)
    local u482 = React.useRef(true)

    React.useEffect(
        function() -- Line: 639; upvalues: u482 (val), u478 (val)
            u482.current = true
            return function() -- Line: 641; upvalues: u482 (upval), u478 (upval)
                u482.current = false

                if u478.current ~= nil then
                    u478.current()

                    u478.current = nil
                end
            end
        end,
        {}
    )

    local u492 = React.useCallback(
        function() -- Line: 649; upvalues: u474 (val), u478 (val), u482 (val), u470 (val)
            u474.current = u474.current + 1

            if u478.current ~= nil then
                u478.current()

                u478.current = nil
            end

            if u482.current then
                u470(nil)
            end
        end,
        {}
    )
    local useCallback_9 = React.useCallback
    local v27 = {u492, u465, a2.delay}
    local u505 = useCallback_9(
        function(a1, a2_2)
            -- Line: 659
            -- upvalues: u474 (val), u478 (val), u470 (val), a2 (val), defaultDelay (upval), u258 (val), u440 (val)
            -- upvalues: u465 (val), u492 (val)
            -- types: a1: string, a2_2: string?
            local arm
            local v1 = u474
            v1.current = v1.current + 1
            local current = u474.current

            if u478.current ~= nil then
                u478.current()
            end

            u470({kind = a1, itemId = a2_2})

            function arm()
                -- Line: 666
                -- upvalues: u478 (upval), a2 (upval), defaultDelay (upval), u474 (upval), current (val), u258 (upval)
                -- upvalues: a1 (val), arm (val), u440 (upval), u465 (upval), u492 (upval)
                u478.current = (a2.delay or defaultDelay)(
                    15,
                    function()
                        -- Line: 667
                        -- upvalues: u474 (upval), current (upval), u258 (upval), a1 (upval), arm (upval), u440 (upval)
                        -- upvalues: u465 (upval), u492 (upval)
                        if u474.current ~= current then
                            return
                        end

                        local current_2 = u258.current

                        if a1 == "send_now" and current_2 ~= nil and current_2.isInFlight() then
                            arm()
                            return
                        end

                        if a1 == "send_now" then
                            u440.current = nil
                        end

                        u465(a1)
                        u492()
                    end
                )
            end

            u478.current = (a2.delay or defaultDelay)(
                15,
                function()
                    -- Line: 667
                    -- upvalues: u474 (upval), current (val), u258 (upval), a1 (val), arm (val), u440 (upval)
                    -- upvalues: u465 (upval), u492 (upval)
                    if u474.current ~= current then
                        return
                    end

                    local current_2 = u258.current

                    if a1 == "send_now" and current_2 ~= nil and current_2.isInFlight() then
                        arm()
                        return
                    end

                    if a1 == "send_now" then
                        u440.current = nil
                    end

                    u465(a1)
                    u492()
                end
            )
        end,
        v27
    )
    local u513, u514 = useExpiringFlag(20, a2.delay or defaultDelay)
    local u518 = React.useRef(nil)
    local u522 = React.useRef(false)
    local u1202, u532 = useExpiringFlag(8, a2.delay or defaultDelay)
    local u536 = React.useRef(false)
    local v28 = {store, u514, u532, u455, u492}

    React.useEffect(
        function()
            -- Line: 700
            -- upvalues: u514 (val), u532 (val), u455 (val), u518 (val), u349 (val), u440 (val), u492 (val)
            return function()
                -- Line: 701
                -- upvalues: u514 (upval), u532 (upval), u455 (upval), u518 (upval), u349 (upval), u440 (upval)
                -- upvalues: u492 (upval)
                u514(false)
                u532(false)
                u455(false)

                u518.current = nil
                u349.current = nil
                u440.current = nil

                u492()
            end
        end,
        v28
    )

    local editEnabled = if a2.editEnabled == nil then
        FFlagBuildExperiencePromptQueueEdit
    else
        a2.editEnabled
    local isComposerFilled = u253.isComposerFilled
    local v29 = {isComposerFilled}

    React.useEffect(
        function() -- Line: 716; upvalues: u349 (val), isComposerFilled (val)
            local current = u349.current

            if current == nil then
                return
            end

            if isComposerFilled then
                current.sawComposerFilled = true
                return
            end

            if current.sawComposerFilled then
                u349.current = nil
            end
        end,
        v29
    )

    local useCallback_10 = React.useCallback
    v29 = {
        store,
        isComposerFilled,
        putBackInComposer,
        u253.focusComposer,
        log,
        u505,
        u492,
        u465,
    }
    v28 = useCallback_10(
        function(a1)
            -- Line: 731
            -- upvalues: store (val), isComposerFilled (val), log (val), u505 (val), u492 (val), u465 (val)
            -- upvalues: putBackInComposer (val), toRestoredItem (upval), u349 (val), u65 (val), u253 (val)
            -- types: a1: string
            if store == nil then
                return
            end

            if isComposerFilled then
                log((("[ServerQueue] edit_refused id=%* reason=composer_filled"):format(a1)))
                return
            end

            u505("edit", a1)

            local u17 = store.getState(false)
            local u46 = 1

            for i, j in u17.items do
                if j.id == a1 then
                    u46 = i
                end
            end

            local u31 = not u17.paused

            local function take()
                -- Line: 748
                -- upvalues: store (upval), a1 (val), u492 (upval), log (upval), u465 (upval), u31 (val)
                -- upvalues: putBackInComposer (upval), toRestoredItem (upval), u17 (val), u349 (upval), u46 (ref)
                -- upvalues: u65 (upval), u253 (upval)
                local v1 = a1
                store.takeForEdit(
                    v1,
                    function(a1_2, a2)
                        -- Line: 749
                        -- upvalues: u492 (upval), log (upval), a1 (upval), u465 (upval), u31 (upval), store (upval)
                        -- upvalues: putBackInComposer (upval), toRestoredItem (upval), u17 (upval), u349 (upval)
                        -- upvalues: u46 (upval), u65 (upval), u253 (upval)
                        u492()

                        if a1_2 == nil then
                            log((("[ServerQueue] edit_refused id=%* outcome=%*"):format(a1, a2)))
                            u465("edit")

                            if u31 then
                                store.resume()
                            end

                            return
                        end

                        putBackInComposer({(toRestoredItem(a1_2, (store.getClientCopy(a1))))})

                        if not (#u17.items <= 1) then
                            u349.current = {sawComposerFilled = false, index = u46, resumeAfter = u31}
                        elseif u31 then
                            store.resume()
                        end

                        u65.current.track(
                            "edited",
                            {}
                        )

                        u253.focusComposer()
                    end
                )
            end

            if not u31 then
                store.takeForEdit(
                    a1,
                    function(a1_2, a2)
                        -- Line: 749
                        -- upvalues: u492 (upval), log (upval), a1 (val), u465 (upval), u31 (val), store (upval)
                        -- upvalues: putBackInComposer (upval), toRestoredItem (upval), u17 (val), u349 (upval)
                        -- upvalues: u46 (ref), u65 (upval), u253 (upval)
                        u492()

                        if a1_2 == nil then
                            log((("[ServerQueue] edit_refused id=%* outcome=%*"):format(a1, a2)))
                            u465("edit")

                            if u31 then
                                store.resume()
                            end

                            return
                        end

                        putBackInComposer({(toRestoredItem(a1_2, (store.getClientCopy(a1))))})

                        if not (#u17.items <= 1) then
                            u349.current = {sawComposerFilled = false, index = u46, resumeAfter = u31}
                        elseif u31 then
                            store.resume()
                        end

                        u65.current.track(
                            "edited",
                            {}
                        )

                        u253.focusComposer()
                    end
                )
            else
                store.pause(
                    "stopped",
                    function(a1_2)
                        -- Line: 777
                        -- upvalues: store (upval), a1 (val), u492 (upval), log (upval), u465 (upval), u31 (val)
                        -- upvalues: putBackInComposer (upval), toRestoredItem (upval), u17 (val), u349 (upval)
                        -- upvalues: u46 (ref), u65 (upval), u253 (upval)
                        -- types: a1_2: string
                        local v1 = a1
                        store.takeForEdit(
                            v1,
                            function(a1_2, a2)
                                -- Line: 749
                                -- upvalues: u492 (upval), log (upval), a1 (upval), u465 (upval), u31 (upval)
                                -- upvalues: store (upval), putBackInComposer (upval), toRestoredItem (upval)
                                -- upvalues: u17 (upval), u349 (upval), u46 (upval), u65 (upval), u253 (upval)
                                u492()

                                if a1_2 == nil then
                                    log((("[ServerQueue] edit_refused id=%* outcome=%*"):format(a1, a2)))
                                    u465("edit")

                                    if u31 then
                                        store.resume()
                                    end

                                    return
                                end

                                putBackInComposer({(toRestoredItem(a1_2, (store.getClientCopy(a1))))})

                                if not (#u17.items <= 1) then
                                    u349.current = {sawComposerFilled = false, index = u46, resumeAfter = u31}
                                elseif u31 then
                                    store.resume()
                                end

                                u65.current.track(
                                    "edited",
                                    {}
                                )

                                u253.focusComposer()
                            end
                        )
                    end
                )
            end
        end,
        v29
    )
    local steerEnabled = if a2.steerEnabled == nil then
        FFlagBuildExperiencePromptQueueSteer
    else
        a2.steerEnabled
    local paused = false

    if u1070 ~= nil then
        paused = u1070.paused
    end

    local v30 = false

    if promptQueueSender ~= nil then
        v30 = false

        if promptQueueSender.stop ~= nil then
            v30 = promptQueueSender.canStop == true
        end
    end

    local u1238 = steerEnabled

    if u1238 then
        u1238 = false

        if store ~= nil then
            u1238 = false

            if promptQueueSender ~= nil then
                u1238 = not canSendWhileResponding

                if u1238 then
                    if not isAssistantResponding then
                        u1238 = paused

                        if u1238 then
                            u1238 = not isAssistantResponding
                        end
                    else
                        u1238 = v30

                        if not u1238 then
                            u1238 = paused

                            if u1238 then
                                u1238 = not isAssistantResponding
                            end
                        end
                    end
                end
            end
        end
    end

    function u676(a1, a2_2)
        -- Line: 815
        -- upvalues: u440 (val), u258 (val), u444 (val), a2 (val), defaultDelay (upval), u676 (ref)
        -- types: a1: string, a2_2: number
        if u440.current ~= a1 then
            return
        end

        local current = u258.current

        if current ~= nil and current.send(a1, u444.current) then
            u440.current = nil
            return
        end

        if a2_2 >= 20 then
            u440.current = nil
            return
        end

        ;(a2.delay or defaultDelay)(
            0.5,
            function() -- Line: 829; upvalues: u676 (upval), a1 (val), a2_2 (val)
                u676(a1, a2_2 + 1)
            end
        )
    end

    local v31 = {u1238, store, u505, u514, log}
    local v32 = React.useCallback(
        function(a1)
            -- Line: 833
            -- upvalues: u117 (val), u1238 (val), store (val), u128 (val), log (val), u505 (val), u444 (val), u440 (val)
            -- upvalues: u518 (val), u522 (val), u536 (val), u514 (val), u65 (val), u676 (ref)
            -- types: a1: string
            local current = u117.current

            if u1238 and store ~= nil and current ~= nil then
                local current_2 = u128.current

                if current_2 and current.stop == nil then
                    return
                end

                local v1 = false

                for i, j in store.getState(false).items do
                    if j.id == a1 then
                        v1 = j.isPending ~= true
                        break
                    end
                end

                if not v1 then
                    log((("[ServerQueue] send_now_refused id=%* reason=not_confirmed"):format(a1)))
                    return
                end

                u505("send_now", a1)
                store.move(a1, 1)

                u444.current = not store.getState(false).paused
                u440.current = a1

                if current_2 and u444.current then
                    u518.current = a1
                    u522.current = false
                    u536.current = false

                    u514(true)
                end

                u65.current.track(
                    "send_now",
                    {}
                )

                if current_2 then
                    current.stop()
                    return
                end

                u676(a1, 1)
            end
        end,
        v31
    )
    local v33 = {isAssistantResponding, store}

    React.useEffect(
        function() -- Line: 873; upvalues: u440 (val), isAssistantResponding (val), u676 (ref)
            local current = u440.current

            if current ~= nil and not isAssistantResponding then
                u676(current, 1)
            end
        end,
        v33
    )

    v33 = {u1197, u1070, u492, u532, u465}
    React.useEffect(
        function()
            -- Line: 882
            -- upvalues: u1197 (val), u1070 (val), u258 (val), u440 (val), u465 (val), u492 (val), u128 (val)
            -- upvalues: u532 (val)
            if u1197 == nil then
                return
            end

            if u1197.kind ~= "send_now" then
                if u1197.kind == "resume" and u1070 ~= nil and not u1070.paused then
                    u492()

                    if #u1070.items > 0 and u1070.inflight == nil and not u128.current then
                        u532(true)
                    end
                end

                return
            end

            local v1 = false

            if u1197.itemId ~= nil then
                v1 = u1070 ~= nil
            end

            if v1 and u1070 ~= nil then
                for i, j in u1070.items do
                    if j.id == u1197.itemId then
                        v1 = false
                        break
                    end
                end
            end

            local current = u258.current
            local v2 = false

            if u440.current == nil then
                v2 = true

                if current ~= nil then
                    v2 = not current.isInFlight()
                end
            end

            if not v1 and not v2 then
                return
            end

            if not v1 then
                u465("send_now")
            end

            u492()
        end,
        v33
    )

    v33 = {u1202, u1070, isAssistantResponding, u532}
    React.useEffect(
        function() -- Line: 918; upvalues: u1202 (val), u1070 (val), isAssistantResponding (val), u532 (val)
            if not u1202 then
                return
            end

            if u1070 == nil
                or u1070.inflight ~= nil
                or isAssistantResponding
                or #u1070.items == 0
                or u1070.paused then
                u532(false)
            end
        end,
        v33
    )

    v33 = {u513, u1070, isAssistantResponding, u514}
    React.useEffect(
        function()
            -- Line: 929
            -- upvalues: u518 (val), u513 (val), u1070 (val), u514 (val), u522 (val), isAssistantResponding (val)
            -- upvalues: u536 (val), u258 (val), u440 (val)
            local current = u518.current

            if u513 and current ~= nil and u1070 ~= nil then
                local current_2, v1

                if not u1070.paused then
                    if u522.current then
                        u514(false)
                        return
                    end

                    v1 = false

                    for i, j in u1070.items do
                        if j.id == current then
                            v1 = true
                            break
                        end
                    end

                    if not v1 then
                        if isAssistantResponding then
                            u536.current = true
                            return
                        end

                        if u536.current then
                            u514(false)
                        end

                        return
                    end

                    current_2 = u258.current

                    if u440.current == nil then
                        if current_2 == nil or not current_2.isInFlight() then
                            u514(false)
                        end
                    end

                    return
                end

                if u1070.pauseReason ~= "stopped" then
                    u514(false)
                    return
                end

                u522.current = true
                v1 = false

                for k, n in u1070.items do
                    if n.id == current then
                        v1 = true
                        break
                    end
                end

                if not v1 then
                    if isAssistantResponding then
                        u536.current = true
                        return
                    end

                    if u536.current then
                        u514(false)
                    end

                    return
                end

                current_2 = u258.current

                if u440.current == nil then
                    if current_2 == nil or not current_2.isInFlight() then
                        u514(false)
                    end
                end
            end
        end,
        v33
    )

    v33 = {store, u505}
    local v34 = React.useCallback(
        function() -- Line: 967; upvalues: store (val), u505 (val), u65 (val)
            if store ~= nil then
                u505("resume", nil)
                store.resume()

                u65.current.track(
                    "resumed",
                    {}
                )
            end
        end,
        v33
    )
    local u863 = if u1070 == nil then
        nil
    else
        if not u1070.paused then nil else u1070.pauseReason or "unknown"
    local u868 = React.useRef(u863)
    local v35 = {u863}

    React.useEffect(
        function() -- Line: 978; upvalues: u863 (val), u868 (val), u65 (val)
            if u863 ~= nil and u868.current ~= u863 then
                u65.current.track(
                    "paused",
                    {reason = u863}
                )
            end

            u868.current = u863
        end,
        v35
    )

    v35 = {store}
    React.useEffect(
        function() -- Line: 986; upvalues: store (val), u65 (val)
            if store ~= nil then
                u65.current.track(
                    "mode",
                    {mode = "server"}
                )
            end
        end,
        v35
    )

    if promptQueueSender ~= nil and store ~= nil and u1070 ~= nil then
        local v36
        local v37 = false

        if u863 ~= nil then
            v36 = u513 and u863 == "stopped"
            v37 = not v36
        end

        v36 = {}
        local v38 = nil
        local v39 = nil

        for i, j in u1070.items, v38, v39 do
            table.insert(
                v36,
                {
                    id = j.id,
                    number = i,
                    text = j.text,
                    attachmentCount = serverQueueItems.countAttachments(j),
                    isPending = if not j.isPending then nil else true,
                }
            )
        end

        v35 = {items = v36, onRemove = v19, queuesWhileResponding = not canSendWhileResponding}
        v35.onQueue = if isAssistantResponding then
            if canSendWhileResponding then nil else v22
        else
            if not u1084 then nil else if canSendWhileResponding then nil else v22
        v35.onEdit = if not editEnabled then nil else v28
        v35.isEditDisabled = editEnabled and isComposerFilled
        v35.onSteer = if not u1238 then nil else v32
        v35.onMove = v21
        v35.onSend = v20
        v35.wasLastSendQueued = v18
        v35.paused = if not v37 then nil else {reason = u1070.pauseReason}
        v35.onResume = if not v37 then nil else v34
        v35.busy = u1197
        v35.notice = if not v25 then nil else u1192.current
        v35.isDispatching = if u1070.inflight ~= nil then true else if not u1202 then nil else true

        return v35
    end

    return nil
end