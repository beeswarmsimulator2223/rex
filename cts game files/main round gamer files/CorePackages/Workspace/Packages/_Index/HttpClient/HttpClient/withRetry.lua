-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.withRetry
-- Decompile time: 5.97 ms

local Parent = (script:FindFirstAncestor("HttpClient")).Parent
local mutedError = require(Parent.Loggers).mutedError

require(script.Parent.types)

local u16 = {[408] = true, [503] = true, [504] = true}

local function backoffSeconds(a1, a2, a3) -- Line: 16; types: a1: number, a2: number, a3: number
    return (a2 + math.random() * (a3 - a2)) * math.pow(2, a1 - 1) / 1000
end

local function shouldRetry(a1, a2, a3) -- Line: 20; types: a2: table, a3: table?
    if a1.wasTransportFailure and a3 == nil then
        return true, nil
    end

    if a3 ~= nil
        and a1.httpError ~= nil
        and a1.httpError ~= Enum.HttpError.OK
        and a3[a1.httpError] then
        return true, nil
    end

    if a2[a1.statusCode] then
        return true, nil
    end

    if a1.statusCode == 429 and a1.headers ~= nil then
        local v1 = tonumber(a1.headers["retry-after"])

        if v1 ~= nil and v1 <= 16 then
            return true, v1
        end
    end

    return false, nil
end

return function(a1, a2) -- Line: 49; upvalues: u16 (val), mutedError (val), shouldRetry (val)
    local u3 = a2

    if not u3 then
        u3 = {}
    end

    local u25 = u3.maxRetryCount or 4
    local u38 = u3.retryJitterMinMs or 0
    local u39 = u3.retryJitterMaxMs or 4000
    local retryOnStatuses = u3.retryOnStatuses

    if not retryOnStatuses then
        retryOnStatuses = u16
    end

    local retryOnHttpErrors = u3.retryOnHttpErrors
    local retryBudgetSec = u3.retryBudgetSec

    if u25 < 0 then
        mutedError((("withRetry: maxRetryCount must be >= 0, got %*; falling back to default"):format(u25)))

        u25 = 4
    end

    if u39 <= u38 then
        mutedError((("withRetry: retryJitterMinMs (%*) must be < retryJitterMaxMs (%*); falling back to default"):format(u38, u39)))

        u38 = 0
        u39 = 4000
    end

    if retryBudgetSec ~= nil and retryBudgetSec <= 0 then
        mutedError((("withRetry: retryBudgetSec must be > 0, got %*; ignoring the budget"):format(retryBudgetSec)))

        retryBudgetSec = nil
    end

    return {
        request = function(a1_2, a2)
            -- Line: 74
            -- upvalues: u3 (val), a1 (val), shouldRetry (upval), retryOnStatuses (val), retryOnHttpErrors (val)
            -- upvalues: u25 (ref), u38 (ref), u39 (ref), retryBudgetSec (ref)
            -- types: a2: function
            local u12
            local u2 = 0
            local u4 = os.clock()
            local u5 = false
            local u6 = false
            local u7 = nil
            local u8 = nil
            local onMessage = a1_2.onMessage

            local function handleMessage(a1) -- Line: 87; upvalues: u6 (ref), onMessage (val); types: a1: string
                u6 = true
                onMessage(a1)
            end

            function u12()
                -- Line: 93
                -- upvalues: u5 (ref), a1_2 (val), onMessage (val), handleMessage (val), u2 (ref), u3 (upval), u7 (ref)
                -- upvalues: a1 (upval), u6 (ref), a2 (val), shouldRetry (upval), retryOnStatuses (upval)
                -- upvalues: retryOnHttpErrors (upval), u25 (upval), u38 (upval), u39 (upval), retryBudgetSec (upval)
                -- upvalues: u4 (val), u8 (ref), u12 (ref)
                if u5 then
                    return
                end

                local v1 = a1_2

                if onMessage ~= nil then
                    v1 = table.clone(a1_2)
                    v1.onMessage = handleMessage
                end

                if u2 > 0 then
                    local v2 = if not a1_2.headers then {} else table.clone(a1_2.headers)
                    v2["X-Retry-Attempt"] = tostring(u2)

                    if v1 == a1_2 then
                        v1 = table.clone(a1_2)
                    end

                    v1.headers = v2

                    if u3.onRetry ~= nil then
                        u3.onRetry(u2)
                    end
                end

                u7 = a1.request(
                    v1,
                    function(a1, a2_2)
                        -- Line: 114
                        -- upvalues: u7 (upval), u5 (upval), u6 (upval), a2 (upval), shouldRetry (upval)
                        -- upvalues: retryOnStatuses (upval), retryOnHttpErrors (upval), u2 (upval), u25 (upval)
                        -- upvalues: u38 (upval), u39 (upval), retryBudgetSec (upval), u4 (upval), u8 (upval)
                        -- upvalues: u12 (upval)
                        local v1, v2, v3, v4
                        u7 = nil

                        if u5 then
                            return
                        end

                        if u6 then
                            a2(a1, a2_2)
                            return
                        end

                        if a1 then
                            v1, v2 = shouldRetry(a2_2, retryOnStatuses, retryOnHttpErrors)

                            if v1 and u2 < u25 then
                                u2 = u2 + 1
                                v1 = v2

                                if not v1 then
                                    v3 = u38
                                    v4 = u39
                                    v1 = (v3 + math.random() * (v4 - v3))
                                        * math.pow(2, u2 - 1)
                                        / 1000
                                end

                                if retryBudgetSec ~= nil and u4 ~= nil then
                                    v2 = os.clock() - u4 + v1

                                    if retryBudgetSec <= v2 then
                                        a2(a1, a2_2)
                                        return
                                    end
                                end

                                u8 = task.delay(
                                    v1,
                                    function() -- Line: 155; upvalues: u8 (upval), u12 (upval)
                                        u8 = nil
                                        u12()
                                    end
                                )

                                return
                            end

                            a2(true, a2_2)

                            return
                        end

                        if retryOnHttpErrors == nil then
                            v1 = u2

                            if not (u25 <= v1) then
                                u2 = u2 + 1
                                v1 = nil

                                if not v1 then
                                    v3 = u38
                                    v4 = u39
                                    v1 = (v3 + math.random() * (v4 - v3))
                                        * math.pow(2, u2 - 1)
                                        / 1000
                                end

                                if retryBudgetSec ~= nil and u4 ~= nil then
                                    v2 = os.clock() - u4 + v1

                                    if retryBudgetSec <= v2 then
                                        a2(a1, a2_2)
                                        return
                                    end
                                end

                                u8 = task.delay(
                                    v1,
                                    function() -- Line: 155; upvalues: u8 (upval), u12 (upval)
                                        u8 = nil
                                        u12()
                                    end
                                )

                                return
                            end
                        end

                        a2(false, a2_2)
                    end
                )
            end

            u12()

            return function() -- Line: 164; upvalues: u5 (ref), u8 (ref), u7 (ref)
                if u5 then
                    return
                end

                u5 = true

                if u8 ~= nil then
                    task.cancel(u8)

                    u8 = nil
                end

                if u7 ~= nil then
                    u7()

                    u7 = nil
                end
            end
        end,
    }
end