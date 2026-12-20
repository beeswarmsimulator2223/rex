-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.SchedulerProfiling
-- Decompile time: 3.28 ms

local Parent_2 = script.Parent.Parent
local console = require(Parent_2.Shared).console
local u7 = {}

require(script.Parent.SchedulerPriorities)

local enableProfiling = require(script.Parent.SchedulerFeatureFlags).enableProfiling
local u19 = 0
local u20 = 0
local u21 = 0
local u22 = nil
local u23 = nil
local u24 = 1

local function logEvent(a1) -- Line: 46; upvalues: u23 (ref), u24 (ref), u21 (ref), console (val), u7 (val), u22 (ref)
    if u23 ~= nil then
        u24 = u24 + #a1
        local v1 = u24 + 1

        if u21 < v1 then
            u21 = u21 * 2

            if u21 > 524288 then
                console.error("Scheduler Profiling: Event log exceeded maximum size. Don't forget to call `stopLoggingProfilingEvents()`.")
                u7.stopLoggingProfilingEvents()

                return
            end

            v1 = {}
            table.insert(v1, u23)

            u22 = v1
            u23 = v1
        end

        table.insert(u23, a1)
    end
end

function u7.startLoggingProfilingEvents() -- Line: 70; upvalues: u21 (ref), u22 (ref), u23 (ref), u24 (ref)
    u21 = 131072
    u22 = {}
    u23 = u22
    u24 = 1
end

function u7.stopLoggingProfilingEvents() -- Line: 77; upvalues: u22 (ref), u21 (ref), u23 (ref), u24 (ref)
    local v1 = u22
    u21 = 0
    u22 = nil
    u23 = nil
    u24 = 1

    return v1
end

function u7.markTaskStart(a1, a2)
    -- Line: 87
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val)
    -- types: a2: number
    if enableProfiling and u23 ~= nil then
        logEvent({1, a2 * 1000, a1.id, a1.priorityLevel})
    end
end

function u7.markTaskCompleted(a1, a2)
    -- Line: 98
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val)
    -- types: a2: number
    if enableProfiling and u23 ~= nil then
        logEvent({2, a2 * 1000, a1.id})
    end
end

function u7.markTaskCanceled(a1, a2)
    -- Line: 109
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val)
    -- types: a2: number
    if enableProfiling and u23 ~= nil then
        logEvent({4, a2 * 1000, a1.id})
    end
end

function u7.markTaskErrored(a1, a2)
    -- Line: 117
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val)
    -- types: a2: number
    if enableProfiling and u23 ~= nil then
        logEvent({3, a2 * 1000, a1.id})
    end
end

function u7.markTaskRun(a1, a2)
    -- Line: 125
    -- upvalues: enableProfiling (val), u19 (ref), u23 (ref), logEvent (val)
    -- types: a2: number
    if enableProfiling then
        u19 = u19 + 1

        if u23 ~= nil then
            logEvent({5, a2 * 1000, a1.id, u19})
        end
    end
end

function u7.markTaskYield(a1, a2)
    -- Line: 135
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val), u19 (ref)
    -- types: a2: number
    if enableProfiling and u23 ~= nil then
        logEvent({6, a2 * 1000, a1.id, u19})
    end
end

function u7.markSchedulerSuspended(a1)
    -- Line: 143
    -- upvalues: enableProfiling (val), u20 (ref), u23 (ref), logEvent (val)
    -- types: a1: number
    if enableProfiling then
        u20 = u20 + 1

        if u23 ~= nil then
            logEvent({7, a1 * 1000, u20})
        end
    end
end

function u7.markSchedulerUnsuspended(a1)
    -- Line: 153
    -- upvalues: enableProfiling (val), u23 (ref), logEvent (val), u20 (ref)
    -- types: a1: number
    if enableProfiling and u23 ~= nil then
        logEvent({8, a1 * 1000, u20})
    end
end

return u7