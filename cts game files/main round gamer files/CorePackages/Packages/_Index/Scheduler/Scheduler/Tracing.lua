-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.Tracing
-- Decompile time: 6.36 ms

local Parent = script.Parent.Parent
local Set = require(Parent.LuauPolyfill).Set
local v1 = {}
local enableSchedulerTracing = require(Parent.Shared).ReactFeatureFlags.enableSchedulerTracing
local u13 = 0
local u14 = 0
local u20 = nil
local u22 = nil

if enableSchedulerTracing then
    u20 = {current = Set.new()}
    u22 = {}
end

v1.__interactionsRef = u20
v1.__subscriberRef = u22

function v1.unstable_clear(a1)
    -- Line: 92
    -- upvalues: enableSchedulerTracing (val), u20 (ref), Set (val)
    -- types: a1: function
    if not enableSchedulerTracing then
        return a1()
    end

    local current = u20.current
    u20.current = Set.new()
    local success, err = pcall(a1)
    u20.current = current

    if not success then
        error(err)
    end

    return err
end

function v1.unstable_getCurrent() -- Line: 112; upvalues: enableSchedulerTracing (val), u20 (ref)
    if not enableSchedulerTracing then
        return nil
    end

    return u20.current
end

function v1.unstable_getThreadID() -- Line: 120; upvalues: u14 (ref)
    u14 = u14 + 1
    return u14
end

function v1.unstable_trace(a1, a2, a3, a4)
    -- Line: 125
    -- upvalues: enableSchedulerTracing (val), u13 (ref), u20 (ref), Set (val), u22 (ref)
    -- types: a1: string, a2: number, a3: function, a4: number?
    local u5 = if a4 == nil then 0 else a4

    if not enableSchedulerTracing then
        return a3()
    end

    local u10 = {__count = 1, id = u13, name = a1, timestamp = a2}
    u13 = u13 + 1
    local current_2 = u20.current
    local u21 = Set.new(current_2)

    u21:add(u10)

    u20.current = u21
    local current = u22.current
    local u29 = nil
    local success, err = pcall(function() -- Line: 159; upvalues: current (val), u10 (val)
        if current ~= nil then
            current.onInteractionTraced(u10)
        end
    end)
    local success_2, err_2 = pcall(function() -- Line: 166; upvalues: current (val), u21 (val), u5 (val)
        if current ~= nil then
            current.onWorkStarted(u21, u5)
        end
    end)
    local success_3, err_3 = pcall(function() -- Line: 174; upvalues: u29 (ref), a3 (val)
        u29 = a3()
    end)
    u20.current = current_2
    local success_4, err_4 = pcall(function() -- Line: 180; upvalues: current (val), u21 (val), u5 (val)
        if current ~= nil then
            current.onWorkStopped(u21, u5)
        end
    end)
    u10.__count = u10.__count - 1

    if current ~= nil and u10.__count == 0 then
        current.onInteractionScheduledWorkCompleted(u10)
    end

    if not success_4 then
        error(err_4)
    end

    if not success_3 then
        error(err_3)
    end

    if not success_2 then
        error(err_2)
    end

    if not success then
        error(err)
    end

    return u29
end

function v1.unstable_wrap(a1, a2)
    -- Line: 213
    -- upvalues: enableSchedulerTracing (val), u20 (ref), u22 (ref)
    -- types: a1: function, a2: number
    if a2 == nil then
        a2 = 0
    end

    if not enableSchedulerTracing then
        return a1
    end

    local current = u20.current
    local current_2 = u22.current

    if current_2 ~= nil then
        current_2.onWorkScheduled(current, a2)
    end

    for i, j in current do
        j.__count = j.__count + 1
    end

    local u25 = false
    local v1 = {}
    local v2 = {
        __call = function(a1_2, ...)
            -- Line: 241
            -- upvalues: u20 (upval), current (val), current_2 (ref), u22 (upval), a2 (ref), a1 (val), u25 (ref)
            local current_3 = u20.current
            u20.current = current
            current_2 = u22.current
            local success, err = pcall(
                function(...)
                    -- Line: 248
                    -- upvalues: current_2 (upval), current (upval), a2 (upval), a1 (upval), u20 (upval)
                    -- upvalues: current_3 (val)
                    local u0 = nil
                    local success, err = pcall(function()
                        -- Line: 252
                        -- upvalues: current_2 (upval), current (upval), a2 (upval)
                        if current_2 ~= nil then
                            current_2.onWorkStarted(current, a2)
                        end
                    end)
                    local success_2, err_2 = pcall(
                        function(...) -- Line: 259; upvalues: u0 (ref), a1 (upval)
                            u0 = a1(...)
                        end,
                        ...
                    )
                    u20.current = current_3

                    if current_2 ~= nil then
                        current_2.onWorkStopped(current, a2)
                    end

                    if not success_2 then
                        error(err_2)
                    end

                    if not success then
                        error(err)
                    end

                    return u0
                end,
                ...
            )

            if not u25 then
                u25 = true

                for i, j in current do
                    j.__count = j.__count - 1

                    if current_2 ~= nil and j.__count == 0 then
                        current_2.onInteractionScheduledWorkCompleted(j)
                    end
                end
            end

            if not success then
                error(err)
            end

            return err
        end,
    }

    setmetatable(v1, v2)

    function v1.cancel() -- Line: 306; upvalues: current_2 (ref), u22 (upval), current (val), a2 (ref)
        current_2 = u22.current
        local success, err = pcall(function() -- Line: 309; upvalues: current_2 (upval), current (upval), a2 (upval)
            if current_2 ~= nil then
                current_2.onWorkCanceled(current, a2)
            end
        end)

        for i, j in current do
            j.__count = j.__count - 1

            if current_2 ~= nil and j.__count == 0 then
                current_2.onInteractionScheduledWorkCompleted(j)
            end
        end

        if not success then
            error(err)
        end
    end

    return v1
end

return v1