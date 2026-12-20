-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Queue.createMockQueueServer
-- Decompile time: 45.19 ms

local v1
local HttpService = game:GetService("HttpService")

require(script.Parent.Parent.types)
require(script.Parent.mockQueueServerTypes)

local function clone(a1) -- Line: 51; upvalues: HttpService (val)
    return HttpService:JSONDecode((HttpService:JSONEncode(a1)))
end

local function isValidId(a1) -- Line: 55
    local v1 = false

    if typeof(a1) == "string" then
        v1 = false

        if string.match(a1, "^[%w_%-]+$") ~= nil then
            v1 = false

            if #a1 >= 1 then
                v1 = #a1 <= 64
            end
        end
    end

    return v1
end

return function(a1) -- Line: 59; upvalues: clone (val), HttpService (val); types: a1: table?
    local u1 = 0
    local now = if a1 == nil then nil else if a1.now == nil then nil else a1.now

    local function now_2() -- Line: 62; upvalues: now (val), u1 (ref)
        return (if now == nil then 1800000000000 else now()) + u1
    end

    local u9 = {paused = false, items = {}, sent = {}}
    local u12 = 0
    local u13 = false
    local u14 = "ok"
    local u15 = {get = {}, apply = {}}
    local u18 = 0
    local u19 = {get = 0, apply = 0}
    local u20 = {}
    local u21 = nil
    local u22 = {}
    local v1 = {}

    local function addSent(a1) -- Line: 81; upvalues: u9 (val); types: a1: table
        for i, j in a1 do
            table.insert(u9.sent, j)
        end

        while true do
            if not (#u9.sent > 100) then
                break
            end

            table.remove(u9.sent, 1)
        end
    end

    local function isSent(a1) -- Line: 90; upvalues: u9 (val); types: a1: string
        return table.find(u9.sent, a1) ~= nil
    end

    local function isClaimed(a1) -- Line: 94; upvalues: u9 (val); types: a1: string
        local v1 = false

        if u9.inflight ~= nil then
            v1 = table.find(u9.inflight.itemIds, a1) ~= nil
        end

        return v1
    end

    local function findItem(a1) -- Line: 98; upvalues: u9 (val); types: a1: string
        for i, j in u9.items do
            if j.id == a1 then
                return i, j
            end
        end

        return nil, nil
    end

    local function expire() -- Line: 107; upvalues: u9 (val), now (val), u1 (ref)
        local v1, v2
        local v3 = 1

        while v3 <= #u9.items do
            v1 = u9.items[v3]
            v2 = (if now == nil then 1800000000000 else now()) + u1 - (v1.addedAt or 0)

            if not (v2 > 86400000) then
                v3 = v3 + 1
            else
                v2 = false

                if u9.inflight ~= nil then
                    v2 = table.find(u9.inflight.itemIds, v1.id) ~= nil
                end

                if v2 then
                    v3 = v3 + 1
                else
                    table.remove(u9.items, v3)
                end
            end
        end
    end

    local function resolve() -- Line: 120; upvalues: u9 (val), now (val), u1 (ref)
        local inflight = u9.inflight

        if inflight ~= nil
            and inflight.state == "claimed"
            and 30000 < (if now == nil then 1800000000000 else now()) + u1 - inflight.claimedAt then
            u9.inflight = nil
            return true
        end

        return false
    end

    local function accept(a1)
        -- Line: 129
        -- upvalues: u9 (val), addSent (val), now (val), u1 (ref)
        -- types: a1: string
        local inflight = u9.inflight

        if inflight ~= nil and inflight.claimId == a1 then
            local v1 = {}

            for i, j in u9.items do
                if table.find(inflight.itemIds, j.id) == nil then
                    table.insert(v1, j)
                end
            end

            u9.items = v1
            addSent(inflight.itemIds)

            u9.accepted = {claimId = a1, at = (if now == nil then 1800000000000 else now()) + u1}
            u9.inflight = nil
        end
    end

    local function snapshot()
        -- Line: 146
        -- upvalues: u9 (val), now (val), u1 (ref), clone (upval), u12 (ref), HttpService (upval)
        local v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in u9.items, v3, v4 do
            v1 = false

            if u9.inflight ~= nil then
                v1 = table.find(u9.inflight.itemIds, j.id) ~= nil
            end

            if not v1
                and (if now == nil then 1800000000000 else now()) + u1 - (j.addedAt or 0) <= 86400000 then
                table.insert(v2, (clone(j)))
            end
        end

        local inflight = u9.inflight
        v3 = {version = u12, items = v2}

        if inflight == nil then
            v4 = nil
        else
            v4 = {claimId = inflight.claimId}
            v4.itemIds = HttpService:JSONDecode((HttpService:JSONEncode(inflight.itemIds)))
            v4.state = inflight.state
            v4.claimedAt = inflight.claimedAt
        end

        v3.inflight = v4
        v3.paused = u9.paused
        v3.pauseReason = if not u9.paused then nil else u9.pauseReason
        v3.limits = {maxItems = 20, maxItemBytes = 40000, maxBatch = 1, itemTtlSeconds = 86400}
        v3.serverTime = (if now == nil then 1800000000000 else now()) + u1

        return v3
    end

    local function dispatchNext(a1)
        -- Line: 178
        -- upvalues: u21 (ref), u14 (ref), u9 (val), now (val), u1 (ref), expire (val), u22 (ref), accept (val)
        -- upvalues: u12 (ref), u13 (ref), HttpService (upval)
        -- types: a1: string
        local v1 = u21

        if v1 ~= nil and u14 == "ok" and v1.isIdle(a1) then
            local inflight = u9.inflight

            if inflight ~= nil
                and inflight.state == "claimed"
                and 30000 < (if now == nil then 1800000000000 else now()) + u1 - inflight.claimedAt then
                u9.inflight = nil
            end

            expire()

            if not u9.paused and u9.inflight == nil then
                local v2 = u9.items[1]

                if v2 == nil then
                    return false
                end

                local v3 = ("srv-%*"):format(#u22 + 1)
                table.insert(u22, v3)

                u9.inflight = {
                    state = "claimed",
                    sendNow = false,
                    claimId = v3,
                    itemIds = {v2.id},
                    claimedAt = (if now == nil then 1800000000000 else now()) + u1,
                }
                accept(v3)

                u12 = u12 + 1
                u13 = true

                v1.start(a1, HttpService:JSONDecode((HttpService:JSONEncode(v2))), v3)

                return true
            end

            return false
        end

        return false
    end

    local function sessionError() -- Line: 208; upvalues: u14 (ref)
        if u14 == "notfound" then
            return {code = -32002, message = "session not found"}
        end

        if u14 == "gone" then
            return {code = -32005, message = "session is closed"}
        end

        if u14 == "disabled" then
            return {
                code = -32001,
                message = "server prompt queue is not available: disabled",
                data = {reason = "disabled"},
            }
        end

        if u14 == "cohort_unavailable" then
            return {
                code = -32001,
                message = "server prompt queue is not available: cohort_unavailable",
                data = {reason = "cohort_unavailable"},
            }
        end

        if u14 == "product" then
            return {
                code = -32001,
                message = "server prompt queue is not available: product",
                data = {reason = "product"},
            }
        end

        if u14 == "unrouted" then
            return {code = -32601, message = "Method not found"}
        end

        return nil
    end

    local function takeFailure(a1) -- Line: 237; upvalues: u15 (val); types: a1: string
        local v1 = u15[a1]
        local v2 = v1[1]

        if v2 == nil then
            return false, nil
        end

        v2.times = v2.times - 1

        if v2.times <= 0 then
            table.remove(v1, 1)
        end

        return true, v2.error
    end

    local function validateItem(a1) -- Line: 250; upvalues: HttpService (upval)
        local text = a1.text
        local resources = a1.resources
        local images = a1.images

        if text ~= nil and typeof(text) ~= "string" then
            return "invalid_item"
        end

        local v1 = if typeof(resources) ~= "table" then 0 else #resources
        local v2 = if typeof(images) ~= "table" then 0 else #images

        if text ~= nil and text ~= "" then
            if text ~= nil and #text > 65536 then
                return "item_too_large"
            end

            if not (v1 > 8) and not (v2 > 2) then
                if v2 > 0 then
                    for i, j in images do
                        if typeof(j) == "table"
                            and typeof(j.uri) == "string"
                            and string.match(j.uri, "^rbxassetid://%d+$") ~= nil then
                            continue
                        end

                        return "invalid_item"
                    end
                end

                if #HttpService:JSONEncode(a1) > 40000 then
                    return "item_too_large"
                end

                return nil
            end

            return "invalid_item"
        end

        if v1 == 0 and v2 == 0 then
            return "invalid_item"
        end

        if text ~= nil and #text > 65536 then
            return "item_too_large"
        end

        if not (v1 > 8) and not (v2 > 2) then
            if v2 > 0 then
                for k, n in images do
                    if typeof(n) == "table"
                        and typeof(n.uri) == "string"
                        and string.match(n.uri, "^rbxassetid://%d+$") ~= nil then
                        continue
                    end

                    return "invalid_item"
                end
            end

            if #HttpService:JSONEncode(a1) > 40000 then
                return "item_too_large"
            end

            return nil
        end

        return "invalid_item"
    end

    local function opAdd(a1)
        -- Line: 285
        -- upvalues: u9 (val), validateItem (val), HttpService (upval), now (val), u1 (ref)
        local item = a1.item
        local id = item.id
        local v1 = false

        if u9.inflight ~= nil then
            v1 = table.find(u9.inflight.itemIds, id) ~= nil
        end

        if not v1 then
            v1 = table.find(u9.sent, id) ~= nil

            if not v1 then
                local items_2
                local v2 = nil

                for i, j in u9.items, nil, v2 do
                    if j.id == id then
                        if i ~= nil then
                            return "noop"
                        end

                        v1 = validateItem(item)

                        if v1 ~= nil then
                            return v1
                        end

                        if #u9.items >= 20 then
                            return "queue_full"
                        end

                        items_2 = u9.items
                        v2 = {id = id}
                        v2.text = if item.text == nil then
                            nil
                        else
                            if item.text == "" then nil else item.text
                        v2.resources = if typeof(item.resources) ~= "table"
                            or not (#item.resources > 0) then
                            nil
                        else
                            HttpService:JSONDecode((HttpService:JSONEncode(item.resources)))
                        v2.images = if typeof(item.images) ~= "table"
                            or not (#item.images > 0) then
                            nil
                        else
                            HttpService:JSONDecode((HttpService:JSONEncode(item.images)))
                        v2.addedAt = (if now == nil then 1800000000000 else now()) + u1

                        table.insert(items_2, v2)

                        return "ok"
                    end
                end

                if false then
                    return "noop"
                end

                v1 = validateItem(item)

                if v1 ~= nil then
                    return v1
                end

                if #u9.items >= 20 then
                    return "queue_full"
                end

                items_2 = u9.items
                v2 = {id = id}
                v2.text = if item.text == nil then
                    nil
                else
                    if item.text == "" then nil else item.text
                v2.resources = if typeof(item.resources) ~= "table"
                    or not (#item.resources > 0) then
                    nil
                else
                    HttpService:JSONDecode((HttpService:JSONEncode(item.resources)))
                v2.images = if typeof(item.images) ~= "table" or not (#item.images > 0) then
                    nil
                else
                    HttpService:JSONDecode((HttpService:JSONEncode(item.images)))
                v2.addedAt = (if now == nil then 1800000000000 else now()) + u1

                table.insert(items_2, v2)

                return "ok"
            end
        end

        return "already_sent"
    end

    local function opRemove(a1) -- Line: 313; upvalues: u9 (val), addSent (val)
        local v1 = false

        if u9.inflight ~= nil then
            v1 = table.find(u9.inflight.itemIds, a1.id) ~= nil
        end

        if v1 then
            return "already_sent"
        end

        for i, j in u9.items do
            if j.id == a1.id then
                if i == nil then
                    if table.find(u9.sent, a1.id) ~= nil then
                        return "noop"
                    end

                    return "not_found"
                end

                table.remove(u9.items, v1)
                addSent({a1.id})

                return "ok"
            end
        end

        if true then
            if table.find(u9.sent, a1.id) ~= nil then
                return "noop"
            end

            return "not_found"
        end

        table.remove(u9.items, v1)
        addSent({a1.id})

        return "ok"
    end

    local function opMove(a1) -- Line: 326; upvalues: u9 (val)
        local v1, v2, v3
        local v4 = false

        if u9.inflight ~= nil then
            v4 = table.find(u9.inflight.itemIds, a1.id) ~= nil
        end

        if v4 then
            return "already_sent"
        end

        local v5 = nil
        local v6 = nil

        for i, j in u9.items, v5, v6 do
            if j.id == a1.id then
                if i == nil then
                    return "not_found"
                end

                v4 = {}
                v1 = {}
                v5 = nil
                v6 = nil

                for k, n in u9.items, v5, v6 do
                    v3 = false

                    if u9.inflight ~= nil then
                        v3 = table.find(u9.inflight.itemIds, n.id) ~= nil
                    end

                    if not v3 then
                        table.insert(v4, k)
                        table.insert(v1, n)
                    end
                end

                v2 = 0

                for m, i5 in v1 do
                    if i5.id == v7.id then
                        v2 = m
                    end
                end

                v5 = math.clamp(v7.toIndex, 1, #v1)

                if v2 == v5 then
                    return "noop"
                end

                table.insert(v1, v5, (table.remove(v1, v2)))

                for i6, i7 in v4 do
                    u9.items[i7] = v1[i6]
                end

                return "ok"
            end
        end

        if true then
            return "not_found"
        end

        v4 = {}
        v1 = {}
        v5 = nil
        v6 = nil

        for i8, i9 in u9.items, v5, v6 do
            v3 = false

            if u9.inflight ~= nil then
                v3 = table.find(u9.inflight.itemIds, i9.id) ~= nil
            end

            if not v3 then
                table.insert(v4, i8)
                table.insert(v1, i9)
            end
        end

        v2 = 0

        for i10, i11 in v1 do
            if i11.id == v7.id then
                v2 = i10
            end
        end

        v5 = math.clamp(v7.toIndex, 1, #v1)

        if v2 == v5 then
            return "noop"
        end

        table.insert(v1, v5, (table.remove(v1, v2)))

        for i12, i13 in v4 do
            u9.items[i13] = v1[i12]
        end

        return "ok"
    end

    local function opClaim(a1) -- Line: 359; upvalues: u9 (val), now (val), u1 (ref)
        local inflight = u9.inflight

        if inflight ~= nil and inflight.claimId == a1.claimId then
            return "ok", inflight
        end

        if inflight ~= nil then
            return "busy", inflight
        end

        if u9.accepted ~= nil and u9.accepted.claimId == a1.claimId then
            return "already_sent", nil
        end

        local ids = a1.ids

        if #ids > 1 then
            return "batch_too_large", nil
        end

        local v1 = a1.sendNow == true

        if u9.paused and not v1 then
            return "paused", nil
        end

        local v2 = nil
        local v3 = nil

        for i, j in ids, v2, v3 do
            for k, n in u9.items do
                if n.id == j then
                    if k == nil and table.find(u9.sent, j) ~= nil then
                        return "already_sent", nil
                    end

                    break
                end
            end

            if table.find(u9.sent, j) ~= nil then
                return "already_sent", nil
            end
        end

        v2 = nil
        v3 = nil

        for m, i5 in ids, v2, v3 do
            for i6, i7 in u9.items do
                if i7.id == i5 then
                    if i6 == nil then
                        return "not_found", nil
                    end

                    break
                end
            end

            if true then
                return "not_found", nil
            end
        end

        local v4 = {}

        for i8, i9 in u9.items do
            if table.find(ids, i9.id) ~= nil then
                table.insert(v4, i9.id)
            end
        end

        v2 = {
            state = "claimed",
            claimId = a1.claimId,
            itemIds = v4,
            claimedAt = (if now == nil then 1800000000000 else now()) + u1,
            sendNow = v1,
        }
        u9.inflight = v2

        return "ok", v2
    end

    local function opRelease(a1) -- Line: 405; upvalues: u9 (val)
        local inflight = u9.inflight

        if inflight ~= nil and inflight.claimId == a1.claimId then
            if inflight.state == "submitting" then
                return "claim_submitting"
            end

            u9.inflight = nil

            return "ok"
        end

        return "claim_not_found"
    end

    local function validateOps(a1) -- Line: 417
        if typeof(a1) == "table" and not (#a1 < 1) and not (#a1 > 20) then
            local claimId, claimId_2, id, id_2, id_3, op, v1
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if (if typeof(j) ~= "table" then nil else j.op) == "add" then
                    if typeof(j.item) == "table" then
                        id = j.item.id
                        v1 = false

                        if typeof(id) == "string" then
                            v1 = false

                            if string.match(id, "^[%w_%-]+$") ~= nil then
                                v1 = false

                                if #id >= 1 then
                                    v1 = #id <= 64
                                end
                            end
                        end

                        if v1 then
                            continue
                        end
                    end

                    return {code = -32602, message = ("ops[%*]: add needs item.id"):format(i - 1)}
                end

                if op ~= "remove" then
                    if op == "move" then
                        id_3 = j.id
                        v1 = false

                        if typeof(id_3) == "string" then
                            v1 = false

                            if string.match(id_3, "^[%w_%-]+$") ~= nil then
                                v1 = false

                                if #id_3 >= 1 then
                                    v1 = #id_3 <= 64
                                end
                            end
                        end

                        if v1 and typeof(j.toIndex) == "number" then
                            continue
                        end

                        return {
                            code = -32602,
                            message = ("ops[%*]: move needs id and toIndex"):format(i - 1),
                        }
                    end

                    if op ~= "pause" then
                        if op ~= "resume" then
                            if op == "claim" then
                                claimId = j.claimId
                                v1 = false

                                if typeof(claimId) == "string" then
                                    v1 = false

                                    if string.match(claimId, "^[%w_%-]+$") ~= nil then
                                        v1 = false

                                        if #claimId >= 1 then
                                            v1 = #claimId <= 64
                                        end
                                    end
                                end

                                if v1 and typeof(j.ids) == "table" and not (#j.ids < 1) then
                                    continue
                                end

                                return {
                                    code = -32602,
                                    message = ("ops[%*]: claim needs claimId and ids"):format(i - 1),
                                }
                            end

                            if op ~= "release" then
                                return {code = -32602, message = ("ops[%*]: unknown op"):format(i - 1)}
                            else
                                claimId_2 = j.claimId
                                v1 = false

                                if typeof(claimId_2) == "string" then
                                    v1 = false

                                    if string.match(claimId_2, "^[%w_%-]+$") ~= nil then
                                        v1 = false

                                        if #claimId_2 >= 1 then
                                            v1 = #claimId_2 <= 64
                                        end
                                    end
                                end

                                if not v1 then
                                    return {
                                        code = -32602,
                                        message = ("ops[%*]: release needs claimId"):format(i - 1),
                                    }
                                end
                            end
                        end
                    elseif j.reason ~= "failed" and j.reason ~= "stopped" then
                        return {code = -32602, message = ("ops[%*]: pause needs a reason"):format(i - 1)}
                    end
                else
                    id_2 = j.id
                    v1 = false

                    if typeof(id_2) == "string" then
                        v1 = false

                        if string.match(id_2, "^[%w_%-]+$") ~= nil then
                            v1 = false

                            if #id_2 >= 1 then
                                v1 = #id_2 <= 64
                            end
                        end
                    end

                    if not v1 then
                        return {code = -32602, message = ("ops[%*]: remove needs id"):format(i - 1)}
                    end
                end
            end

            return nil
        end

        return {code = -32602, message = "ops must hold 1 to 20 ops"}
    end

    v1.doc = u9

    function v1.getVersion() -- Line: 457; upvalues: u12 (ref)
        return u12
    end

    function v1.get(a1)
        -- Line: 461
        -- upvalues: u19 (val), u15 (val), sessionError (val), u12 (ref), u13 (ref), u9 (val), now (val), u1 (ref)
        -- upvalues: dispatchNext (val), snapshot (val)
        local error, v1, v2
        u19.get = u19.get + 1
        local get = u15.get
        local v3 = get[1]

        if v3 ~= nil then
            v3.times = v3.times - 1

            if v3.times <= 0 then
                table.remove(get, 1)
            end

            v1 = true
            error = v3.error
        else
            v1 = false
            error = nil
        end

        if v1 then
            return nil, error or {code = -32603, message = "internal error"}
        end

        local v4 = sessionError()

        if v4 ~= nil then
            return nil, v4
        end

        v3 = u12

        if u13 then
            local inflight = u9.inflight

            if inflight == nil
                or inflight.state ~= "claimed"
                or not (30000
                    < (if now == nil then 1800000000000 else now()) + u1 - inflight.claimedAt) then
                v2 = false
            else
                u9.inflight = nil
                v2 = true
            end

            if v2 then
                u12 = u12 + 1
            end
        end

        if a1.sinceVersion == nil and typeof(a1.sessionId) == "string" then
            dispatchNext(a1.sessionId)
        end

        v2 = u12 ~= v3

        if a1.sinceVersion ~= nil and a1.sinceVersion == u12 and not v2 then
            return {unchanged = true, version = u12}, nil
        end

        local v5 = snapshot()
        v5.unchanged = false

        return v5, nil
    end

    function v1.apply(a1)
        -- Line: 488
        -- upvalues: u19 (val), u20 (val), clone (upval), u15 (val), sessionError (val), validateOps (val), u18 (ref)
        -- upvalues: u12 (ref), snapshot (val), u9 (val), now (val), u1 (ref), expire (val), opAdd (val), opRemove (val)
        -- upvalues: opMove (val), opClaim (val), HttpService (upval), u13 (ref), dispatchNext (val)
        local error, inflight_2, v1, v2, v3, v4, v5, v6, v7
        u19.apply = u19.apply + 1

        table.insert(
            u20,
            (clone(
                a1.ops or {}
            ))
        )

        local apply = u15.apply
        local v8 = apply[1]

        if v8 ~= nil then
            v8.times = v8.times - 1

            if v8.times <= 0 then
                table.remove(apply, 1)
            end

            v1 = true
            error = v8.error
        else
            v1 = false
            error = nil
        end

        if v1 then
            return nil, error or {code = -32603, message = "internal error"}
        end

        local v9 = sessionError()

        if v9 ~= nil then
            return nil, v9
        end

        v8 = validateOps(a1.ops)

        if v8 ~= nil then
            return nil, v8
        end

        if u18 > 0 then
            u18 = u18 - 1
            return {status = "contended", version = u12, results = {}, snapshot = snapshot()}, nil
        end

        local inflight = u9.inflight

        if inflight == nil
            or inflight.state ~= "claimed"
            or not (30000 < (if now == nil then 1800000000000 else now()) + u1 - inflight.claimedAt) then
            v7 = false
        else
            u9.inflight = nil
            v7 = true
        end

        expire()

        local v10 = {}
        local v11 = nil
        local v12 = nil
        local v13 = nil
        local v14 = a1

        for i, j in a1.ops, v12, v13 do
            v3 = nil

            if j.op == "add" then
                v2 = opAdd(j)
            elseif j.op == "remove" then
                v2 = opRemove(j)
            elseif j.op == "move" then
                v2 = opMove(j)
            elseif j.op ~= "pause" then
                if j.op ~= "resume" then
                    if j.op ~= "claim" then
                        inflight_2 = u9.inflight

                        if inflight_2 == nil or inflight_2.claimId ~= j.claimId then
                            v2 = "claim_not_found"
                        elseif inflight_2.state ~= "submitting" then
                            u9.inflight = nil
                            v2 = "ok"
                        else
                            v2 = "claim_submitting"
                        end
                    else
                        v5, v6 = opClaim(j)
                        v2 = v5
                        v4 = v6

                        if v2 == "busy" then
                            v3 = v4
                        elseif v2 == "ok" then
                            v11 = v4
                        end
                    end
                elseif u9.paused then
                    u9.paused = false
                    u9.pauseReason = nil
                    v2 = "ok"
                else
                    v2 = "noop"
                end
            elseif not u9.paused then
                u9.paused = true
                u9.pauseReason = j.reason
                v2 = "ok"
            else
                v2 = "noop"
            end

            if v2 == "ok" then
                v7 = true
            end

            v4 = {op = i - 1, outcome = v2}

            if v3 ~= nil then
                v4.inflight = {
                    claimId = v3.claimId,
                    itemIds = HttpService:JSONDecode((HttpService:JSONEncode(v3.itemIds))),
                    state = v3.state,
                    claimedAt = v3.claimedAt,
                }
            end

            table.insert(v10, v4)
        end

        if v7 then
            u12 = u12 + 1
            u13 = true
        end

        local v15 = false
        v13 = nil
        local v16 = nil

        for k, n in v14.ops, v13, v16 do
            if n.op == "add" or n.op == "resume" then
                v15 = true
            end
        end

        if v15 and typeof(v14.sessionId) == "string" then
            dispatchNext(v14.sessionId)
        end

        v12 = nil

        if v11 ~= nil then
            v13 = {}

            for m, i5 in u9.items do
                if table.find(v11.itemIds, i5.id) ~= nil then
                    table.insert(v13, (clone(i5)))
                end
            end

            v12 = {
                claimId = v11.claimId,
                itemIds = HttpService:JSONDecode((HttpService:JSONEncode(v11.itemIds))),
                items = v13,
            }
        end

        return {
            status = "ok",
            version = u12,
            results = v10,
            claim = v12,
            snapshot = snapshot(),
        }, nil
    end

    function v1.beginSubmitting(a1)
        -- Line: 588
        -- upvalues: u9 (val), now (val), u1 (ref), u12 (ref)
        -- types: a1: string
        local inflight = u9.inflight

        if inflight ~= nil and inflight.claimId == a1 and inflight.state == "claimed" then
            inflight.state = "submitting"
            inflight.submittingAt = (if now == nil then 1800000000000 else now()) + u1
            u12 = u12 + 1
        end
    end

    function v1.submitClaim(a1, a2)
        -- Line: 598
        -- upvalues: u9 (val), u12 (ref), accept (val), u13 (ref)
        -- types: a1: string, a2: table?
        local inflight = u9.inflight

        if inflight == nil then
            if u9.accepted ~= nil and u9.accepted.claimId == a1 then
                return nil
            end

            return "claim_not_found"
        end

        if inflight.claimId ~= a1 then
            return "claim_not_found"
        end

        if inflight.state == "submitting" then
            return "claim_submitting"
        end

        local v1 = true

        if a2 ~= nil then
            v1 = a2.idle ~= false
        end

        if not v1 and not inflight.sendNow then
            u9.inflight = nil
            u12 = u12 + 1

            return "not_idle"
        end

        accept(a1)

        u12 = u12 + 1
        u13 = true

        return nil
    end

    function v1.hasPending() -- Line: 624; upvalues: u9 (val)
        local v1 = true

        if not (#u9.items > 0) then
            v1 = u9.inflight ~= nil
        end

        return v1
    end

    function v1.setServerDispatch(a1) -- Line: 628; upvalues: u21 (ref)
        u21 = a1
    end

    v1.dispatchNext = dispatchNext

    function v1.serverPause(a1) -- Line: 634; upvalues: u9 (val), u12 (ref), u13 (ref); types: a1: string
        if not u9.paused then
            u9.paused = true
            u9.pauseReason = a1
            u12 = u12 + 1
            u13 = true
        end
    end

    function v1.getServerClaims() -- Line: 643; upvalues: u22 (ref)
        return u22
    end

    function v1.mutate(a1) -- Line: 647; upvalues: u9 (val), u12 (ref), u13 (ref); types: a1: function
        a1(u9)

        u12 = u12 + 1
        u13 = true
    end

    function v1.failNext(a1, a2, a3) -- Line: 653; upvalues: u15 (val); types: a1: string, a3: number?
        table.insert(
            u15[a1],
            {error = a2, times = a3 or 1}
        )
    end

    function v1.contendNext(a1) -- Line: 657; upvalues: u18 (ref); types: a1: number?
        u18 = u18 + (a1 or 1)
    end

    function v1.setSession(a1) -- Line: 661; upvalues: u14 (ref)
        u14 = a1
    end

    function v1.reset() -- Line: 665; upvalues: u9 (val), u12 (ref), u13 (ref), u22 (ref)
        u9.items = {}
        u9.paused = false
        u9.pauseReason = nil
        u9.inflight = nil
        u9.accepted = nil
        u9.sent = {}
        u12 = 0
        u13 = false
        u22 = {}
    end

    function v1.advance(a1) -- Line: 677; upvalues: u1 (ref); types: a1: number
        u1 = u1 + a1
    end

    function v1.requestCount(a1) -- Line: 681; upvalues: u19 (val); types: a1: string
        return u19[a1]
    end

    function v1.getApplied() -- Line: 685; upvalues: u20 (val)
        return u20
    end

    return v1
end