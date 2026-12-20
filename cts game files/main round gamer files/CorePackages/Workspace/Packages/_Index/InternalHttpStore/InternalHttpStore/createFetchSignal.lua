-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.createFetchSignal
-- Decompile time: 5.34 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local HttpSignals = require(Parent.HttpSignals)
local Http = require(Parent.Http)
local StatusCodes = Http.StatusCodes

require(Parent_2.HttpStoreTypes)

local createParsedResponse = require(Parent_2.createParsedResponse)
local MrRouterHeaders = Http.MrRouterHeaders
local u20 = {
    [StatusCodes.REQUEST_TIMEOUT] = true,
    [StatusCodes.SERVICE_UNAVAILABLE] = true,
    [StatusCodes.GATEWAY_TIMEOUT] = true,
}

local function createHttpFetchWithRetry(a1)
    -- Line: 33
    -- upvalues: Signals (val), HttpSignals (val), u20 (val), StatusCodes (val)
    local u2 = a1.MaxRetryCount or 4
    local u4 = a1.RetryJitterMinMs or 0
    local u6 = a1.RetryJitterMaxMs or 4000
    local u7 = nil
    local u8 = nil
    local u12, u13 = Signals.createSignal(0)
    local u17, u18 = Signals.createSignal(false)

    local function cleanupCurrentFetch() -- Line: 44; upvalues: u7 (ref), u8 (ref)
        if u7 ~= nil then
            task.cancel(u7)

            u7 = nil
        end

        if u8 ~= nil then
            u8()

            u8 = nil
        end
    end

    local function scheduleRetry(a1)
        -- Line: 60
        -- upvalues: u7 (ref), u12 (val), u6 (val), u4 (val), u13 (val)
        -- types: a1: number?
        if u7 ~= nil then
            return
        end

        local v1 = a1

        if v1 == nil or v1 > 16 then
            local v2 = math.pow(2, (u12()) + 1)
            local v3 = u6 - u4
            v1 = math.max(v2 + (u4 + (math.random()) * v3) / 1000, 0)
        end

        u7 = task.delay(
            v1,
            function() -- Line: 74; upvalues: u7 (upval), u13 (upval)
                u7 = nil
                u13(function(a1) -- Line: 76
                    return a1 + 1
                end)
            end
        )
    end

    local u25 = Signals.createComputed(function(a1_2)
        -- Line: 82
        -- upvalues: u12 (val), a1 (val), u7 (ref), u8 (ref), HttpSignals (upval)
        local v1, v2
        local v3 = u12(a1_2)
        local v4 = a1

        if v3 > 0 then
            v4 = table.clone(a1)
            v1 = if not a1.Headers then {} else table.clone(a1.Headers)
            v1["X-Retry-Attempt"] = tostring(v3)
            v4.Headers = v1
        end

        if u7 ~= nil then
            task.cancel(u7)

            u7 = nil
        end

        if u8 ~= nil then
            u8()

            u8 = nil
        end

        v1, v2 = HttpSignals.fetch(v4)
        u8 = v2

        return v1
    end)

    return (Signals.createComputed(function(a1)
        -- Line: 100
        -- upvalues: u17 (val), u25 (val), u12 (val), u2 (val), u20 (upval), scheduleRetry (val), StatusCodes (upval)
        if u17(a1) then
            return {status = "error", error = {HttpError = Enum.HttpError.Aborted}}
        end

        local v1 = u25(a1)(a1)

        if v1.status == "pending" then
            return v1
        end

        if v1.status ~= "success" then
            if v1.status == "error" then
                if not (u12() < u2) then
                    return v1
                end

                scheduleRetry()

                return {status = "pending"}
            end

            return v1
        end

        local data = v1.data
        local StatusCode = data.StatusCode

        if data.Stats and data.Stats.WasRequestRetried then
            return v1
        end

        if StatusCode >= 200 and StatusCode < 400 then
            return v1
        end

        if u12() < u2 then
            if u20[StatusCode] then
                scheduleRetry()
                return {status = "pending"}
            end

            if data.IsPrefetch and StatusCode == StatusCodes.UNAUTHORIZED then
                scheduleRetry()
                return {status = "pending"}
            end

            if StatusCode == StatusCodes.TOO_MANY_REQUESTS and data.Headers["Retry-After"] then
                local v2 = tonumber(data.Headers["Retry-After"])

                if v2 ~= nil and v2 <= 16 then
                    scheduleRetry(v2)
                    return {status = "pending"}
                end
            end
        end

        return v1
    end)),
        function() -- Line: 55; upvalues: u18 (val), u7 (ref), u8 (ref)
            u18(true)

            if u7 ~= nil then
                task.cancel(u7)

                u7 = nil
            end

            if u8 ~= nil then
                u8()

                u8 = nil
            end
        end
end

return function(a1)
    -- Line: 156
    -- upvalues: MrRouterHeaders (val), createHttpFetchWithRetry (val), createParsedResponse (val)
    if a1.MaxRetryCount ~= nil and a1.MaxRetryCount < 0 then
        error((("MaxRetryCount must be >= 0, was provided: %*"):format(a1.MaxRetryCount)))
    end

    if a1.RetryJitterMinMs ~= nil
        and a1.RetryJitterMaxMs ~= nil
        and a1.RetryJitterMaxMs <= a1.RetryJitterMinMs then
        error("RetryJitterMinMs must be smaller than RetryJitterMaxMs if both are provided")
    end

    local v1 = a1
    local v2 = MrRouterHeaders.injectMrRouterHeaders(a1.Headers)

    if v2 ~= a1.Headers then
        v1 = table.clone(a1)
        v1.Headers = v2
    end

    local v3, v4 = createHttpFetchWithRetry(v1)

    return createParsedResponse(v3, v1), v4
end