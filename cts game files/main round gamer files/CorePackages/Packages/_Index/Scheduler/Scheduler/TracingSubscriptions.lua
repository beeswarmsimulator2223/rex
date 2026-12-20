-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.TracingSubscriptions
-- Decompile time: 4.21 ms

local v1 = {}
local Parent = script.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object
local Tracing = require(script.Parent.Tracing)
local enableSchedulerTracing = require(Parent.Shared).ReactFeatureFlags.enableSchedulerTracing
local __subscriberRef = Tracing.__subscriberRef
local u20 = {}

if enableSchedulerTracing then
    u20 = {}
end

function v1.unstable_subscribe(a1)
    -- Line: 30
    -- upvalues: enableSchedulerTracing (val), u20 (ref), Object (val), __subscriberRef (val)
    if enableSchedulerTracing then
        u20[a1] = true

        if #Object.keys(u20) == 1 then
            __subscriberRef.current = {
                onInteractionScheduledWorkCompleted = onInteractionScheduledWorkCompleted,
                onInteractionTraced = onInteractionTraced,
                onWorkCanceled = onWorkCanceled,
                onWorkScheduled = onWorkScheduled,
                onWorkStarted = onWorkStarted,
                onWorkStopped = onWorkStopped,
            }
        end
    end
end

function v1.unstable_unsubscribe(a1)
    -- Line: 47
    -- upvalues: enableSchedulerTracing (val), u20 (ref), Object (val), __subscriberRef (val)
    if enableSchedulerTracing then
        u20[a1] = nil

        if #Object.keys(u20) == 0 then
            __subscriberRef.current = nil
        end
    end
end

function onInteractionTraced(a1) -- Line: 57; upvalues: u20 (ref)
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onInteractionTraced, a1)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

function onInteractionScheduledWorkCompleted(a1) -- Line: 79; upvalues: u20 (ref)
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onInteractionScheduledWorkCompleted, a1)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

function onWorkScheduled(a1, a2) -- Line: 102; upvalues: u20 (ref); types: a1: table, a2: number
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onWorkScheduled, a1, a2)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

function onWorkStarted(a1, a2) -- Line: 124; upvalues: u20 (ref); types: a1: table, a2: number
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onWorkStarted, a1, a2)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

function onWorkStopped(a1, a2) -- Line: 146; upvalues: u20 (ref); types: a1: table, a2: number
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onWorkStopped, a1, a2)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

function onWorkCanceled(a1, a2) -- Line: 168; upvalues: u20 (ref); types: a1: table, a2: number
    local err, success
    local v1 = false
    local v2 = nil

    for i, j in u20 do
        success, err = pcall(i.onWorkCanceled, a1, a2)

        if not success and not v1 then
            v1 = true
            v2 = err
        end
    end

    if v1 then
        error(v2)
    end
end

return v1