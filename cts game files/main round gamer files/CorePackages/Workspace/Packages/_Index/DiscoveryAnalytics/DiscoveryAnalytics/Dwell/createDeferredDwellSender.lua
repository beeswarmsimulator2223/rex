-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Dwell.createDeferredDwellSender
-- Decompile time: 3.31 ms

local u5 = game:DefineFastInt("LuaAppSduiGameDwellSendSettleMs", 250)
return function() -- Line: 13; upvalues: u5 (val)
    local u0 = {}
    local u1 = 1
    local u2 = 0
    local u3 = nil
    local u4 = nil
    local u9 = math.max(0, u5) / 1000

    local function hasQueuedBatches() -- Line: 21; upvalues: u1 (ref), u2 (ref)
        return u1 <= u2
    end

    local function dequeueNextBatch() -- Line: 25; upvalues: u0 (val), u1 (ref), u2 (ref)
        local v1 = u0[u1]
        u0[u1] = nil
        u1 = u1 + 1

        if not (u1 <= u2) then
            u1 = 1
            u2 = 0
        end

        return v1
    end

    local function getRemainingSettleSeconds() -- Line: 36; upvalues: u4 (ref), u9 (val)
        if u4 ~= nil and not (u9 <= 0) then
            return (math.max(0, u9 - ((os.clock()) - u4)))
        end

        return 0
    end

    local u13 = nil

    local function scheduleNextDrain()
        -- Line: 45
        -- upvalues: u3 (ref), u1 (ref), u2 (ref), u4 (ref), u9 (val), u13 (ref)
        if u3 == nil and u1 <= u2 then
            u3 = task.delay(math.max(0.016666666666666666, if u4 == nil then 0 else if not (u9 <= 0) then math.max(0, u9 - ((os.clock()) - u4)) else 0), u13)
        end
    end

    function u13() -- Line: 53; upvalues: u3 (ref), u1 (ref), u2 (ref), u4 (ref), u9 (val), u13 (ref), u0 (val)
        u3 = nil

        if not (u1 <= u2) then
            return
        end

        local v1 = if u4 == nil then
            0
        else
            if not (u9 <= 0) then math.max(0, u9 - ((os.clock()) - u4)) else 0

        if v1 > 0 then
            u3 = task.delay(v1, u13)
            return
        end

        local v2 = u0[u1]
        u0[u1] = nil
        u1 = u1 + 1

        if not (u1 <= u2) then
            u1 = 1
            u2 = 0
        end

        v2()

        if u3 == nil then
            if not (u1 <= u2) then
                return
            end

            u3 = task.delay(math.max(0.016666666666666666, if u4 == nil then 0 else if not (u9 <= 0) then math.max(0, u9 - ((os.clock()) - u4)) else 0), u13)
        end
    end

    return {
        enqueue = function(a1) -- Line: 69; upvalues: u2 (ref), u0 (val), u3 (ref), u1 (ref), u4 (ref), u9 (val), u13 (ref)
            u2 = u2 + 1
            u0[u2] = a1

            if u3 == nil then
                if not (u1 <= u2) then
                    return
                end

                u3 = task.delay(math.max(0.016666666666666666, if u4 == nil then 0 else if not (u9 <= 0) then math.max(0, u9 - ((os.clock()) - u4)) else 0), u13)
            end
        end,
        recordScrollActivity = function() -- Line: 74; upvalues: u4 (ref)
            u4 = os.clock()
        end,
        flushAll = function() -- Line: 77; upvalues: u3 (ref), u1 (ref), u2 (ref), u0 (val)
            local v1

            if u3 ~= nil then
                task.cancel(u3)

                u3 = nil
            end

            while true do
                if not (u1 <= u2) then
                    break
                end

                v1 = u0[u1]
                u0[u1] = nil
                u1 = u1 + 1

                if not (u1 <= u2) then
                    u1 = 1
                    u2 = 0
                end

                v1()
            end
        end,
    }
end