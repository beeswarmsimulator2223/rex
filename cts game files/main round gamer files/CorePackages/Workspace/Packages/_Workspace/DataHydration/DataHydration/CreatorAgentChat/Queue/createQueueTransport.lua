-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Queue.createQueueTransport
-- Decompile time: 7.36 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpService = game:GetService("HttpService")
local Signals = require(Parent.Signals)

require(script.Parent.Parent.types)
require(script.Parent.serverQueueStoreTypes)

local u25 = {}

local function readErrorReason(a1) -- Line: 26; upvalues: HttpService (val); types: a1: table
    local response = a1.response

    if a1.errorCode ~= nil and response ~= nil then
        local responseBody = response.responseBody

        if responseBody ~= nil and responseBody ~= "" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody))

            if success and typeof(err) == "table" then
                local error = err.error
                local data = if typeof(error) ~= "table" then nil else error.data
                local reason = if typeof(data) ~= "table" then nil else data.reason

                if typeof(reason) == "string" then
                    return reason
                end

                return nil
            end

            return nil
        end

        return nil
    end

    return nil
end

local function awaitHandle(a1, a2, a3, a4)
    -- Line: 46
    -- upvalues: u25 (val), readErrorReason (val), Signals (val)
    -- types: a2: number, a3: function, a4: function
    local u4 = false
    local u5 = nil
    local u6 = {}

    local function settle(a1) -- Line: 55; upvalues: u4 (ref), u5 (ref), u25 (upval), u6 (val), a4 (val)
        if u4 then
            return
        end

        u4 = true

        if u5 ~= nil then
            u5()
        end

        local v1 = u25[u6]
        u25[u6] = nil

        if v1 ~= nil then
            v1()
        end

        a4(a1)
    end

    local function check(a1)
        -- Line: 70
        -- upvalues: u4 (ref), u5 (ref), u25 (upval), u6 (val), a4 (val), readErrorReason (upval)
        local v1, v2

        if a1.status == "succeeded" then
            v1 = {ok = true, result = a1.result}

            if not u4 then
                u4 = true

                if u5 ~= nil then
                    u5()
                end

                v2 = u25[u6]
                u25[u6] = nil

                if v2 ~= nil then
                    v2()
                end

                a4(v1)
            end

            return true
        end

        if a1.status ~= "failed" then
            return false
        end

        v1 = {
            ok = false,
            errorCode = a1.errorCode,
            errorMessage = a1.error,
            errorReason = readErrorReason(a1),
        }

        if not u4 then
            u4 = true

            if u5 ~= nil then
                u5()
            end

            v2 = u25[u6]
            u25[u6] = nil

            if v2 ~= nil then
                v2()
            end

            a4(v1)
        end

        return true
    end

    if check(a1.state(false)) then
        return
    end

    u5 = (a3(
        a2,
        function() -- Line: 88; upvalues: u5 (ref), u4 (ref), u25 (upval), u6 (val), a4 (val)
            u5 = nil

            if u4 then
                return
            end

            u4 = true

            if u5 ~= nil then
                u5()
            end

            local v1 = u25[u6]
            u25[u6] = nil

            if v1 ~= nil then
                v1()
            end

            a4({ok = false, errorMessage = "timeout"})
        end
    ))
    local v1 = Signals.createEffect(function(a1_2) -- Line: 92; upvalues: check (val), a1 (val)
        check(a1.state(a1_2))
    end)

    if not u4 then
        u25[u6] = v1
    else
        v1()
    end
end

return function(a1, a2) -- Line: 102; upvalues: awaitHandle (val)
    local u3 = a2.timeoutSeconds or 20
    local delay = a2.delay

    if not delay then
        function delay(a1, a2) -- Line: 105; types: a1: number, a2: function
            local u5 = task.delay(a1, a2)
            return function() -- Line: 107; upvalues: u5 (val)
                pcall(task.cancel, u5)
            end
        end
    end

    local u6 = {}
    u6._roblox = {application = a2.application}

    return {
        get = function(a1_2, a2_2)
            -- Line: 113
            -- upvalues: a1 (val), a2 (val), u6 (val), awaitHandle (upval), u3 (val), delay (val)
            -- types: a1_2: number?
            local success, err = pcall(
                a1.queueGet,
                {sessionId = a2.sessionId, sinceVersion = a1_2, _meta = u6}
            )

            if not success then
                a2_2({ok = false, errorMessage = tostring(err)})
                return
            end

            awaitHandle(err, u3, delay, a2_2)
        end,
        apply = function(a1_2, a2_2)
            -- Line: 125
            -- upvalues: a1 (val), a2 (val), u6 (val), awaitHandle (upval), u3 (val), delay (val)
            local success, err = pcall(
                a1.queueApply,
                {sessionId = a2.sessionId, ops = a1_2, _meta = u6}
            )

            if not success then
                a2_2({ok = false, errorMessage = tostring(err)})
                return
            end

            awaitHandle(err, u3, delay, a2_2)
        end,
    }
end