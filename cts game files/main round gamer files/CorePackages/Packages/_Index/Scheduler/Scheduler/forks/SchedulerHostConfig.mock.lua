-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.forks["SchedulerHostConfig.mock"]
-- Decompile time: 5.84 ms

local u0 = {}
local u1 = 0
local u2 = nil
local u3 = nil
local u4 = -1
local u5 = nil
local u6 = -1
local u7 = false
local u8 = false
local u9 = false
local u10 = false
local Parent = script.Parent.Parent.Parent
local console = require(Parent.Shared).console
local disabledLog = require(Parent.Shared).ConsolePatchingDev.disabledLog

function u0.requestHostCallback(a1) -- Line: 28; upvalues: u2 (ref); types: a1: function
    u2 = a1
end

function u0.cancelHostCallback() -- Line: 32; upvalues: u2 (ref)
    u2 = nil
end

function u0.requestHostTimeout(a1, a2)
    -- Line: 36
    -- upvalues: u3 (ref), u4 (ref), u1 (ref)
    -- types: a1: function, a2: number
    u3 = a1
    u4 = u1 + a2
end

function u0.cancelHostTimeout() -- Line: 41; upvalues: u3 (ref), u4 (ref)
    u3 = nil
    u4 = -1
end

function u0.shouldYieldToHost() -- Line: 46; upvalues: u5 (ref), u6 (ref), u10 (ref), u9 (ref), u7 (ref)
    local v1 = u5

    if u6 ~= -1 and v1 ~= nil then
        local v2 = #v1

        if u6 <= v2 then
            u7 = true
            return true
        end
    end

    if u10 and u9 then
        u7 = true
        return true
    end

    return false
end

function u0.getCurrentTime() -- Line: 65; upvalues: u1 (ref)
    return u1
end

function u0.forceFrameRate() -- Line: 69
end

function u0.reset()
    -- Line: 73
    -- upvalues: u8 (ref), u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u9 (ref)
    if u8 then
        error("Cannot reset while already flushing work.")
    end

    u1 = 0
    u2 = nil
    u3 = nil
    u4 = -1
    u5 = nil
    u6 = -1
    u7 = false
    u8 = false
    u9 = false
end

function u0.unstable_flushNumberOfYields(a1)
    -- Line: 90
    -- upvalues: u8 (ref), u2 (ref), u6 (ref), u1 (ref), u7 (ref)
    -- types: a1: number
    if u8 then
        error("Already flushing work.")
    end

    if u2 ~= nil then
        local u6_2 = u2
        u6 = a1
        u8 = true
        local success, err = pcall(function() -- Line: 100; upvalues: u6_2 (val), u1 (upval), u7 (upval), u2 (upval)
            local v1

            repeat
            until not (u6_2(true, u1)) or u7

            if not v1 then
                u2 = nil
            end
        end)
        u6 = -1
        u7 = false
        u8 = false

        if not success then
            error(err)
        end
    end
end

function u0.unstable_flushUntilNextPaint()
    -- Line: 121
    -- upvalues: u8 (ref), u2 (ref), u10 (ref), u9 (ref), u1 (ref), u7 (ref)
    if u8 then
        error("Already flushing work.")
    end

    if u2 ~= nil then
        local u5 = u2
        u10 = true
        u9 = false
        u8 = true
        local success, err = pcall(function() -- Line: 132; upvalues: u5 (val), u1 (upval), u7 (upval), u2 (upval)
            local v1

            repeat
            until not (u5(true, u1)) or u7

            if not v1 then
                u2 = nil
            end
        end)
        u10 = false
        u7 = false
        u8 = false

        if not success then
            error(err)
        end
    end
end

function u0.unstable_flushExpired() -- Line: 154; upvalues: u8 (ref), u2 (ref), u1 (ref)
    if u8 then
        error("Already flushing work.")
    end

    if u2 ~= nil then
        u8 = true
        local success, err = pcall(function() -- Line: 160; upvalues: u2 (upval), u1 (upval)
            if not u2(false, u1) then
                u2 = nil
            end
        end)
        u8 = false

        if not success then
            error(err)
        end
    end
end

function u0.unstable_flushAllWithoutAsserting() -- Line: 178; upvalues: u8 (ref), u2 (ref), u1 (ref)
    if u8 then
        error("Already flushing work.")
    end

    if u2 == nil then
        return false
    end

    local u5 = u2
    u8 = true
    local success, err = pcall(function() -- Line: 186; upvalues: u5 (val), u1 (upval), u2 (upval)
        local v1

        repeat
        until not (u5(true, u1))

        if not v1 then
            u2 = nil
        end
    end)
    u8 = false

    if not success then
        error(err)
    end

    return true
end

function u0.unstable_clearYields() -- Line: 209; upvalues: u5 (ref)
    if u5 == nil then
        return {}
    end

    local v1 = u5
    u5 = nil

    return v1
end

function u0.unstable_flushAll() -- Line: 218; upvalues: u5 (ref), u0 (val)
    if u5 ~= nil then
        error("Log is not empty. Assert on the log of yielded values before flushing additional work.")
    end

    u0.unstable_flushAllWithoutAsserting()

    if u5 ~= nil then
        error("While flushing work, something yielded a value. Use an assertion helper to assert on the log of yielded values, e.g. expect(Scheduler).toFlushAndYield([...])")
    end
end

function u0.unstable_yieldValue(a1) -- Line: 235; upvalues: console (val), disabledLog (val), u5 (ref)
    if console.log == disabledLog then
        return
    end

    if u5 == nil then
        u5 = {a1}
        return
    end

    table.insert(u5, a1)
end

function u0.unstable_advanceTime(a1)
    -- Line: 252
    -- upvalues: console (val), disabledLog (val), u1 (ref), u3 (ref), u4 (ref)
    -- types: a1: number
    if console.log == disabledLog then
        return
    end

    u1 = u1 + a1

    if u3 ~= nil and u4 <= u1 then
        u3(u1)

        u4 = -1
        u3 = nil
    end
end

function u0.requestPaint() -- Line: 271; upvalues: u9 (ref)
    u9 = true
end

return u0