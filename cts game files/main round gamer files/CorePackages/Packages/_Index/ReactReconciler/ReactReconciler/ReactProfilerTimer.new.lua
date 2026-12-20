-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactProfilerTimer.new"]
-- Decompile time: 5.19 ms

local Parent = script.Parent.Parent
require(script.Parent.ReactInternalTypes)

local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local enableProfilerTimer = ReactFeatureFlags.enableProfilerTimer
local enableProfilerCommitHooks = ReactFeatureFlags.enableProfilerCommitHooks
local Profiler = require(script.Parent.ReactWorkTags).Profiler
local unstable_now = require(Parent.Scheduler).unstable_now
local u24 = 0
local u25 = -1
local u26 = -1
local u27 = -1

function getCommitTime() -- Line: 43; upvalues: u24 (ref)
    return u24
end

function recordCommitTime() -- Line: 47; upvalues: enableProfilerTimer (val), u24 (ref), unstable_now (val)
    if not enableProfilerTimer then
        return
    end

    u24 = unstable_now()
end

function startProfilerTimer(a1) -- Line: 54; upvalues: enableProfilerTimer (val), u26 (ref), unstable_now (val)
    if not enableProfilerTimer then
        return
    end

    u26 = unstable_now()

    if a1.actualStartTime ~= nil and a1.actualStartTime < 0 then
        a1.actualStartTime = unstable_now()
    end
end

function stopProfilerTimerIfRunning(a1) -- Line: 67; upvalues: enableProfilerTimer (val), u26 (ref)
    if not enableProfilerTimer then
        return
    end

    u26 = -1
end

function stopProfilerTimerIfRunningAndRecordDelta(a1, a2)
    -- Line: 74
    -- upvalues: enableProfilerTimer (val), u26 (ref), unstable_now (val)
    -- types: a2: boolean
    if not enableProfilerTimer then
        return
    end

    if u26 >= 0 then
        local v1 = unstable_now() - u26
        a1.actualDuration = a1.actualDuration + v1

        if a2 then
            a1.selfBaseDuration = v1
        end

        u26 = -1
    end
end

function recordLayoutEffectDuration(a1)
    -- Line: 92
    -- upvalues: enableProfilerTimer (val), enableProfilerCommitHooks (val), u25 (ref), unstable_now (val)
    -- upvalues: Profiler (val)
    if enableProfilerTimer and enableProfilerCommitHooks then
        if u25 >= 0 then
            local stateNode
            local v1 = unstable_now() - u25
            u25 = -1
            local return_ = a1.return_

            while return_ ~= nil do
                if return_.tag == Profiler then
                    stateNode = return_.stateNode
                    stateNode.effectDuration = stateNode.effectDuration + v1

                    return
                end

                return_ = return_.return_
            end
        end
    end
end

function recordPassiveEffectDuration(a1)
    -- Line: 115
    -- upvalues: enableProfilerTimer (val), enableProfilerCommitHooks (val), u27 (ref), unstable_now (val)
    -- upvalues: Profiler (val)
    if enableProfilerTimer and enableProfilerCommitHooks then
        if u27 >= 0 then
            local stateNode
            local v1 = unstable_now() - u27
            u27 = -1
            local return_ = a1.return_

            while return_ ~= nil do
                if return_.tag == Profiler then
                    stateNode = return_.stateNode

                    if stateNode == nil then
                        break
                    end

                    stateNode.passiveEffectDuration = stateNode.passiveEffectDuration + v1

                    return
                end

                return_ = return_.return_
            end
        end
    end
end

function startLayoutEffectTimer()
    -- Line: 143
    -- upvalues: enableProfilerTimer (val), enableProfilerCommitHooks (val), u25 (ref), unstable_now (val)
    if enableProfilerTimer and enableProfilerCommitHooks then
        u25 = unstable_now()
    end
end

function startPassiveEffectTimer()
    -- Line: 150
    -- upvalues: enableProfilerTimer (val), enableProfilerCommitHooks (val), u27 (ref), unstable_now (val)
    if enableProfilerTimer and enableProfilerCommitHooks then
        u27 = unstable_now()
    end
end

function transferActualDuration(a1) -- Line: 157
    local child = a1.child

    while child do
        a1.actualDuration = a1.actualDuration + child.actualDuration
        child = child.sibling
    end
end

return {
    getCommitTime = getCommitTime,
    recordCommitTime = recordCommitTime,
    recordLayoutEffectDuration = recordLayoutEffectDuration,
    recordPassiveEffectDuration = recordPassiveEffectDuration,
    startLayoutEffectTimer = startLayoutEffectTimer,
    startPassiveEffectTimer = startPassiveEffectTimer,
    startProfilerTimer = startProfilerTimer,
    stopProfilerTimerIfRunning = stopProfilerTimerIfRunning,
    stopProfilerTimerIfRunningAndRecordDelta = stopProfilerTimerIfRunningAndRecordDelta,
    transferActualDuration = transferActualDuration,
}