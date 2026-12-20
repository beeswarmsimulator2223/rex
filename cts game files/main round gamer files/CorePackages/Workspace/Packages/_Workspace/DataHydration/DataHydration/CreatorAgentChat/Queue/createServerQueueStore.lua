-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Queue.createServerQueueStore
-- Decompile time: 151.99 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.Parent.types)
require(script.Parent.serverQueueStoreTypes)

local u20 = {maxItems = 20, maxItemBytes = 40000, maxBatch = 1, itemTtlSeconds = 86400}
local u21 = {1, 2, 4, 8, 16, 30}
local u28 = {queue_full = true, item_too_large = true, doc_too_large = true, invalid_item = true}

local function cloneBlocks(a1) -- Line: 90; types: a1: table?
    if a1 ~= nil then
        return (table.clone(a1))
    end

    return {}
end

local function toViewItem(a1) -- Line: 94
    local v1 = {isPending = false, id = a1.id, text = a1.text or ""}
    local resources = a1.resources
    v1.resources = if resources == nil then {} else table.clone(resources)
    v1.images = if a1.images == nil then {} else table.clone(a1.images)

    return v1
end

local function defaultEncode(a1) -- Line: 104
    return (game:GetService("HttpService")):JSONEncode(a1)
end

local function callProtected(a1, ...) -- Line: 110; types: a1: function
    local v1 = table.pack(pcall(a1, ...))
    return v1[1], v1[2]
end

