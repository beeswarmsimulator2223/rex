-- Script path: game:GetService("CorePackages").Packages._Index.SignalsScheduler.SignalsScheduler.SignalsScheduler
-- Decompile time: 4.29 ms

local Parent_2 = script.Parent.Parent
local SignalsSchedulerResetStateAfterErrors = (require(Parent_2.SignalsFlags)).SignalsSchedulerResetStateAfterErrors
local u7 = false
local u8 = {}

local function noop() -- Line: 21
end

local u10 = noop
local u11 = noop
local u12 = false

local function runWork() -- Line: 42; upvalues: u8 (val)
    local v1 = 1

    while v1 <= #u8 do
        u8[v1]()

        v1 = v1 + 1
    end
end

local function runContinuations() -- Line: 50; upvalues: u8 (val)
    local result, success
    local v1 = nil
    local v2 = 1

    while v2 <= #u8 do
        success, result = xpcall(u8[v2], debug.traceback)

        if not success and v1 == nil then
            v1 = result
        end

        v2 = v2 + 1
    end

    return v1 == nil, v1
end

local function batch(a1)
    -- Line: 64
    -- upvalues: u7 (ref), SignalsSchedulerResetStateAfterErrors (val), u12 (ref), u8 (val), u10 (ref)
    -- upvalues: runContinuations (val), u11 (ref)
    -- types: a1: function
    if u7 then
        a1()
        return
    end

    u7 = true

    if not SignalsSchedulerResetStateAfterErrors then
        a1()

        if u12 and #u8 > 0 then
            local success_4, result_4 = xpcall(u10, debug.traceback)

            if not success_4 then
                table.clear(u8)

                u7 = false
                error(result_4, 0)
            end
        end

        local v1 = 1

        while v1 <= #u8 do
            u8[v1]()

            v1 = v1 + 1
        end

        v1 = true
        local v2 = nil

        if u12 and #u8 > 0 then
            local success_5, result_5 = xpcall(u11, debug.traceback, #u8)
            v1 = success_5
            v2 = result_5
        end

        table.clear(u8)

        u7 = false

        if not v1 then
            error(v2, 0)
            return
        end

        return
    end

    local success, result = xpcall(a1, debug.traceback)
    local v3 = true
    local v4 = nil

    if u12 and #u8 > 0 then
        local success_2, result_2 = xpcall(u10, debug.traceback)
        v3 = success_2
        v4 = result_2
    end

    local v5, v6 = runContinuations()
    local v7 = true
    local v8 = nil

    if u12 and #u8 > 0 then
        local success_3, result_3 = xpcall(u11, debug.traceback, #u8)
        v7 = success_3
        v8 = result_3
    end

    table.clear(u8)

    u7 = false

    if not success then
        error(result, 0)
    end

    if not v3 then
        error(v4, 0)
    end

    if not v5 then
        error(v6, 0)
    end

    if v7 then
        return
    end

    error(v8, 0)
end

return {
    batch = batch,
    flush = function() -- Line: 122; upvalues: batch (val)
        batch(function() -- Line: 123
        end)
    end,
    schedule = function(a1) -- Line: 126; upvalues: u8 (val); types: a1: function
        table.insert(u8, a1)
    end,
    setHooks = function(a1) -- Line: 27; upvalues: u10 (ref), noop (val), u11 (ref), u12 (ref); types: a1: table?
        local v1
        u10 = (if a1 == nil then {} else a1).onBatch or noop
        u11 = v1.onContinuations or noop
        u12 = next(v1) ~= nil
    end,
}