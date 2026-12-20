-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler
-- Decompile time: 2.09 ms

local ReactGlobals = require(script.Parent.ReactGlobals)
local Scheduler = require(script.Scheduler)

local function onlyInTestError(a1) -- Line: 17; types: a1: string
    return function() -- Line: 18; upvalues: a1 (val)
        error(a1 .. " is only available in tests, not in production")
    end
end

local v1 = Scheduler(nil)
local Tracing = require(script.Tracing)
local TracingSubscriptions = require(script.TracingSubscriptions)

if ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ then
    return require(script.unstable_mock)
end

local v2 = {
    unstable_ImmediatePriority = v1.unstable_ImmediatePriority,
    unstable_UserBlockingPriority = v1.unstable_UserBlockingPriority,
    unstable_NormalPriority = v1.unstable_NormalPriority,
    unstable_IdlePriority = v1.unstable_IdlePriority,
    unstable_LowPriority = v1.unstable_LowPriority,
    unstable_runWithPriority = v1.unstable_runWithPriority,
    unstable_next = v1.unstable_next,
    unstable_scheduleCallback = v1.unstable_scheduleCallback,
    unstable_cancelCallback = v1.unstable_cancelCallback,
    unstable_wrapCallback = v1.unstable_wrapCallback,
    unstable_getCurrentPriorityLevel = v1.unstable_getCurrentPriorityLevel,
    unstable_shouldYield = v1.unstable_shouldYield,
    unstable_requestPaint = v1.unstable_requestPaint,
    unstable_continueExecution = v1.unstable_continueExecution,
    unstable_pauseExecution = v1.unstable_pauseExecution,
    unstable_getFirstCallbackNode = v1.unstable_getFirstCallbackNode,
    unstable_now = v1.unstable_now,
    unstable_forceFrameRate = v1.unstable_forceFrameRate,
    unstable_setSchedulerFlags = v1.unstable_setSchedulerFlags,
    unstable_getSchedulerFlags = v1.unstable_getSchedulerFlags,
}
local u47 = "unstable_flushAllWithoutAsserting"

function v2.unstable_flushAllWithoutAsserting() -- Line: 18; upvalues: u47 (val)
    error(u47 .. " is only available in tests, not in production")
end

local u49 = "unstable_flushAll"

function v2.unstable_flushAll() -- Line: 18; upvalues: u49 (val)
    error(u49 .. " is only available in tests, not in production")
end

local u51 = "unstable_flushNumberOfYields"

function v2.unstable_flushNumberOfYields() -- Line: 18; upvalues: u51 (val)
    error(u51 .. " is only available in tests, not in production")
end

local u53 = "unstable_clearYields"

function v2.unstable_clearYields() -- Line: 18; upvalues: u53 (val)
    error(u53 .. " is only available in tests, not in production")
end

local u55 = "unstable_clearYields"

function v2.unstable_flushUntilNextPaint() -- Line: 18; upvalues: u55 (val)
    error(u55 .. " is only available in tests, not in production")
end

local u57 = "unstable_advanceTime"

function v2.unstable_advanceTime() -- Line: 18; upvalues: u57 (val)
    error(u57 .. " is only available in tests, not in production")
end

local u59 = "unstable_flushExpired"

function v2.unstable_flushExpired() -- Line: 18; upvalues: u59 (val)
    error(u59 .. " is only available in tests, not in production")
end

local u61 = "unstable_yieldValue"

function v2.unstable_yieldValue() -- Line: 18; upvalues: u61 (val)
    error(u61 .. " is only available in tests, not in production")
end

local v3 = {}
local u64 = "unstable_wrap"

function v3.unstable_wrap() -- Line: 18; upvalues: u64 (val)
    error(u64 .. " is only available in tests, not in production")
end

v3.__interactionsRef = {}
v3.__subscriberRef = {}
v2.tracing = v3

for i, j in Tracing do
    v2.tracing[i] = j
end

for k, n in TracingSubscriptions do
    v2.tracing[k] = n
end

return v2