-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.RequestOrchestrator.RequestOrchestratorData
-- Decompile time: 7.39 ms

local u0 = {}

local function closeAttempt(a1) -- Line: 9
    local attempts = a1.attempts
    local v1 = attempts and attempts[#attempts]

    if v1 and not v1.finish then
        v1.finish = tick()
    end
end

function u0.new() -- Line: 17
    return {
        now = tick(),
        allTypes = {},
        typeSeen = {},
        batchesByType = {},
        queues = {},
        observedMaxByType = {},
        lastBatchSizeByType = {},
        cacheByType = {},
    }
end

function u0.observeType(a1, a2) -- Line: 37
    if a1.typeSeen[a2] then
        return nil
    end

    a1.typeSeen[a2] = true
    table.insert(a1.allTypes, a2)

    return #a1.allTypes
end

function u0.observeTypes(a1, a2) -- Line: 47; upvalues: u0 (val)
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = u0.observeType(a1, v)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

function u0.batchesFor(a1, a2) -- Line: 58
    if not a1.batchesByType[a2] then
        a1.batchesByType[a2] = {}
    end

    return a1.batchesByType[a2]
end

function u0.registerBatch(a1, a2, a3) -- Line: 65; upvalues: u0 (val)
    local v1 = u0.batchesFor(a1, a2)
    v1[(tostring(a3.batchId))] = {state = "pending", operationCount = 0, attempts = {}}
end

function u0.openSendAttempt(a1, a2, a3) -- Line: 77; upvalues: u0 (val)
    local v1 = u0.batchesFor(a1, a2)
    local v2 = tostring(a3.batchId)
    local v3 = v1[v2]

    if not v3 then
        v1[v2] = {attempts = {}}
    end

    v3.state = "inflight"
    local v4 = tick()
    local attempts = v3.attempts or {}
    v3.attempts = attempts

    table.insert(
        v3.attempts,
        {start = v4}
    )

    v3.sentTime = v3.sentTime or v4
    v3.operationCount = a3.operationCount or 0
end

function u0.settleBatch(a1, a2, a3) -- Line: 93
    local v1 = a1.batchesByType[a2]

    if not v1 then
        return
    end

    local v2 = v1[tostring(a3.batchId)]

    if not v2 then
        return
    end

    local attempts = v2.attempts
    local v3 = attempts and attempts[#attempts]

    if v3 and not v3.finish then
        v3.finish = tick()
    end

    v2.settleTime = tick()
    v2.state = if not a3.success then "failure" else "success"
    v2.httpStatus = a3.httpStatus
end

function u0.reclassifyOnRetry(a1, a2, a3) -- Line: 108
    local v1 = a1.batchesByType[a2]

    if not v1 then
        return
    end

    local v2 = v1[tostring(a3.batchId)]

    if not v2 then
        return
    end

    local attempts = v2.attempts
    local v3 = attempts and attempts[#attempts]

    if v3 and not v3.finish then
        v3.finish = tick()
    end

    if v2.state == "pending" and not v2.sentTime then
        local v4 = v1[tostring(a3.batchId - 1)]

        if v4 and v4.state == "failure" then
            v4.state = "retrying"
        end
    end

    v2.state = "retrying"
    v2.attemptNumber = a3.attemptNumber
end

function u0.markExhausted(a1, a2, a3) -- Line: 130
    local v1 = a1.batchesByType[a2]

    if not v1 then
        return
    end

    local v2 = v1[tostring(a3.batchId)]

    if v2 then
        local attempts = v2.attempts
        local v3 = attempts and attempts[#attempts]

        if v3 and not v3.finish then
            v3.finish = tick()
        end

        v2.state = "exhausted"
        v2.settleTime = tick()
    end
end

function u0.trackQueueOnCreated(a1, a2, a3) -- Line: 143
    if a3.maxBatchSize then
        a1.observedMaxByType[a2] = a3.maxBatchSize
    end

    local v1 = a1.queues[a2]

    if v1 then
        v1.batchId = a3.batchId
        return
    end

    a1.queues[a2] = {batchId = a3.batchId, ops = {}, createdTime = tick(), retryOps = {}}
end

function u0.drainQueueOnSent(a1, a2, a3) -- Line: 162
    local v1 = a1.queues[a2]
    local operationCount = a3.operationCount or v1 and #v1.retryOps + #v1.ops or 0
    a1.lastBatchSizeByType[a2] = operationCount

    if v1 then
        for i = 1, operationCount do
            if not (#v1.retryOps > 0) then
                if not (#v1.ops > 0) then
                    break
                end

                table.remove(v1.ops, 1)
            else
                table.remove(v1.retryOps, 1)
            end
        end

        if #v1.ops == 0 and #v1.retryOps == 0 then
            a1.queues[a2] = nil
        end
    end
end

function u0.requeueRetryOps(a1, a2, a3) -- Line: 184
    local v1 = a1.queues[a2]

    if not v1 then
        v1 = {batchId = a3.batchId, ops = {}, createdTime = tick(), retryOps = {}}
        a1.queues[a2] = v1
    end

    local operationCount = a1.lastBatchSizeByType[a2] or a3.operationCount or 0
    v1.retryOps = {}

    for i = 1, operationCount do
        table.insert(v1.retryOps, "retry-" .. i)
    end
end

function u0.clearQueueOnExhausted(a1, a2) -- Line: 203
    local v1 = a1.queues[a2]

    if v1 then
        v1.retryOps = {}

        if #v1.ops == 0 then
            a1.queues[a2] = nil
        end
    end
end

function u0.enqueueOperation(a1, a2, a3) -- Line: 214
    local v1 = a1.queues[a2]

    if not v1 then
        v1 = {batchId = a3.batchId, ops = {}, createdTime = tick(), retryOps = {}}
        a1.queues[a2] = v1
    end

    table.insert(v1.ops, a3.message or "?")
end

function u0.recordCacheItemAdded(a1, a2, a3) -- Line: 224
    local v1 = a1.cacheByType[a2]

    if not v1 then
        a1.cacheByType[a2] = {items = {}}
    end

    local v2 = a3.message or ""

    for i, v in ipairs(v1.items) do
        if v.key == v2 then
            return
        end
    end

    table.insert(
        v1.items,
        {key = v2}
    )

    if #v1.items > 48 then
        table.remove(v1.items, 1)
    end
end

function u0.recordCacheHit(a1, a2, a3) -- Line: 242
    local v1
    local v2 = a1.cacheByType[a2]

    if not v2 then
        a1.cacheByType[a2] = {items = {}}
    end

    local v3 = a3.message or ""

    for i = #v2.items, 1, -1 do
        if v2.items[i].key == v3 then
            v1 = v2.items[i]
            v1.lastHitTime = tick()

            return
        end
    end

    table.insert(
        v2.items,
        {key = v3, lastHitTime = tick()}
    )

    if #v2.items > 48 then
        table.remove(v2.items, 1)
    end
end

function u0.advanceTime(a1) -- Line: 263
    a1.now = tick()
    local v1 = a1.now - 30

    for k, v in pairs(a1.batchesByType) do
        for k2, i in pairs(v) do
            if i.settleTime and i.settleTime < v1 then
                v[k2] = nil
            end
        end
    end
end

return u0