return function(a1)
    -- Line: 115
    -- upvalues: defaultEncode (val), u20 (val), Signals (val), toViewItem (val), u21 (val), u28 (val)
    -- upvalues: callProtected (val)
    local refresh
    local transport = a1.transport
    local persistence = a1.persistence
    local now = a1.now

    if not now then
        function now() -- Line: 118
            return DateTime.now().UnixTimestampMillis
        end
    end

    local delay = a1.delay

    if not delay then
        function delay(a1, a2) -- Line: 122; types: a1: number, a2: function
            local u5 = task.delay(a1, a2)
            return function() -- Line: 124; upvalues: u5 (val)
                pcall(task.cancel, u5)
            end
        end
    end

    local newId = a1.newId

    if not newId then
        function newId() -- Line: 129
            return (game:GetService("HttpService")):GenerateGUID(false)
        end
    end

    local encode = a1.encode

    if not encode then
        encode = defaultEncode
    end

    local log = a1.log

    if not log then
        function log(a1) -- Line: 133; types: a1: string
        end
    end

    local u17 = false
    local u18 = nil
    local u19 = nil
    local u20_2 = "active"
    local u21_2 = 0
    local u22 = false
    local u23 = {}
    local u24 = nil
    local u25 = false
    local u26 = nil
    local u27 = u20
    local u28_2 = {}
    local u29 = {}
    local u30 = false
    local u31 = {}
    local u32 = {}
    local u33 = {}
    local u34 = 0
    local u35 = 0
    local random = a1.random

    if not random then
        random = math.random
    end

    local u39 = {}
    local u40 = 0
    local u41 = 0
    local u42 = nil
    local u43 = 20
    local u44 = false
    local u45 = false
    local u46 = "refresh"
    local u47 = {visible = false, turnRunning = false}
    local u48 = nil
    local u49 = 0
    local u50 = false
    local v1, u56 = Signals.createSignal(nil)
    local u57 = nil

    local function emit(a1) -- Line: 179; upvalues: u39 (ref), log (val)
        for i, j in u39 do
            if not pcall(j, a1) then
                log((("[ServerQueue] listener_error kind=%*"):format(a1.kind)))
            end
        end
    end

    local function persist() -- Line: 188; upvalues: persistence (val), u28_2 (val), log (val)
        if persistence ~= nil and not pcall(persistence.save, u28_2) then
            log("[ServerQueue] outbox_save_failed")
        end
    end

    local function findOutboxIndex(a1) -- Line: 197; upvalues: u28_2 (val); types: a1: string
        for i, j in u28_2 do
            if j.key == a1 then
                return i
            end
        end

        return nil
    end

    local function removeOutboxEntry(a1) -- Line: 206; upvalues: u28_2 (val); types: a1: string
        local v1

        for i, j in u28_2 do
            if j.key == a1 then
                v1 = i

                if v1 ~= nil then
                    table.remove(u28_2, v1)
                end

                return
            end
        end

        v1 = nil

        if v1 ~= nil then
            table.remove(u28_2, v1)
        end
    end

    local function projectItems() -- Line: 214; upvalues: u23 (ref), u28_2 (val)
        local op, resources, v1, v2, v3
        local u119 = table.clone(u23)
        local v4 = 0

        local function indexOf(a1) -- Line: 217; upvalues: u119 (val); types: a1: string
            for i, j in u119 do
                if j.id == a1 then
                    return i
                end
            end

            return nil
        end

        local v5 = nil
        local v6 = nil

        for i, j in u28_2, v5, v6 do
            op = j.op

            if op.op == "add" then
                v4 = v4 + 1

                if j.optimistic then
                    v2 = u119

                    for i8, i9 in v2 do
                        if i9.id == op.item.id then
                            if i8 == nil then
                                v2 = {
                                    isPending = true,
                                    id = op.item.id,
                                    text = op.item.text or "",
                                }
                                resources = op.item.resources
                                v2.resources = if resources == nil then {} else table.clone(resources)
                                v2.images = if op.item.images == nil then
                                    {}
                                else
                                    table.clone(op.item.images)

                                table.insert(u119, v2)
                            end

                            break
                        end
                    end

                    if true then
                        v2 = {
                            isPending = true,
                            id = op.item.id,
                            text = op.item.text or "",
                        }
                        resources = op.item.resources
                        v2.resources = if resources == nil then {} else table.clone(resources)
                        v2.images = if op.item.images == nil then
                            {}
                        else
                            table.clone(op.item.images)

                        table.insert(u119, v2)
                    end
                end
            elseif not j.optimistic then
                if j.optimistic and op.op == "move" then
                    for k, n in u119 do
                        if n.id == op.id then
                            v3 = k

                            if v3 ~= nil then
                                v1 = table.remove(u119, v3)
                                table.insert(u119, math.clamp(op.toIndex, 1, #u119 + 1), v1)
                            end

                            break
                        end
                    end

                    v3 = nil

                    if v3 ~= nil then
                        v1 = table.remove(u119, v3)
                        table.insert(u119, math.clamp(op.toIndex, 1, #u119 + 1), v1)
                    end
                end
            elseif op.op == "remove" then
                for i6, i7 in u119 do
                    if i7.id == op.id then
                        v3 = i6

                        if v3 ~= nil then
                            table.remove(u119, v3)
                        end

                        break
                    end
                end

                v3 = nil

                if v3 ~= nil then
                    table.remove(u119, v3)
                end
            elseif j.optimistic and op.op == "move" then
                for m, i5 in u119 do
                    if i5.id == op.id then
                        v3 = m

                        if v3 ~= nil then
                            v1 = table.remove(u119, v3)
                            table.insert(u119, math.clamp(op.toIndex, 1, #u119 + 1), v1)
                        end

                        break
                    end
                end

                v3 = nil

                if v3 ~= nil then
                    v1 = table.remove(u119, v3)
                    table.insert(u119, math.clamp(op.toIndex, 1, #u119 + 1), v1)
                end
            end
        end

        return u119, v4
    end

    local function u73()
        -- Line: 255
        -- upvalues: projectItems (val), u21_2 (ref), u22 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (ref), u28_2 (val)
        -- upvalues: u30 (ref), u20_2 (ref)
        local v1, v2 = projectItems()
        return {
            version = u21_2,
            hasSynced = u22,
            items = v1,
            inflight = u24,
            paused = u25,
            pauseReason = u26,
            limits = u27,
            outboxCount = #u28_2,
            pendingAddCount = v2,
            isSending = u30,
            status = u20_2,
        }
    end

    local u82 = nil

    local function notify() -- Line: 274; upvalues: u56 (val), u73 (ref), log (val), u82 (ref)
        if not pcall(u56, (u73())) then
            log("[ServerQueue] state_listener_threw")
        end

        u82()
    end

    local function applySnapshotData(a1)
        -- Line: 284
        -- upvalues: toViewItem (upval), u23 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (ref), u21_2 (ref), u22 (ref)
        -- upvalues: u34 (ref), now (val)
        local v1 = {}

        if typeof(a1.items) == "table" then
            for i, j in a1.items do
                table.insert(v1, (toViewItem(j)))
            end
        end

        u23 = v1
        u24 = a1.inflight
        u25 = a1.paused == true
        u26 = if a1.paused ~= true then nil else a1.pauseReason

        if a1.limits ~= nil then
            u27 = a1.limits
        end

        u21_2 = a1.version
        u22 = true

        if typeof(a1.serverTime) == "number" then
            u34 = a1.serverTime - now()
        end

        return true
    end

    local function applySnapshot(a1) -- Line: 307; upvalues: u22 (ref), u21_2 (ref), applySnapshotData (val)
        if a1 ~= nil and typeof(a1.version) == "number" then
            if u22 and a1.version <= u21_2 then
                return false
            end

            return (applySnapshotData(a1))
        end

        return false
    end

    local function snapshotFromGet(a1) -- Line: 317
        local v1 = {version = a1.version}
        local items = a1.items or {}
        v1.items = items
        v1.inflight = a1.inflight
        v1.paused = a1.paused == true
        v1.pauseReason = a1.pauseReason
        v1.limits = a1.limits
        v1.serverTime = a1.serverTime

        return v1
    end

    local function itemOfAdd(a1) -- Line: 329
        if a1.op ~= "add" then
            return nil
        end

        local v1 = {isPending = true, id = a1.item.id, text = a1.item.text or ""}
        local resources = a1.item.resources
        v1.resources = if resources == nil then {} else table.clone(resources)
        v1.images = if a1.item.images == nil then
            {}
        else
            table.clone(a1.item.images)

        return v1
    end

    local function setStatus(a1, a2)
        -- Line: 342
        -- upvalues: u20_2 (ref), u28_2 (val), u32 (val), emit (val), itemOfAdd (val), persistence (val), log (val)
        -- types: a2: string
        if u20_2 == a1 then
            return
        end

        u20_2 = a1

        if a1 == "disabled" then
            local op, v1, v2, v3

            for i = #u28_2, 1, -1 do
                v1 = u28_2[i]
                op = v1.op

                if op.op == "add" then
                    v2 = u32[op.item.id]
                    u32[op.item.id] = nil

                    for j, k in u28_2 do
                        if k.key == v1.key then
                            v3 = j

                            if v3 ~= nil then
                                table.remove(u28_2, v3)
                            end

                            emit({
                                kind = "rejected",
                                outcome = "queue_off",
                                itemId = op.item.id,
                                item = itemOfAdd(op),
                                clientCopy = v2,
                            })
                            break
                        end
                    end

                    v3 = nil

                    if v3 ~= nil then
                        table.remove(u28_2, v3)
                    end

                    emit({
                        kind = "rejected",
                        outcome = "queue_off",
                        itemId = op.item.id,
                        item = itemOfAdd(op),
                        clientCopy = v2,
                    })
                end
            end

            if persistence ~= nil and not pcall(persistence.save, u28_2) then
                log("[ServerQueue] outbox_save_failed")
            end
        end

        log((("[ServerQueue] status=%* reason=%*"):format(a1, a2)))
        emit({kind = if a1 ~= "disabled" then "unavailable" else "disabled", reason = a2})
    end

    local function isDisabledResponse(a1) -- Line: 375; types: a1: table
        local v1 = true

        if a1.errorCode ~= -32601 then
            v1 = false

            if a1.errorCode == -32001 then
                v1 = true

                if a1.errorReason ~= "product" then
                    v1 = a1.errorReason == "disabled"
                end
            end
        end

        return v1
    end

    local function clearRetry() -- Line: 383; upvalues: u42 (ref)
        if u42 ~= nil then
            u42()

            u42 = nil
        end
    end

    local function scheduleRetry()
        -- Line: 390
        -- upvalues: u42 (ref), u41 (ref), u21 (upval), log (val), delay (val), u57 (ref)
        if u42 ~= nil then
            u42()

            u42 = nil
        end

        u41 = u41 + 1
        local v1 = u21[math.min(u41, #u21)]

        log((("[ServerQueue] retry_in=%* failures=%*"):format(v1, u41)))

        u42 = delay(
            v1,
            function() -- Line: 395; upvalues: u42 (upval), u57 (upval)
                u42 = nil
                u57()
            end
        )
    end

    function refresh(a1)
        -- Line: 403
        -- upvalues: u17 (ref), u20_2 (ref), u44 (ref), u45 (ref), u46 (ref), u22 (ref), u21_2 (ref), transport (val)
        -- upvalues: u35 (ref), u18 (ref), now (val), applySnapshotData (val), snapshotFromGet (val), log (val)
        -- upvalues: u19 (ref), delay (val), refresh (val), u49 (ref), u56 (val), u73 (ref), u82 (ref), emit (val)
        -- upvalues: setStatus (val)
        -- types: a1: string
        if not u17 and u20_2 == "active" then
            if u44 then
                u45 = true
                u46 = a1

                return
            end

            u44 = true
            local u8 = if not u22 then nil else u21_2

            transport.get(
                u8,
                function(a1_2)
                    -- Line: 414
                    -- upvalues: u44 (upval), u17 (upval), u35 (upval), u8 (val), u18 (upval), u22 (upval), now (upval)
                    -- upvalues: applySnapshotData (upval), snapshotFromGet (upval), log (upval), u19 (upval)
                    -- upvalues: delay (upval), refresh (upval), u21_2 (upval), u49 (upval), u56 (upval), u73 (upval)
                    -- upvalues: u82 (upval), emit (upval), a1 (val), setStatus (upval), u20_2 (upval), u45 (upval)
                    -- upvalues: u46 (upval)
                    u44 = false

                    if u17 then
                        return
                    end

                    local v1 = false

                    if not a1_2.ok or a1_2.result == nil then
                        local v2 = true

                        if a1_2.errorCode ~= -32601 then
                            v2 = false

                            if a1_2.errorCode == -32001 then
                                v2 = true

                                if a1_2.errorReason ~= "product" then
                                    v2 = a1_2.errorReason == "disabled"
                                end
                            end
                        end

                        if v2 then
                            u18 = nil
                            setStatus("disabled", (("get_%*"):format(a1_2.errorCode)))

                            if not pcall(u56, (u73())) then
                                log("[ServerQueue] state_listener_threw")
                            end

                            u82()
                        elseif a1_2.errorCode == -32002 then
                            u18 = nil
                            v2 = ("get_%*"):format(a1_2.errorCode)

                            if u20_2 ~= "unavailable" then
                                u20_2 = "unavailable"
                                log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                emit({kind = "unavailable", reason = v2})
                            end

                            if not pcall(u56, (u73())) then
                                log("[ServerQueue] state_listener_threw")
                            end

                            u82()
                        elseif a1_2.errorCode ~= -32005 then
                            u18 = nil
                            u35 = u35 + 1
                            local v3 = u35

                            log((("[ServerQueue] get_failed reason=%* code=%* failures=%*"):format(a1, a1_2.errorCode or "none", v3)))
                        else
                            u18 = nil
                            v2 = ("get_%*"):format(a1_2.errorCode)

                            if u20_2 ~= "unavailable" then
                                u20_2 = "unavailable"
                                log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                emit({kind = "unavailable", reason = v2})
                            end

                            if not pcall(u56, (u73())) then
                                log("[ServerQueue] state_listener_threw")
                            end

                            u82()
                        end
                    else
                        u35 = 0
                        local result = a1_2.result
                        local v4 = false

                        if result.unchanged ~= true then
                            v4 = false

                            if u8 ~= nil then
                                v4 = result.version < u8
                            end
                        end

                        if not v4 then
                            u18 = nil
                        end

                        if result.unchanged == true then
                            u22 = true
                        else
                            local v5

                            if not v4 then
                                v5 = snapshotFromGet(result)
                                v1 = if v5 == nil then
                                    false
                                else
                                    if typeof(v5.version) == "number" then
                                        if not u22 then
                                            applySnapshotData(v5)
                                        else
                                            if not (v5.version <= u21_2) then
                                                applySnapshotData(v5)
                                            else
                                                false
                                    else
                                        false
                            else
                                v5 = now()

                                if u18 == nil then
                                    u18 = v5
                                end

                                if not (6 <= (v5 - u18) / 1000) then
                                    log((("[ServerQueue] older_read version=%* have=%*"):format(result.version, u8)))

                                    if u19 == nil then
                                        u19 = delay(
                                            1.5,
                                            function()
                                                -- Line: 445
                                                -- upvalues: u19 (upval), u17 (upval), refresh (upval)
                                                u19 = nil

                                                if not u17 then
                                                    refresh("older_read")
                                                end
                                            end
                                        )
                                    end
                                else
                                    u18 = nil
                                    v1 = applySnapshotData((snapshotFromGet(result)))

                                    log((("[ServerQueue] reset version=%* was=%*"):format(result.version, u8)))
                                end
                            end
                        end

                        u49 = if not v1 then u49 + 1 else 0

                        if not pcall(u56, (u73())) then
                            log("[ServerQueue] state_listener_threw")
                        end

                        u82()
                        emit({kind = "synced", reason = a1, changed = v1})
                    end

                    if u45 then
                        u45 = false
                        refresh(u46)
                    end
                end
            )
        end
    end

    local function hasQueueWork() -- Line: 489; upvalues: u23 (ref), u28_2 (val), u24 (ref), u30 (ref)
        local v1 = true

        if not (#u23 > 0) then
            v1 = true

            if not (#u28_2 > 0) then
                v1 = true

                if u24 == nil then
                    v1 = u30
                end
            end
        end

        return v1
    end

    function u82()
        -- Line: 493
        -- upvalues: u17 (ref), u20_2 (ref), u47 (ref), u48 (ref), u49 (ref), u23 (ref), u28_2 (val), u24 (ref)
        -- upvalues: u30 (ref), u50 (ref), u35 (ref), random (val), delay (val), u44 (ref), u45 (ref), u46 (ref)
        -- upvalues: u22 (ref), u21_2 (ref), transport (val), u18 (ref), now (val), applySnapshotData (val)
        -- upvalues: snapshotFromGet (val), log (val), u19 (ref), refresh (val), u56 (val), u73 (ref), u82 (ref)
        -- upvalues: emit (val), setStatus (val)
        local visible = not u17

        if visible then
            visible = false

            if u20_2 == "active" then
                visible = u47.visible
            end
        end

        if not visible then
            if u48 ~= nil then
                u48()

                u48 = nil
            end

            u49 = 0

            return
        end

        local v1 = true

        if not (#u23 > 0) then
            v1 = true

            if not (#u28_2 > 0) then
                v1 = true

                if u24 == nil then
                    v1 = u30
                end
            end
        end

        local v2 = not v1 and not u47.turnRunning

        if u48 ~= nil then
            if v2 == u50 then
                return
            end

            u48()

            u48 = nil
        end

        u50 = v2
        v1 = 5

        if v2 then
            v1 = 60
        elseif u49 >= 3 then
            v1 = 10
        end

        if u35 > 0 then
            local v3 = math.min(30, 2 ^ u35 * 5)
            v1 = math.max(v1, v3 + v3 * 0.2 * (random()))
        end

        u48 = delay(
            v1,
            function()
                -- Line: 526
                -- upvalues: u48 (upval), u17 (upval), u20_2 (upval), u44 (upval), u45 (upval), u46 (upval), u22 (upval)
                -- upvalues: u21_2 (upval), transport (upval), u35 (upval), u18 (upval), now (upval)
                -- upvalues: applySnapshotData (upval), snapshotFromGet (upval), log (upval), u19 (upval), delay (upval)
                -- upvalues: refresh (upval), u49 (upval), u56 (upval), u73 (upval), u82 (upval), emit (upval)
                -- upvalues: setStatus (upval)
                u48 = nil

                if not u17 and u20_2 == "active" then
                    if not u44 then
                        u44 = true
                        local u9 = if not u22 then nil else u21_2
                        local get = transport.get
                        local u14 = "poll"

                        get(
                            u9,
                            function(a1)
                                -- Line: 414
                                -- upvalues: u44 (upval), u17 (upval), u35 (upval), u9 (val), u18 (upval), u22 (upval)
                                -- upvalues: now (upval), applySnapshotData (upval), snapshotFromGet (upval)
                                -- upvalues: log (upval), u19 (upval), delay (upval), refresh (upval), u21_2 (upval)
                                -- upvalues: u49 (upval), u56 (upval), u73 (upval), u82 (upval), emit (upval), u14 (val)
                                -- upvalues: setStatus (upval), u20_2 (upval), u45 (upval), u46 (upval)
                                u44 = false

                                if u17 then
                                    return
                                end

                                local v1 = false

                                if not a1.ok or a1.result == nil then
                                    local v2 = true

                                    if a1.errorCode ~= -32601 then
                                        v2 = false

                                        if a1.errorCode == -32001 then
                                            v2 = true

                                            if a1.errorReason ~= "product" then
                                                v2 = a1.errorReason == "disabled"
                                            end
                                        end
                                    end

                                    if v2 then
                                        u18 = nil
                                        setStatus("disabled", (("get_%*"):format(a1.errorCode)))

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    elseif a1.errorCode == -32002 then
                                        u18 = nil
                                        v2 = ("get_%*"):format(a1.errorCode)

                                        if u20_2 ~= "unavailable" then
                                            u20_2 = "unavailable"
                                            log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                            emit({kind = "unavailable", reason = v2})
                                        end

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    elseif a1.errorCode ~= -32005 then
                                        u18 = nil
                                        u35 = u35 + 1
                                        local v3 = u35

                                        log((("[ServerQueue] get_failed reason=%* code=%* failures=%*"):format(u14, a1.errorCode or "none", v3)))
                                    else
                                        u18 = nil
                                        v2 = ("get_%*"):format(a1.errorCode)

                                        if u20_2 ~= "unavailable" then
                                            u20_2 = "unavailable"
                                            log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                            emit({kind = "unavailable", reason = v2})
                                        end

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    end
                                else
                                    u35 = 0
                                    local result = a1.result
                                    local v4 = false

                                    if result.unchanged ~= true then
                                        v4 = false

                                        if u9 ~= nil then
                                            v4 = result.version < u9
                                        end
                                    end

                                    if not v4 then
                                        u18 = nil
                                    end

                                    if result.unchanged == true then
                                        u22 = true
                                    else
                                        local v5

                                        if not v4 then
                                            v5 = snapshotFromGet(result)
                                            v1 = if v5 == nil then
                                                false
                                            else
                                                if typeof(v5.version) == "number" then
                                                    if not u22 then
                                                        applySnapshotData(v5)
                                                    else
                                                        if not (v5.version <= u21_2) then
                                                            applySnapshotData(v5)
                                                        else
                                                            false
                                                else
                                                    false
                                        else
                                            v5 = now()

                                            if u18 == nil then
                                                u18 = v5
                                            end

                                            if not (6 <= (v5 - u18) / 1000) then
                                                log((("[ServerQueue] older_read version=%* have=%*"):format(result.version, u9)))

                                                if u19 == nil then
                                                    u19 = delay(
                                                        1.5,
                                                        function()
                                                            -- Line: 445
                                                            -- upvalues: u19 (upval), u17 (upval), refresh (upval)
                                                            u19 = nil

                                                            if not u17 then
                                                                refresh("older_read")
                                                            end
                                                        end
                                                    )
                                                end
                                            else
                                                u18 = nil
                                                v1 = applySnapshotData((snapshotFromGet(result)))

                                                log((("[ServerQueue] reset version=%* was=%*"):format(result.version, u9)))
                                            end
                                        end
                                    end

                                    u49 = if not v1 then u49 + 1 else 0

                                    if not pcall(u56, (u73())) then
                                        log("[ServerQueue] state_listener_threw")
                                    end

                                    u82()
                                    emit({kind = "synced", reason = u14, changed = v1})
                                end

                                if u45 then
                                    u45 = false
                                    refresh(u46)
                                end
                            end
                        )
                    else
                        u45 = true
                        u46 = "poll"
                    end
                end

                u82()
            end
        )
    end

    local function dropEntry(a1, a2)
        -- Line: 536
        -- upvalues: u28_2 (val), u32 (val), log (val), emit (val)
        -- types: a2: string
        local op, v1

        for i, j in u28_2 do
            if j.key == a1.key then
                v1 = i

                if v1 ~= nil then
                    table.remove(u28_2, v1)
                end

                op = a1.op

                if op.op == "add" then
                    u32[op.item.id] = nil
                end

                log((("[ServerQueue] outbox_dropped op=%* outcome=%*"):format(op.op, a2)))
                emit({kind = "outbox_dropped", outcome = a2})

                return
            end
        end

        v1 = nil

        if v1 ~= nil then
            table.remove(u28_2, v1)
        end

        op = a1.op

        if op.op == "add" then
            u32[op.item.id] = nil
        end

        log((("[ServerQueue] outbox_dropped op=%* outcome=%*"):format(op.op, a2)))
        emit({kind = "outbox_dropped", outcome = a2})
    end

    local function settleEntry(a1, a2)
        -- Line: 547
        -- upvalues: u28_2 (val), u32 (val), u28 (upval), log (val), emit (val), itemOfAdd (val)
        -- types: a2: string
        local op, v1

        for i, j in u28_2 do
            if j.key == a1.key then
                v1 = i

                if v1 ~= nil then
                    table.remove(u28_2, v1)
                end

                op = a1.op

                if op.op == "add" then
                    v1 = u32[op.item.id]

                    if u28[a2] == true then
                        u32[op.item.id] = nil
                        log((("[ServerQueue] add_rejected outcome=%*"):format(a2)))

                        emit({
                            kind = "rejected",
                            itemId = op.item.id,
                            outcome = a2,
                            item = itemOfAdd(op),
                            clientCopy = v1,
                        })

                        return
                    end

                    u32[op.item.id] = nil
                    emit({kind = "acked", itemId = op.item.id, outcome = a2})
                end

                return
            end
        end

        v1 = nil

        if v1 ~= nil then
            table.remove(u28_2, v1)
        end

        op = a1.op

        if op.op == "add" then
            v1 = u32[op.item.id]

            if u28[a2] == true then
                u32[op.item.id] = nil
                log((("[ServerQueue] add_rejected outcome=%*"):format(a2)))

                emit({
                    kind = "rejected",
                    itemId = op.item.id,
                    outcome = a2,
                    item = itemOfAdd(op),
                    clientCopy = v1,
                })

                return
            end

            u32[op.item.id] = nil
            emit({kind = "acked", itemId = op.item.id, outcome = a2})
        end
    end

    local function sendOutboxBatch()
        -- Line: 570
        -- upvalues: u28_2 (val), u43 (ref), u30 (ref), u29 (ref), persistence (val), log (val), u56 (val), u73 (ref)
        -- upvalues: u82 (ref), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val), emit (val)
        -- upvalues: scheduleRetry (val), u41 (ref), u42 (ref), settleEntry (val), u20_2 (ref), u44 (ref), u45 (ref)
        -- upvalues: u46 (ref), transport (val), u35 (ref), u18 (ref), now (val), snapshotFromGet (val), u19 (ref)
        -- upvalues: delay (val), refresh (val), u49 (ref), setStatus (val), u57 (ref), dropEntry (val)
        -- upvalues: callProtected (upval)
        local v1
        local u0 = {}
        local u1 = {}

        for i, j in u28_2 do
            v1 = #u0

            if math.min(u43, 20) <= v1 then
                break
            end

            table.insert(u0, j)
            table.insert(u1, j.op)
        end

        u30 = true
        local v2 = nil

        for k, n in u0, nil, v2 do
            u29[n.key] = true
            n.attempted = true
        end

        if persistence ~= nil then
            v2 = u28_2

            if not pcall(persistence.save, v2) then
                log("[ServerQueue] outbox_save_failed")
            end
        end

        if not pcall(u56, (u73())) then
            log("[ServerQueue] state_listener_threw")
        end

        u82()

        local function handleResponse(a1)
            -- Line: 588
            -- upvalues: u30 (upval), u29 (upval), u17 (upval), u22 (upval), u21_2 (upval), applySnapshotData (upval)
            -- upvalues: emit (upval), scheduleRetry (upval), u56 (upval), u73 (upval), log (upval), u82 (upval)
            -- upvalues: u41 (upval), u42 (upval), u0 (val), settleEntry (upval), persistence (upval), u28_2 (upval)
            -- upvalues: u20_2 (upval), u44 (upval), u45 (upval), u46 (upval), transport (upval), u35 (upval)
            -- upvalues: u18 (upval), now (upval), snapshotFromGet (upval), u19 (upval), delay (upval), refresh (upval)
            -- upvalues: u49 (upval), setStatus (upval), u57 (upval), u43 (upval), dropEntry (upval)
            local v1
            u30 = false
            u29 = {}

            if u17 then
                return
            end

            if a1.ok and a1.result ~= nil then
                local get, u121, u126
                local result = a1.result

                if result.status == "contended" then
                    local snapshot = result.snapshot

                    if snapshot ~= nil and typeof(snapshot.version) == "number" then
                        if not u22 or not (snapshot.version <= u21_2) then
                            applySnapshotData(snapshot)
                        end
                    end

                    emit({kind = "contended"})
                    scheduleRetry()

                    if not pcall(u56, (u73())) then
                        log("[ServerQueue] state_listener_threw")
                    end

                    u82()

                    return
                end

                u41 = 0

                if u42 ~= nil then
                    u42()

                    u42 = nil
                end

                local snapshot_2 = result.snapshot

                if snapshot_2 ~= nil and typeof(snapshot_2.version) == "number" then
                    if not u22 or not (snapshot_2.version <= u21_2) then
                        applySnapshotData(snapshot_2)
                    end
                end

                v1 = {}

                if typeof(result.results) == "table" then
                    local v2

                    for i, j in result.results do
                        v2 = j.op + 1
                        v1[v2] = j.outcome
                    end
                end

                local v3 = nil

                for k, n in u0, nil, v3 do
                    settleEntry(n, v1[k] or "ok")
                end

                if persistence ~= nil then
                    v3 = u28_2

                    if not pcall(persistence.save, v3) then
                        log("[ServerQueue] outbox_save_failed")
                    end
                end

                if not pcall(u56, (u73())) then
                    log("[ServerQueue] state_listener_threw")
                end

                u82()

                for m, i5 in v1 do
                    if i5 == "not_found" then
                        if u17 or u20_2 ~= "active" then
                            break
                        end

                        if u44 then
                            u45 = true
                            u46 = "op_not_found"
                            break
                        end

                        u44 = true
                        u121 = if not u22 then nil else u21_2
                        get = transport.get
                        u126 = "op_not_found"

                        get(
                            u121,
                            function(a1)
                                -- Line: 414
                                -- upvalues: u44 (upval), u17 (upval), u35 (upval), u121 (val), u18 (upval), u22 (upval)
                                -- upvalues: now (upval), applySnapshotData (upval), snapshotFromGet (upval)
                                -- upvalues: log (upval), u19 (upval), delay (upval), refresh (upval), u21_2 (upval)
                                -- upvalues: u49 (upval), u56 (upval), u73 (upval), u82 (upval), emit (upval)
                                -- upvalues: u126 (val), setStatus (upval), u20_2 (upval), u45 (upval), u46 (upval)
                                u44 = false

                                if u17 then
                                    return
                                end

                                local v1 = false

                                if not a1.ok or a1.result == nil then
                                    local v2 = true

                                    if a1.errorCode ~= -32601 then
                                        v2 = false

                                        if a1.errorCode == -32001 then
                                            v2 = true

                                            if a1.errorReason ~= "product" then
                                                v2 = a1.errorReason == "disabled"
                                            end
                                        end
                                    end

                                    if v2 then
                                        u18 = nil
                                        setStatus("disabled", (("get_%*"):format(a1.errorCode)))

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    elseif a1.errorCode == -32002 then
                                        u18 = nil
                                        v2 = ("get_%*"):format(a1.errorCode)

                                        if u20_2 ~= "unavailable" then
                                            u20_2 = "unavailable"
                                            log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                            emit({kind = "unavailable", reason = v2})
                                        end

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    elseif a1.errorCode ~= -32005 then
                                        u18 = nil
                                        u35 = u35 + 1
                                        local v3 = u35

                                        log((("[ServerQueue] get_failed reason=%* code=%* failures=%*"):format(u126, a1.errorCode or "none", v3)))
                                    else
                                        u18 = nil
                                        v2 = ("get_%*"):format(a1.errorCode)

                                        if u20_2 ~= "unavailable" then
                                            u20_2 = "unavailable"
                                            log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                            emit({kind = "unavailable", reason = v2})
                                        end

                                        if not pcall(u56, (u73())) then
                                            log("[ServerQueue] state_listener_threw")
                                        end

                                        u82()
                                    end
                                else
                                    u35 = 0
                                    local result = a1.result
                                    local v4 = false

                                    if result.unchanged ~= true then
                                        v4 = false

                                        if u121 ~= nil then
                                            v4 = result.version < u121
                                        end
                                    end

                                    if not v4 then
                                        u18 = nil
                                    end

                                    if result.unchanged == true then
                                        u22 = true
                                    else
                                        local v5

                                        if not v4 then
                                            v5 = snapshotFromGet(result)
                                            v1 = if v5 == nil then
                                                false
                                            else
                                                if typeof(v5.version) == "number" then
                                                    if not u22 then
                                                        applySnapshotData(v5)
                                                    else
                                                        if not (v5.version <= u21_2) then
                                                            applySnapshotData(v5)
                                                        else
                                                            false
                                                else
                                                    false
                                        else
                                            v5 = now()

                                            if u18 == nil then
                                                u18 = v5
                                            end

                                            if not (6 <= (v5 - u18) / 1000) then
                                                log((("[ServerQueue] older_read version=%* have=%*"):format(result.version, u121)))

                                                if u19 == nil then
                                                    u19 = delay(
                                                        1.5,
                                                        function()
                                                            -- Line: 445
                                                            -- upvalues: u19 (upval), u17 (upval), refresh (upval)
                                                            u19 = nil

                                                            if not u17 then
                                                                refresh("older_read")
                                                            end
                                                        end
                                                    )
                                                end
                                            else
                                                u18 = nil
                                                v1 = applySnapshotData((snapshotFromGet(result)))

                                                log((("[ServerQueue] reset version=%* was=%*"):format(result.version, u121)))
                                            end
                                        end
                                    end

                                    u49 = if not v1 then u49 + 1 else 0

                                    if not pcall(u56, (u73())) then
                                        log("[ServerQueue] state_listener_threw")
                                    end

                                    u82()
                                    emit({kind = "synced", reason = u126, changed = v1})
                                end

                                if u45 then
                                    u45 = false
                                    refresh(u46)
                                end
                            end
                        )
                        break
                    end
                end

                u57()

                return
            end

            local errorCode = a1.errorCode
            v1 = true

            if a1.errorCode ~= -32601 then
                v1 = false

                if a1.errorCode == -32001 then
                    v1 = true

                    if a1.errorReason ~= "product" then
                        v1 = a1.errorReason == "disabled"
                    end
                end
            end

            if v1 then
                setStatus("disabled", (("apply_%*"):format(errorCode)))

                if not pcall(u56, (u73())) then
                    log("[ServerQueue] state_listener_threw")
                end

                u82()

                return
            end

            if errorCode ~= -32002 and errorCode ~= -32005 then
                if errorCode ~= -32007 and errorCode ~= -32602 then
                    log((("[ServerQueue] apply_failed code=%* ops=%*"):format(errorCode or "none", #u0)))
                    scheduleRetry()

                    if not pcall(u56, (u73())) then
                        log("[ServerQueue] state_listener_threw")
                    end

                    u82()

                    return
                end

                v1 = #u0

                if not (v1 > 1) then
                    v1 = u0[1]
                    local v4 = if errorCode ~= -32007 then "invalid_item" else "item_too_large"

                    if v1.op.op ~= "add" then
                        dropEntry(v1, v4)
                    else
                        settleEntry(v1, v4)
                    end

                    if persistence ~= nil then
                        local v5 = u28_2

                        if not pcall(persistence.save, v5) then
                            log("[ServerQueue] outbox_save_failed")
                        end
                    end
                else
                    v1 = if errorCode ~= -32007 then
                        1
                    else
                        math.max(1, (math.floor(#u0 / 2)))
                    log((("[ServerQueue] batch_split limit=%*"):format(v1)))
                end

                if not pcall(u56, (u73())) then
                    log("[ServerQueue] state_listener_threw")
                end

                u82()
                u57()

                return
            end

            v1 = ("apply_%*"):format(errorCode)

            if u20_2 ~= "unavailable" then
                u20_2 = "unavailable"
                log((("[ServerQueue] status=unavailable reason=%*"):format(v1)))
                emit({kind = "unavailable", reason = v1})
            end

            if not pcall(u56, (u73())) then
                log("[ServerQueue] state_listener_threw")
            end

            u82()
        end

        transport.apply(
            u1,
            function(a1)
                -- Line: 663
                -- upvalues: callProtected (upval), handleResponse (val), log (upval), u1 (val), u30 (upval)
                -- upvalues: u29 (upval), u17 (upval), scheduleRetry (upval), u57 (upval)
                local v1, v2 = callProtected(handleResponse, a1)

                if v1 then
                    return
                end

                log((("[ServerQueue] answer_handler_threw ops=%*"):format(#u1)))

                u30 = false
                u29 = {}

                if not u17 then
                    scheduleRetry()
                    u57()
                end

                error(v2, 0)
            end
        )
    end

    local function runJob()
        -- Line: 682
        -- upvalues: u31 (val), u30 (ref), u56 (val), u73 (ref), log (val), u82 (ref), u57 (ref)
        local v1 = table.remove(u31, 1)
        u30 = true

        if not pcall(u56, (u73())) then
            log("[ServerQueue] state_listener_threw")
        end

        u82()

        v1(function()
            -- Line: 686
            -- upvalues: u30 (upval), u56 (upval), u73 (upval), log (upval), u82 (upval), u57 (upval)
            u30 = false

            if not pcall(u56, (u73())) then
                log("[ServerQueue] state_listener_threw")
            end

            u82()
            u57()
        end)
    end

    function u57()
        -- Line: 693
        -- upvalues: u17 (ref), u20_2 (ref), u30 (ref), u31 (val), u56 (val), u73 (ref), log (val), u82 (ref), u57 (ref)
        -- upvalues: u28_2 (val), u42 (ref), sendOutboxBatch (val)
        if not u17 and u20_2 == "active" and not u30 then
            if not (#u31 > 0) then
                if #u28_2 > 0 and u42 == nil then
                    sendOutboxBatch()
                end

                return
            end

            local v1 = table.remove(u31, 1)
            u30 = true

            if not pcall(u56, (u73())) then
                log("[ServerQueue] state_listener_threw")
            end

            u82()

            v1(function()
                -- Line: 686
                -- upvalues: u30 (upval), u56 (upval), u73 (upval), log (upval), u82 (upval), u57 (upval)
                u30 = false

                if not pcall(u56, (u73())) then
                    log("[ServerQueue] state_listener_threw")
                end

                u82()
                u57()
            end)
        end
    end

    local function runDirect(a1, a2)
        -- Line: 705
        -- upvalues: u31 (val), transport (val), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val)
        -- upvalues: setStatus (val), callProtected (upval), log (val), u57 (ref)
        -- types: a1: table, a2: function
        table.insert(
            u31,
            function(a1_2)
                -- Line: 706
                -- upvalues: transport (upval), a1 (val), u17 (upval), u22 (upval), u21_2 (upval)
                -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), a2 (val), log (upval)
                -- types: a1_2: function
                transport.apply(
                    a1,
                    function(a1)
                        -- Line: 707
                        -- upvalues: u17 (upval), a1_2 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                        -- upvalues: setStatus (upval), callProtected (upval), a2 (upval), log (upval)
                        local v1, v2

                        if u17 then
                            a1_2()
                            return
                        end

                        if not a1.ok
                            or a1.result == nil
                            or a1.result.status == "contended" then
                            v1 = true

                            if a1.errorCode ~= -32601 then
                                v1 = false

                                if a1.errorCode == -32001 then
                                    v1 = true

                                    if a1.errorReason ~= "product" then
                                        v1 = a1.errorReason == "disabled"
                                    end
                                end
                            end

                            if v1 then
                                setStatus("disabled", (("apply_%*"):format(a1.errorCode)))
                            end
                        else
                            local snapshot = a1.result.snapshot

                            if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                if not u22 or not (snapshot.version <= u21_2) then
                                    applySnapshotData(snapshot)
                                end
                            end
                        end

                        v1, v2 = callProtected(a2, a1)
                        a1_2()

                        if not v1 then
                            log("[ServerQueue] direct_callback_threw")
                            error(v2, 0)
                        end
                    end
                )
            end
        )

        u57()
    end

    local function firstOutcome(a1) -- Line: 730
        local v1

        if a1.ok and a1.result ~= nil then
            if a1.result.status == "contended" then
                return "contended"
            end

            v1 = a1.result.results[1]

            if v1 ~= nil then
                return v1.outcome
            end

            return "ok"
        end

        v1 = true

        if a1.errorCode ~= -32601 then
            v1 = false

            if a1.errorCode == -32001 then
                v1 = true

                if a1.errorReason ~= "product" then
                    v1 = a1.errorReason == "disabled"
                end
            end
        end

        if v1 then
            return "disabled"
        end

        return "transport_error"
    end

    local function pushOutbox(a1, a2)
        -- Line: 746
        -- upvalues: u28_2 (val), newId (val), now (val), persistence (val), log (val), u56 (val), u73 (ref), u82 (ref)
        -- upvalues: u57 (ref)
        -- types: a2: boolean
        table.insert(
            u28_2,
            {key = newId(), op = a1, optimistic = a2, addedAtMs = now()}
        )

        if persistence ~= nil and not pcall(persistence.save, u28_2) then
            log("[ServerQueue] outbox_save_failed")
        end

        if not pcall(u56, (u73())) then
            log("[ServerQueue] state_listener_threw")
        end

        u82()
        u57()
    end

    local function findViewItem(a1) -- Line: 753; upvalues: projectItems (val); types: a1: string
        for i, j in (projectItems()) do
            if j.id == a1 then
                return j
            end
        end

        return nil
    end

    local function enqueue(a1)
        -- Line: 762
        -- upvalues: u20_2 (ref), newId (val), projectItems (val), u73 (ref), u27 (ref), encode (val), u32 (val)
        -- upvalues: u33 (val), pushOutbox (val)
        local err, success, v1, v2, v3

        if u20_2 == "disabled" then
            return false, "disabled"
        end

        local id = a1.id or newId()
        local v4 = projectItems()
        local v5 = nil

        for i, j in v4, v5 do
            if j.id == id then
                if j ~= nil then
                    return true, id
                end

                v2 = string.match(a1.text, "^%s*$") == nil
                v4 = false

                if a1.images ~= nil then
                    v4 = #a1.images > 0
                end

                v5 = false

                if a1.resources ~= nil then
                    v5 = #a1.resources > 0
                end

                if not v2 and not v4 and not v5 then
                    return false, "empty"
                end

                v3 = #u73().items

                if u27.maxItems <= v3 then
                    return false, "queue_full"
                end

                v3 = {id = id}
                v3.text = if a1.text == "" then nil else a1.text
                v3.resources = if a1.resources == nil then
                    nil
                else
                    if not (#a1.resources > 0) then nil else a1.resources
                v3.images = if a1.images == nil then
                    nil
                else
                    if not (#a1.images > 0) then nil else a1.images
                success, err = pcall(encode, v3)

                if success then
                    v1 = #err

                    if u27.maxItemBytes < v1 then
                        return false, "item_too_large"
                    end
                end

                if a1.clientCopy ~= nil then
                    u32[id] = a1.clientCopy
                end

                u33[id] = true
                pushOutbox(
                    {op = "add", item = v3},
                    true
                )

                return true, id
            end
        end

        if false then
            return true, id
        end

        v2 = string.match(a1.text, "^%s*$") == nil
        v4 = false

        if a1.images ~= nil then
            v4 = #a1.images > 0
        end

        v5 = false

        if a1.resources ~= nil then
            v5 = #a1.resources > 0
        end

        if not v2 and not v4 and not v5 then
            return false, "empty"
        end

        v3 = #u73().items

        if u27.maxItems <= v3 then
            return false, "queue_full"
        end

        v3 = {id = id}
        v3.text = if a1.text == "" then nil else a1.text
        v3.resources = if a1.resources == nil then
            nil
        else
            if not (#a1.resources > 0) then nil else a1.resources
        v3.images = if a1.images == nil then
            nil
        else
            if not (#a1.images > 0) then nil else a1.images
        success, err = pcall(encode, v3)

        if success then
            v1 = #err

            if u27.maxItemBytes < v1 then
                return false, "item_too_large"
            end
        end

        if a1.clientCopy ~= nil then
            u32[id] = a1.clientCopy
        end

        u33[id] = true
        pushOutbox(
            {op = "add", item = v3},
            true
        )

        return true, id
    end

    local function isUnsentAdd(a1) -- Line: 799; upvalues: u28_2 (val), u29 (ref); types: a1: string
        local op

        for i, j in u28_2 do
            op = j.op

            if op.op == "add"
                and op.item.id == a1
                and u29[j.key] ~= true
                and j.attempted ~= true then
                return j
            end
        end

        return nil
    end

    local function remove(a1)
        -- Line: 814
        -- upvalues: u20_2 (ref), isUnsentAdd (val), u28_2 (val), u32 (val), persistence (val), log (val), u56 (val)
        -- upvalues: u73 (ref), u82 (ref), projectItems (val), pushOutbox (val)
        -- types: a1: string
        local op, v1, v2

        if u20_2 == "disabled" then
            return
        end

        local v3 = isUnsentAdd(a1)

        if v3 == nil then
            for i, j in (projectItems()) do
                if j.id == a1 then
                    if j == nil then
                        return
                    end

                    pushOutbox(
                        {op = "remove", id = a1},
                        true
                    )

                    return
                end
            end

            if true then
                return
            end

            pushOutbox(
                {op = "remove", id = a1},
                true
            )

            return
        end

        for k, n in u28_2 do
            if n.key == v3.key then
                v2 = k

                if v2 ~= nil then
                    table.remove(u28_2, v2)
                end

                u32[a1] = nil
                v1 = 1

                while v1 <= #u28_2 do
                    op = u28_2[v1].op

                    if op.op ~= "move" or op.id ~= a1 then
                        v1 = v1 + 1
                    else
                        table.remove(u28_2, v1)
                    end
                end

                if persistence ~= nil and not pcall(persistence.save, u28_2) then
                    log("[ServerQueue] outbox_save_failed")
                end

                if not pcall(u56, (u73())) then
                    log("[ServerQueue] state_listener_threw")
                end

                u82()

                return
            end
        end

        v2 = nil

        if v2 ~= nil then
            table.remove(u28_2, v2)
        end

        u32[a1] = nil
        v1 = 1

        while v1 <= #u28_2 do
            op = u28_2[v1].op

            if op.op ~= "move" or op.id ~= a1 then
                v1 = v1 + 1
            else
                table.remove(u28_2, v1)
            end
        end

        if persistence ~= nil and not pcall(persistence.save, u28_2) then
            log("[ServerQueue] outbox_save_failed")
        end

        if not pcall(u56, (u73())) then
            log("[ServerQueue] state_listener_threw")
        end

        u82()
    end

    local function move(a1, a2)
        -- Line: 842
        -- upvalues: u20_2 (ref), projectItems (val), pushOutbox (val)
        -- types: a1: string, a2: number
        if u20_2 ~= "disabled" then
            for i, j in (projectItems()) do
                if j.id == a1 then
                    if j == nil then
                        return
                    end

                    pushOutbox(
                        {
                            op = "move",
                            id = a1,
                            toIndex = math.max(1, (math.floor(a2))),
                        },
                        true
                    )

                    return
                end
            end

            if false then
                pushOutbox(
                    {op = "move", id = a1, toIndex = math.max(1, (math.floor(a2)))},
                    true
                )
            end
        end
    end

    local function pause(a1, a2)
        -- Line: 849
        -- upvalues: u20_2 (ref), u31 (val), transport (val), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val)
        -- upvalues: setStatus (val), callProtected (upval), log (val), u57 (ref)
        -- types: a1: string, a2: function?
        if u20_2 ~= "active" then
            if a2 ~= nil then
                a2("disabled")
            end

            return
        end

        local u6 = {{op = "pause", reason = a1}}

        local function u8(a1) -- Line: 856; upvalues: a2 (val)
            if a2 ~= nil then
                local outcome, v1

                if not a1.ok or a1.result == nil then
                    v1 = true

                    if a1.errorCode ~= -32601 then
                        v1 = false

                        if a1.errorCode == -32001 then
                            v1 = true

                            if a1.errorReason ~= "product" then
                                v1 = a1.errorReason == "disabled"
                            end
                        end
                    end

                    outcome = if not v1 then "transport_error" else "disabled"
                elseif a1.result.status ~= "contended" then
                    v1 = a1.result.results[1]
                    outcome = if v1 == nil then "ok" else v1.outcome
                else
                    outcome = "contended"
                end

                a2(outcome)
            end
        end

        table.insert(
            u31,
            function(a1)
                -- Line: 706
                -- upvalues: transport (upval), u6 (val), u17 (upval), u22 (upval), u21_2 (upval)
                -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u8 (val), log (upval)
                -- types: a1: function
                transport.apply(
                    u6,
                    function(a1_2)
                        -- Line: 707
                        -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                        -- upvalues: setStatus (upval), callProtected (upval), u8 (upval), log (upval)
                        local v1, v2

                        if u17 then
                            a1()
                            return
                        end

                        if not a1_2.ok
                            or a1_2.result == nil
                            or a1_2.result.status == "contended" then
                            v1 = true

                            if a1_2.errorCode ~= -32601 then
                                v1 = false

                                if a1_2.errorCode == -32001 then
                                    v1 = true

                                    if a1_2.errorReason ~= "product" then
                                        v1 = a1_2.errorReason == "disabled"
                                    end
                                end
                            end

                            if v1 then
                                setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                            end
                        else
                            local snapshot = a1_2.result.snapshot

                            if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                if not u22 or not (snapshot.version <= u21_2) then
                                    applySnapshotData(snapshot)
                                end
                            end
                        end

                        v1, v2 = callProtected(u8, a1_2)
                        a1()

                        if not v1 then
                            log("[ServerQueue] direct_callback_threw")
                            error(v2, 0)
                        end
                    end
                )
            end
        )

        u57()
    end

    local function resume(a1)
        -- Line: 863
        -- upvalues: u20_2 (ref), u31 (val), transport (val), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val)
        -- upvalues: setStatus (val), callProtected (upval), log (val), u57 (ref)
        -- types: a1: function?
        if u20_2 ~= "active" then
            if a1 ~= nil then
                a1("disabled")
            end

            return
        end

        local u5 = {{op = "resume"}}

        local function u7(a1_2) -- Line: 870; upvalues: a1 (val)
            if a1 ~= nil then
                local outcome, v1

                if not a1_2.ok or a1_2.result == nil then
                    v1 = true

                    if a1_2.errorCode ~= -32601 then
                        v1 = false

                        if a1_2.errorCode == -32001 then
                            v1 = true

                            if a1_2.errorReason ~= "product" then
                                v1 = a1_2.errorReason == "disabled"
                            end
                        end
                    end

                    outcome = if not v1 then "transport_error" else "disabled"
                elseif a1_2.result.status ~= "contended" then
                    v1 = a1_2.result.results[1]
                    outcome = if v1 == nil then "ok" else v1.outcome
                else
                    outcome = "contended"
                end

                a1(outcome)
            end
        end

        table.insert(
            u31,
            function(a1)
                -- Line: 706
                -- upvalues: transport (upval), u5 (val), u17 (upval), u22 (upval), u21_2 (upval)
                -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u7 (val), log (upval)
                -- types: a1: function
                transport.apply(
                    u5,
                    function(a1_2)
                        -- Line: 707
                        -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                        -- upvalues: setStatus (upval), callProtected (upval), u7 (upval), log (upval)
                        local v1, v2

                        if u17 then
                            a1()
                            return
                        end

                        if not a1_2.ok
                            or a1_2.result == nil
                            or a1_2.result.status == "contended" then
                            v1 = true

                            if a1_2.errorCode ~= -32601 then
                                v1 = false

                                if a1_2.errorCode == -32001 then
                                    v1 = true

                                    if a1_2.errorReason ~= "product" then
                                        v1 = a1_2.errorReason == "disabled"
                                    end
                                end
                            end

                            if v1 then
                                setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                            end
                        else
                            local snapshot = a1_2.result.snapshot

                            if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                if not u22 or not (snapshot.version <= u21_2) then
                                    applySnapshotData(snapshot)
                                end
                            end
                        end

                        v1, v2 = callProtected(u7, a1_2)
                        a1()

                        if not v1 then
                            log("[ServerQueue] direct_callback_threw")
                            error(v2, 0)
                        end
                    end
                )
            end
        )

        u57()
    end

    local function resumeInOrder() -- Line: 879; upvalues: u20_2 (ref), pushOutbox (val)
        if u20_2 == "disabled" then
            return
        end

        pushOutbox(
            {op = "resume"},
            false
        )
    end

    local function takeForEdit(a1, a2)
        -- Line: 886
        -- upvalues: projectItems (val), isUnsentAdd (val), remove (val), u20_2 (ref), delay (val), u31 (val)
        -- upvalues: transport (val), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val), setStatus (val)
        -- upvalues: callProtected (upval), log (val), u57 (ref)
        -- types: a1: string, a2: function
        local attempt, u14, u46

        for i, j in (projectItems()) do
            if j.id == a1 then
                u14 = j

                if u14 == nil then
                    a2(nil, "not_found")
                    return
                end

                if isUnsentAdd(a1) ~= nil then
                    remove(a1)
                    a2(u14, "ok")

                    return
                end

                if u14.isPending then
                    a2(nil, "busy")
                    return
                end

                if u20_2 ~= "active" then
                    a2(nil, "disabled")
                    return
                end

                u46 = 0

                function attempt()
                    -- Line: 908
                    -- upvalues: u46 (ref), a1 (val), u20_2 (upval), delay (upval), attempt (val), a2 (val), u14 (val)
                    -- upvalues: u31 (upval), transport (upval), u17 (upval), u22 (upval), u21_2 (upval)
                    -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), log (upval)
                    -- upvalues: u57 (upval)
                    u46 = u46 + 1
                    local u2 = {{op = "remove", id = a1}}

                    local function u5(a1)
                        -- Line: 910
                        -- upvalues: u46 (upval), u20_2 (upval), delay (upval), attempt (upval), a2 (upval), u14 (upval)
                        local outcome, v1

                        if not a1.ok or a1.result == nil then
                            v1 = true

                            if a1.errorCode ~= -32601 then
                                v1 = false

                                if a1.errorCode == -32001 then
                                    v1 = true

                                    if a1.errorReason ~= "product" then
                                        v1 = a1.errorReason == "disabled"
                                    end
                                end
                            end

                            outcome = if not v1 then "transport_error" else "disabled"
                        elseif a1.result.status ~= "contended" then
                            v1 = a1.result.results[1]
                            outcome = if v1 == nil then "ok" else v1.outcome
                        else
                            outcome = "contended"
                        end

                        if outcome == "transport_error" and u46 < 3 and u20_2 == "active" then
                            delay(1, attempt)
                            return
                        end

                        if outcome ~= "ok" then
                            if outcome ~= "not_found" and outcome ~= "noop" then
                                a2(nil, outcome)
                                return
                            end

                            if not (u46 > 1) then
                                a2(nil, outcome)
                                return
                            end
                        end

                        a2(u14, "ok")
                    end

                    table.insert(
                        u31,
                        function(a1)
                            -- Line: 706
                            -- upvalues: transport (upval), u2 (val), u17 (upval), u22 (upval), u21_2 (upval)
                            -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u5 (val)
                            -- upvalues: log (upval)
                            -- types: a1: function
                            transport.apply(
                                u2,
                                function(a1_2)
                                    -- Line: 707
                                    -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval)
                                    -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval)
                                    -- upvalues: u5 (upval), log (upval)
                                    local v1, v2

                                    if u17 then
                                        a1()
                                        return
                                    end

                                    if not a1_2.ok
                                        or a1_2.result == nil
                                        or a1_2.result.status == "contended" then
                                        v1 = true

                                        if a1_2.errorCode ~= -32601 then
                                            v1 = false

                                            if a1_2.errorCode == -32001 then
                                                v1 = true

                                                if a1_2.errorReason ~= "product" then
                                                    v1 = a1_2.errorReason == "disabled"
                                                end
                                            end
                                        end

                                        if v1 then
                                            setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                                        end
                                    else
                                        local snapshot = a1_2.result.snapshot

                                        if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                            if not u22 or not (snapshot.version <= u21_2) then
                                                applySnapshotData(snapshot)
                                            end
                                        end
                                    end

                                    v1, v2 = callProtected(u5, a1_2)
                                    a1()

                                    if not v1 then
                                        log("[ServerQueue] direct_callback_threw")
                                        error(v2, 0)
                                    end
                                end
                            )
                        end
                    )

                    u57()
                end

                attempt()

                return
            end
        end

        u14 = nil

        if u14 == nil then
            a2(nil, "not_found")
            return
        end

        if isUnsentAdd(a1) ~= nil then
            remove(a1)
            a2(u14, "ok")

            return
        end

        if u14.isPending then
            a2(nil, "busy")
            return
        end

        if u20_2 ~= "active" then
            a2(nil, "disabled")
            return
        end

        u46 = 0

        function attempt()
            -- Line: 908
            -- upvalues: u46 (ref), a1 (val), u20_2 (upval), delay (upval), attempt (val), a2 (val), u14 (val)
            -- upvalues: u31 (upval), transport (upval), u17 (upval), u22 (upval), u21_2 (upval)
            -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), log (upval), u57 (upval)
            u46 = u46 + 1
            local u2 = {{op = "remove", id = a1}}

            local function u5(a1)
                -- Line: 910
                -- upvalues: u46 (upval), u20_2 (upval), delay (upval), attempt (upval), a2 (upval), u14 (upval)
                local outcome, v1

                if not a1.ok or a1.result == nil then
                    v1 = true

                    if a1.errorCode ~= -32601 then
                        v1 = false

                        if a1.errorCode == -32001 then
                            v1 = true

                            if a1.errorReason ~= "product" then
                                v1 = a1.errorReason == "disabled"
                            end
                        end
                    end

                    outcome = if not v1 then "transport_error" else "disabled"
                elseif a1.result.status ~= "contended" then
                    v1 = a1.result.results[1]
                    outcome = if v1 == nil then "ok" else v1.outcome
                else
                    outcome = "contended"
                end

                if outcome == "transport_error" and u46 < 3 and u20_2 == "active" then
                    delay(1, attempt)
                    return
                end

                if outcome ~= "ok" then
                    if outcome ~= "not_found" and outcome ~= "noop" then
                        a2(nil, outcome)
                        return
                    end

                    if not (u46 > 1) then
                        a2(nil, outcome)
                        return
                    end
                end

                a2(u14, "ok")
            end

            table.insert(
                u31,
                function(a1)
                    -- Line: 706
                    -- upvalues: transport (upval), u2 (val), u17 (upval), u22 (upval), u21_2 (upval)
                    -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u5 (val)
                    -- upvalues: log (upval)
                    -- types: a1: function
                    transport.apply(
                        u2,
                        function(a1_2)
                            -- Line: 707
                            -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                            -- upvalues: setStatus (upval), callProtected (upval), u5 (upval), log (upval)
                            local v1, v2

                            if u17 then
                                a1()
                                return
                            end

                            if not a1_2.ok
                                or a1_2.result == nil
                                or a1_2.result.status == "contended" then
                                v1 = true

                                if a1_2.errorCode ~= -32601 then
                                    v1 = false

                                    if a1_2.errorCode == -32001 then
                                        v1 = true

                                        if a1_2.errorReason ~= "product" then
                                            v1 = a1_2.errorReason == "disabled"
                                        end
                                    end
                                end

                                if v1 then
                                    setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                                end
                            else
                                local snapshot = a1_2.result.snapshot

                                if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                    if not u22 or not (snapshot.version <= u21_2) then
                                        applySnapshotData(snapshot)
                                    end
                                end
                            end

                            v1, v2 = callProtected(u5, a1_2)
                            a1()

                            if not v1 then
                                log("[ServerQueue] direct_callback_threw")
                                error(v2, 0)
                            end
                        end
                    )
                end
            )

            u57()
        end

        attempt()
    end

    local function claim(a1, a2, a3)
        -- Line: 929
        -- upvalues: newId (val), u20_2 (ref), delay (val), u31 (val), transport (val), u22 (ref), u21_2 (ref)
        -- upvalues: applySnapshotData (val), u57 (ref), u17 (ref), setStatus (val), callProtected (upval), log (val)
        -- types: a1: table, a2: boolean, a3: function
        local attempt
        local u4 = newId()

        if u20_2 ~= "active" then
            a3({ok = false, outcome = "disabled", claimId = u4})
            return
        end

        local u9 = 0

        function attempt()
            -- Line: 936
            -- upvalues: u9 (ref), u4 (val), a1 (val), a2 (val), u20_2 (upval), delay (upval), attempt (val)
            -- upvalues: u31 (upval), transport (upval), u22 (upval), u21_2 (upval), applySnapshotData (upval)
            -- upvalues: u57 (upval), a3 (val), u17 (upval), setStatus (upval), callProtected (upval), log (upval)
            u9 = u9 + 1
            local u2 = {{op = "claim", claimId = u4, ids = a1, sendNow = if not a2 then nil else true}}

            local function u12(a1)
                -- Line: 940
                -- upvalues: u9 (upval), u20_2 (upval), delay (upval), attempt (upval), u31 (upval), transport (upval)
                -- upvalues: u4 (upval), u22 (upval), u21_2 (upval), applySnapshotData (upval), u57 (upval), a3 (upval)
                local outcome, v1

                if not a1.ok or a1.result == nil then
                    v1 = true

                    if a1.errorCode ~= -32601 then
                        v1 = false

                        if a1.errorCode == -32001 then
                            v1 = true

                            if a1.errorReason ~= "product" then
                                v1 = a1.errorReason == "disabled"
                            end
                        end
                    end

                    outcome = if not v1 then "transport_error" else "disabled"
                elseif a1.result.status ~= "contended" then
                    v1 = a1.result.results[1]
                    outcome = if v1 == nil then "ok" else v1.outcome
                else
                    outcome = "contended"
                end

                if outcome == "transport_error" and u9 < 3 and u20_2 == "active" then
                    delay(1, attempt)
                    return
                end

                if outcome ~= "transport_error" and outcome ~= "contended" then
                    local result = if a1.result == nil then nil else a1.result

                    if outcome == "ok" and result ~= nil and result.claim ~= nil then
                        a3({ok = true, claim = result.claim, claimId = u4})
                        return
                    end

                    local v2 = if result == nil then nil else result.results[1]
                    a3({
                        ok = false,
                        outcome = outcome,
                        inflight = if v2 == nil then nil else v2.inflight,
                        claimId = u4,
                    })

                    return
                end

                if u20_2 == "active" then
                    table.insert(
                        u31,
                        function(a1)
                            -- Line: 951
                            -- upvalues: transport (upval), u4 (upval), u22 (upval), u21_2 (upval)
                            -- upvalues: applySnapshotData (upval)
                            -- types: a1: function
                            transport.apply(
                                {{op = "release", claimId = u4}},
                                function(a1_2)
                                    -- Line: 952
                                    -- upvalues: u22 (upval), u21_2 (upval), applySnapshotData (upval), a1 (val)
                                    if a1_2.ok
                                        and a1_2.result ~= nil
                                        and a1_2.result.status == "ok" then
                                        local snapshot = a1_2.result.snapshot

                                        if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                            if not u22 or not (snapshot.version <= u21_2) then
                                                applySnapshotData(snapshot)
                                            end
                                        end
                                    end

                                    a1()
                                end
                            )
                        end
                    )

                    u57()
                end

                a3({ok = false, outcome = outcome, claimId = u4})
            end

            table.insert(
                u31,
                function(a1)
                    -- Line: 706
                    -- upvalues: transport (upval), u2 (val), u17 (upval), u22 (upval), u21_2 (upval)
                    -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u12 (val)
                    -- upvalues: log (upval)
                    -- types: a1: function
                    transport.apply(
                        u2,
                        function(a1_2)
                            -- Line: 707
                            -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                            -- upvalues: setStatus (upval), callProtected (upval), u12 (upval), log (upval)
                            local v1, v2

                            if u17 then
                                a1()
                                return
                            end

                            if not a1_2.ok
                                or a1_2.result == nil
                                or a1_2.result.status == "contended" then
                                v1 = true

                                if a1_2.errorCode ~= -32601 then
                                    v1 = false

                                    if a1_2.errorCode == -32001 then
                                        v1 = true

                                        if a1_2.errorReason ~= "product" then
                                            v1 = a1_2.errorReason == "disabled"
                                        end
                                    end
                                end

                                if v1 then
                                    setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                                end
                            else
                                local snapshot = a1_2.result.snapshot

                                if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                    if not u22 or not (snapshot.version <= u21_2) then
                                        applySnapshotData(snapshot)
                                    end
                                end
                            end

                            v1, v2 = callProtected(u12, a1_2)
                            a1()

                            if not v1 then
                                log("[ServerQueue] direct_callback_threw")
                                error(v2, 0)
                            end
                        end
                    )
                end
            )

            u57()
        end

        attempt()
    end

    local function release(a1, a2)
        -- Line: 982
        -- upvalues: u20_2 (ref), u31 (val), transport (val), u17 (ref), u22 (ref), u21_2 (ref), applySnapshotData (val)
        -- upvalues: setStatus (val), callProtected (upval), log (val), u57 (ref)
        -- types: a1: string, a2: function?
        if u20_2 ~= "active" then
            if a2 ~= nil then
                a2("disabled")
            end

            return
        end

        local u6 = {{op = "release", claimId = a1}}

        local function u8(a1) -- Line: 989; upvalues: a2 (val)
            if a2 ~= nil then
                local outcome, v1

                if not a1.ok or a1.result == nil then
                    v1 = true

                    if a1.errorCode ~= -32601 then
                        v1 = false

                        if a1.errorCode == -32001 then
                            v1 = true

                            if a1.errorReason ~= "product" then
                                v1 = a1.errorReason == "disabled"
                            end
                        end
                    end

                    outcome = if not v1 then "transport_error" else "disabled"
                elseif a1.result.status ~= "contended" then
                    v1 = a1.result.results[1]
                    outcome = if v1 == nil then "ok" else v1.outcome
                else
                    outcome = "contended"
                end

                a2(outcome)
            end
        end

        table.insert(
            u31,
            function(a1)
                -- Line: 706
                -- upvalues: transport (upval), u6 (val), u17 (upval), u22 (upval), u21_2 (upval)
                -- upvalues: applySnapshotData (upval), setStatus (upval), callProtected (upval), u8 (val), log (upval)
                -- types: a1: function
                transport.apply(
                    u6,
                    function(a1_2)
                        -- Line: 707
                        -- upvalues: u17 (upval), a1 (val), u22 (upval), u21_2 (upval), applySnapshotData (upval)
                        -- upvalues: setStatus (upval), callProtected (upval), u8 (upval), log (upval)
                        local v1, v2

                        if u17 then
                            a1()
                            return
                        end

                        if not a1_2.ok
                            or a1_2.result == nil
                            or a1_2.result.status == "contended" then
                            v1 = true

                            if a1_2.errorCode ~= -32601 then
                                v1 = false

                                if a1_2.errorCode == -32001 then
                                    v1 = true

                                    if a1_2.errorReason ~= "product" then
                                        v1 = a1_2.errorReason == "disabled"
                                    end
                                end
                            end

                            if v1 then
                                setStatus("disabled", (("apply_%*"):format(a1_2.errorCode)))
                            end
                        else
                            local snapshot = a1_2.result.snapshot

                            if snapshot ~= nil and typeof(snapshot.version) == "number" then
                                if not u22 or not (snapshot.version <= u21_2) then
                                    applySnapshotData(snapshot)
                                end
                            end
                        end

                        v1, v2 = callProtected(u8, a1_2)
                        a1()

                        if not v1 then
                            log("[ServerQueue] direct_callback_threw")
                            error(v2, 0)
                        end
                    end
                )
            end
        )

        u57()
    end

    local function retryNow(a1)
        -- Line: 996
        -- upvalues: u17 (ref), u20_2 (ref), u41 (ref), u42 (ref), u44 (ref), u45 (ref), u46 (ref), u22 (ref)
        -- upvalues: u21_2 (ref), transport (val), u35 (ref), u18 (ref), now (val), applySnapshotData (val)
        -- upvalues: snapshotFromGet (val), log (val), u19 (ref), delay (val), refresh (val), u49 (ref), u56 (val)
        -- upvalues: u73 (ref), u82 (ref), emit (val), setStatus (val), u57 (ref)
        -- types: a1: string
        if not u17 and u20_2 ~= "disabled" then
            if u20_2 == "unavailable" then
                u20_2 = "active"
            end

            u41 = 0

            if u42 ~= nil then
                u42()

                u42 = nil
            end

            if not u17 and u20_2 == "active" then
                if not u44 then
                    u44 = true
                    local u19_2 = if not u22 then nil else u21_2

                    transport.get(
                        u19_2,
                        function(a1_2)
                            -- Line: 414
                            -- upvalues: u44 (upval), u17 (upval), u35 (upval), u19_2 (val), u18 (upval), u22 (upval)
                            -- upvalues: now (upval), applySnapshotData (upval), snapshotFromGet (upval), log (upval)
                            -- upvalues: u19 (upval), delay (upval), refresh (upval), u21_2 (upval), u49 (upval)
                            -- upvalues: u56 (upval), u73 (upval), u82 (upval), emit (upval), a1 (val)
                            -- upvalues: setStatus (upval), u20_2 (upval), u45 (upval), u46 (upval)
                            u44 = false

                            if u17 then
                                return
                            end

                            local v1 = false

                            if not a1_2.ok or a1_2.result == nil then
                                local v2 = true

                                if a1_2.errorCode ~= -32601 then
                                    v2 = false

                                    if a1_2.errorCode == -32001 then
                                        v2 = true

                                        if a1_2.errorReason ~= "product" then
                                            v2 = a1_2.errorReason == "disabled"
                                        end
                                    end
                                end

                                if v2 then
                                    u18 = nil
                                    setStatus("disabled", (("get_%*"):format(a1_2.errorCode)))

                                    if not pcall(u56, (u73())) then
                                        log("[ServerQueue] state_listener_threw")
                                    end

                                    u82()
                                elseif a1_2.errorCode == -32002 then
                                    u18 = nil
                                    v2 = ("get_%*"):format(a1_2.errorCode)

                                    if u20_2 ~= "unavailable" then
                                        u20_2 = "unavailable"
                                        log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                        emit({kind = "unavailable", reason = v2})
                                    end

                                    if not pcall(u56, (u73())) then
                                        log("[ServerQueue] state_listener_threw")
                                    end

                                    u82()
                                elseif a1_2.errorCode ~= -32005 then
                                    u18 = nil
                                    u35 = u35 + 1
                                    local v3 = u35

                                    log((("[ServerQueue] get_failed reason=%* code=%* failures=%*"):format(a1, a1_2.errorCode or "none", v3)))
                                else
                                    u18 = nil
                                    v2 = ("get_%*"):format(a1_2.errorCode)

                                    if u20_2 ~= "unavailable" then
                                        u20_2 = "unavailable"
                                        log((("[ServerQueue] status=unavailable reason=%*"):format(v2)))
                                        emit({kind = "unavailable", reason = v2})
                                    end

                                    if not pcall(u56, (u73())) then
                                        log("[ServerQueue] state_listener_threw")
                                    end

                                    u82()
                                end
                            else
                                u35 = 0
                                local result = a1_2.result
                                local v4 = false

                                if result.unchanged ~= true then
                                    v4 = false

                                    if u19_2 ~= nil then
                                        v4 = result.version < u19_2
                                    end
                                end

                                if not v4 then
                                    u18 = nil
                                end

                                if result.unchanged == true then
                                    u22 = true
                                else
                                    local v5

                                    if not v4 then
                                        v5 = snapshotFromGet(result)
                                        v1 = if v5 == nil then
                                            false
                                        else
                                            if typeof(v5.version) == "number" then
                                                if not u22 then
                                                    applySnapshotData(v5)
                                                else
                                                    if not (v5.version <= u21_2) then
                                                        applySnapshotData(v5)
                                                    else
                                                        false
                                            else
                                                false
                                    else
                                        v5 = now()

                                        if u18 == nil then
                                            u18 = v5
                                        end

                                        if not (6 <= (v5 - u18) / 1000) then
                                            log((("[ServerQueue] older_read version=%* have=%*"):format(result.version, u19_2)))

                                            if u19 == nil then
                                                u19 = delay(
                                                    1.5,
                                                    function()
                                                        -- Line: 445
                                                        -- upvalues: u19 (upval), u17 (upval), refresh (upval)
                                                        u19 = nil

                                                        if not u17 then
                                                            refresh("older_read")
                                                        end
                                                    end
                                                )
                                            end
                                        else
                                            u18 = nil
                                            v1 = applySnapshotData((snapshotFromGet(result)))

                                            log((("[ServerQueue] reset version=%* was=%*"):format(result.version, u19_2)))
                                        end
                                    end
                                end

                                u49 = if not v1 then u49 + 1 else 0

                                if not pcall(u56, (u73())) then
                                    log("[ServerQueue] state_listener_threw")
                                end

                                u82()
                                emit({kind = "synced", reason = a1, changed = v1})
                            end

                            if u45 then
                                u45 = false
                                refresh(u46)
                            end
                        end
                    )
                else
                    u45 = true
                    u46 = a1
                end
            end

            u57()
        end
    end

    if persistence ~= nil then
        local success, err = pcall(persistence.load)

        if success and typeof(err) == "table" then
            local v2 = u20.itemTtlSeconds * 1000
            local v3 = now()

            for i, j in err do
                if v3 - j.addedAtMs <= v2 then
                    table.insert(u28_2, j)
                end
            end

            if #u28_2 ~= #err
                and persistence ~= nil
                and not pcall(persistence.save, u28_2) then
                log("[ServerQueue] outbox_save_failed")
            end
        end
    end

    u56(u73())

    return {
        getState = v1,
        subscribeEvents = function(a1) -- Line: 1029; upvalues: u40 (ref), u39 (ref); types: a1: function
            u40 = u40 + 1
            local u3 = u40
            u39[u3] = a1

            return function() -- Line: 1033; upvalues: u39 (upval), u3 (val)
                u39[u3] = nil
            end
        end,
        enqueue = enqueue,
        remove = remove,
        move = move,
        pause = pause,
        resume = resume,
        resumeInOrder = resumeInOrder,
        takeForEdit = takeForEdit,
        claim = claim,
        release = release,
        refresh = refresh,
        retryNow = retryNow,
        setPollContext = function(a1) -- Line: 1048; upvalues: u47 (ref), u82 (ref), u57 (ref)
            u47 = a1
            u82()
            u57()
        end,
        getServerNow = function() -- Line: 1054; upvalues: now (val), u34 (ref)
            return now() + u34
        end,
        wasEnqueuedHere = function(a1) -- Line: 1057; upvalues: u33 (val); types: a1: string
            return u33[a1] == true
        end,
        getClientCopy = function(a1) -- Line: 1060; upvalues: u32 (val); types: a1: string
            return u32[a1]
        end,
        destroy = function() -- Line: 1063; upvalues: u17 (ref), u42 (ref), u19 (ref), u48 (ref), u39 (ref)
            u17 = true

            if u42 ~= nil then
                u42()

                u42 = nil
            end

            if u19 ~= nil then
                u19()

                u19 = nil
            end

            if u48 ~= nil then
                u48()

                u48 = nil
            end

            u39 = {}
        end,
    }
end