-- Script path: game:GetService("CorePackages").Packages._Index.Scheduler.Scheduler.unstable_mock
-- Decompile time: 1.40 ms

local Tracing = require(script.Parent.Tracing)
local TracingSubscriptions = require(script.Parent.TracingSubscriptions)
local Scheduler = require(script.Parent.Scheduler)
local v1 = require(script.Parent.forks["SchedulerHostConfig.mock"])
local v2 = Scheduler(v1)
local v3 = {tracing = {}}

for i, j in v2 do
    v3[i] = j
end

for k, n in Tracing do
    v3.tracing[k] = n
end

for m, i5 in TracingSubscriptions do
    v3.tracing[m] = i5
end

v3.unstable_flushAllWithoutAsserting = v1.unstable_flushAllWithoutAsserting
v3.unstable_flushNumberOfYields = v1.unstable_flushNumberOfYields
v3.unstable_flushExpired = v1.unstable_flushExpired
v3.unstable_clearYields = v1.unstable_clearYields
v3.unstable_flushUntilNextPaint = v1.unstable_flushUntilNextPaint
v3.unstable_flushAll = v1.unstable_flushAll
v3.unstable_yieldValue = v1.unstable_yieldValue
v3.unstable_advanceTime = v1.unstable_advanceTime
v3.unstable_Profiling = v2.unstable_Profiling

return v3