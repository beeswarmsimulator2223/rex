-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.createServerQueueSendNow
-- Decompile time: 11.88 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.DataHydration.CreatorAgentChat)
require(script.Parent.PromptQueueSenderTypes)

local serverQueueItems = require(script.Parent.serverQueueItems)
local u20 = {
    not_idle = 2,
    turn_starting = 1.5,
    state_unknown = 3,
    busy = 3,
    claim_submitting = 3,
    cohort_unavailable = 3,
}
local u21 = {disabled = true, product = true}
local u22 = {
    busy = true,
    paused = true,
    already_sent = true,
    not_found = true,
    claim_not_found = true,
}
local u23 = {busy = true}

local function defaultDelay(a1, a2) -- Line: 77; types: a1: number, a2: function
    local u5 = task.delay(a1, a2)
    return function() -- Line: 79; upvalues: u5 (val)
        pcall(task.cancel, u5)
    end
end

return function(a1)
    -- Line: 84
    -- upvalues: defaultDelay (val), serverQueueItems (val), u21 (val), u20 (val), u22 (val), u23 (val)
    -- types: a1: table
    local store = a1.store
    local log = a1.log

    if not log then
        function log(a1) -- Line: 86; types: a1: string
        end
    end

    local delay = a1.delay

    if not delay then
        delay = defaultDelay
    end

    local function emit(a1_2, a2) -- Line: 88; upvalues: a1 (val); types: a1_2: string, a2: table
        if a1.emit ~= nil then
            a1.emit(a1_2, a2)
        end
    end

    local u9 = false
    local u10 = false
    local u11 = false
    local u12 = nil
    local u13 = {}
    local u14 = nil

    local function settle() -- Line: 102; upvalues: u10 (ref), u11 (ref)
        u10 = false
        u11 = false
    end

    local function retryLater(a1_2, a2, a3)
        -- Line: 107
        -- upvalues: u9 (ref), u10 (ref), u11 (ref), log (val), a1 (val), store (val), u12 (ref), delay (val), u14 (ref)
        -- types: a1_2: string, a2: number, a3: number
        if u9 then
            u10 = false
            u11 = false

            return
        end

        if not (a2 >= 5) then
            u12 = delay(
                a3,
                function()
                    -- Line: 120
                    -- upvalues: u12 (upval), u9 (upval), u10 (upval), u11 (upval), u14 (upval), a1_2 (val), a2 (val)
                    u12 = nil

                    if not u9 then
                        u14(a1_2, a2 + 1)
                        return
                    end

                    u10 = false
                    u11 = false
                end
            )
            return
        end

        log((("[ServerQueue] send_now_gave_up attempts=%*"):format(a2)))

        local v1 = {attempts = tostring(a2)}

        if a1.emit ~= nil then
            a1.emit("QUEUE_SEND_NOW_GAVE_UP", v1)
        end

        store.refresh("send_now_gave_up")

        u10 = false
        u11 = false
    end

    local function sendClaim(a1_2, a2, a3)
        -- Line: 131
        -- upvalues: u13 (val), log (val), u10 (ref), u11 (ref), store (val), serverQueueItems (upval), u9 (ref)
        -- upvalues: a1 (val), u21 (upval), retryLater (val), u20 (upval)
        -- types: a2: string, a3: number
        local claim = a1_2.claim
        local claimId = claim.claimId

        if u13[claimId] then
            log((("[ServerQueue] claim_already_sent claim=%*"):format(claimId)))

            u10 = false
            u11 = false

            return
        end

        if #claim.items ~= 1 then
            log((("[ServerQueue] claim_released claim=%* reason=unexpected_items count=%*"):format(claimId, #claim.items)))
            store.release(claimId)

            u10 = false
            u11 = false

            return
        end

        local u40 = serverQueueItems.toQueueItem(claim.items[1], claim.items[1].addedAt)
        local u41 = false
        local u42 = false
        local v1 = {text = u40.text}
        v1.images = if u40.images == nil then
            nil
        else
            if not (#u40.images > 0) then nil else u40.images
        v1.resourceAttachments = if u40.resourceAttachments == nil then
            nil
        else
            if not (#u40.resourceAttachments > 0) then nil else u40.resourceAttachments
        v1.queueClaim = {claimId = claimId}

        function v1.onReceived(a1_2)
            -- Line: 156
            -- upvalues: u41 (ref), u9 (upval), log (upval), claimId (val), store (upval), u40 (val), a1 (upval)
            -- upvalues: u11 (upval), u10 (upval)
            -- types: a1_2: number?
            if not u41 and not u9 then
                u41 = true
                log((("[ServerQueue] sent claim=%* turn=%*"):format(claimId, a1_2 or "unknown")))

                local v1 = {
                    mode = "send_now",
                    queuedHere = tostring((store.wasEnqueuedHere(u40.id))),
                }

                if 0 < u40.createdAtMs then
                    v1.dwellMs = tostring((math.max(0, (store.getServerNow()) - u40.createdAtMs)))
                end

                if a1.emit ~= nil then
                    a1.emit("QUEUE_SENT", v1)
                end

                if u11 then
                    store.resume()
                end

                store.refresh("own_send")

                u10 = false
                u11 = false
            end
        end

        function v1.onFinished(a1_2, a2_2)
            -- Line: 180
            -- upvalues: u42 (ref), u9 (upval), u10 (upval), u11 (upval), u41 (ref), log (upval), claimId (val)
            -- upvalues: store (upval), a1 (upval), u21 (upval), retryLater (upval), a2 (val), a3 (val), u20 (upval)
            -- types: a2_2: string?
            if u42 then
                return
            end

            u42 = true

            if u9 then
                u10 = false
                u11 = false

                return
            end

            if a2_2 == nil and a1_2 == nil and not u41 then
                a2_2 = "not_started"
            end

            log((("[ServerQueue] finished claim=%* reason=%*"):format(claimId, a2_2 or "none")))

            if a2_2 == nil then
                store.refresh("own_turn_end")

                u10 = false
                u11 = false

                return
            end

            if string.sub(a2_2, 1, 9) == "conflict_" then
                local v1 = string.sub(a2_2, 10)
                local v2 = {reason = v1}

                if a1.emit ~= nil then
                    a1.emit("QUEUE_CLAIM_CONFLICT", v2)
                end

                store.refresh("conflict")

                if u21[v1] == true then
                    if a1.onQueueOff ~= nil then
                        a1.onQueueOff(v1)
                    end

                    u10 = false
                    u11 = false

                    return
                end

                if v1 ~= "claim_not_found" and v1 ~= "queue_nonempty" then
                    retryLater(a2, a3, u20[v1] or 3)
                    return
                end

                u10 = false
                u11 = false

                return
            end

            if string.sub(a2_2, 1, 4) == "rpc_" then
                store.refresh("rejected")

                u10 = false
                u11 = false

                return
            end

            if a2_2 == "ambiguous" then
                store.refresh("ambiguous")

                u10 = false
                u11 = false

                return
            end

            if a2_2 == "denied" then
                store.release(claimId)
                store.refresh("denied")

                u10 = false
                u11 = false

                return
            end

            store.release(claimId)
            store.refresh("not_started")

            u10 = false
            u11 = false
        end

        local v2 = a1.getSender()

        if v2 == nil then
            log((("[ServerQueue] claim_released claim=%* reason=unmounted"):format(claimId)))
            store.release(claimId)

            u10 = false
            u11 = false

            return
        end

        u13[claimId] = true
        local success, err, v3 = pcall(v2.send, v1)

        if not success or not err then
            log((("[ServerQueue] send_refused claim=%* reason=%*"):format(claimId, if not success then "send_error" else v3 or "refused")))

            u13[claimId] = nil
            store.release(claimId)
            retryLater(a2, a3, 1)
        end
    end

    local function handleClaim(a1_2, a2, a3)
        -- Line: 262
        -- upvalues: u9 (ref), store (val), u10 (ref), u11 (ref), log (val), u22 (upval), a1 (val), u23 (upval)
        -- upvalues: retryLater (val), sendClaim (val)
        -- types: a2: string, a3: number
        if u9 then
            if a1_2.ok then
                store.release(a1_2.claimId)
            end

            u10 = false
            u11 = false

            return
        end

        if a1_2.ok then
            sendClaim(a1_2, a2, a3)
            return
        end

        local v1 = a1_2.outcome or "unknown"
        log((("[ServerQueue] claim_refused outcome=%*"):format(v1)))

        if u22[v1] then
            local v2 = {reason = v1}

            if a1.emit ~= nil then
                a1.emit("QUEUE_CLAIM_CONFLICT", v2)
            end

            store.refresh("claim_" .. v1)
        end

        if u23[v1] then
            retryLater(a2, a3, 3)
            return
        end

        u10 = false
        u11 = false
    end

    function u14(a1, a2)
        -- Line: 289
        -- upvalues: store (val), u10 (ref), u11 (ref), handleClaim (val)
        -- types: a1: string, a2: number
        if store.getState(false).status == "active" then
            store.claim(
                {a1},
                true,
                function(a1_2) -- Line: 295; upvalues: handleClaim (upval), a1 (val), a2 (val)
                    handleClaim(a1_2, a1, a2)
                end
            )
            return
        end

        u10 = false
        u11 = false
    end

    return {
        send = function(a1, a2)
            -- Line: 300
            -- upvalues: u9 (ref), u10 (ref), store (val), u11 (ref), u14 (ref)
            -- types: a1: string, a2: boolean?
            if not u9 and not u10 then
                local v1 = store.getState(false)

                if v1.status ~= "active" then
                    return false
                end

                local v2 = false

                for i, j in v1.items do
                    if j.id == a1 and not j.isPending then
                        v2 = true
                    end
                end

                if not v2 then
                    return false
                end

                u10 = true
                u11 = a2 == true

                u14(a1, 1)

                return true
            end

            return false
        end,
        isInFlight = function() -- Line: 325; upvalues: u10 (ref)
            return u10
        end,
        destroy = function() -- Line: 328; upvalues: u9 (ref), u12 (ref)
            u9 = true

            if u12 ~= nil then
                u12()

                u12 = nil
            end
        end,
    }
end