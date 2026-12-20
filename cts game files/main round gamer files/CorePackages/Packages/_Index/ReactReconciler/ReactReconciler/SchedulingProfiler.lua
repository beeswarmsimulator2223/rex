-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.SchedulingProfiler
-- Decompile time: 8.15 ms

local v1 = {}
local Parent = script.Parent.Parent
local WeakMap = require(Parent.LuauPolyfill).WeakMap

require(script.Parent.ReactFiberLane)
require(script.Parent.ReactInternalTypes)
require(Parent.Shared)

local enableSchedulingProfiler = require(Parent.Shared).ReactFeatureFlags.enableSchedulingProfiler
local ReactVersion = require(Parent.Shared).ReactVersion
local getComponentName = require(Parent.Shared).getComponentName
local u37 = _G.performance ~= nil
local performance = _G.performance

if not performance then
    performance = {}

    function performance.mark(a1) -- Line: 41
        debug.profilebegin(a1)
        debug.profileend()
    end
end

function formatLanes(a1) -- Line: 47
    return (tostring(a1))
end

local u43 = nil
local u44 = {
    CommitStart = 0,
    CommitStop = 1,
    LayoutEffectsStart = 2,
    LayoutEffectsStop = 3,
    PassiveEffectsStart = 4,
    PassiveEffectsStop = 5,
    RenderStart = 6,
    RenderYield = 7,
    RenderStop = 8,
}

if enableSchedulingProfiler and u37 then
    performance.mark("--react-init-" .. tostring(ReactVersion))
end

function v1.markCommitStarted(a1)
    -- Line: 75
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--commit-start-" .. formatLanes(a1))
        end

        if u43 then
            u43(u44.CommitStart)
        end
    end
end

function v1.markCommitStopped(a1)
    -- Line: 87
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--commit-stop")
        end

        if u43 then
            u43(u44.CommitStop, a1)
        end
    end
end

local u73 = WeakMap.new()
local u74 = 0

function getWakeableID(a1) -- Line: 105; upvalues: u73 (val), u74 (ref)
    if not u73:has(a1) then
        u73:set(a1, u74)

        u74 = u74 + 1
    end

    return u73:get(a1)
end

function v1.markComponentSuspended(a1, a2)
    -- Line: 113
    -- upvalues: enableSchedulingProfiler (val), u37 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u37 then
        local u6 = getWakeableID(a2)
        local u10 = getComponentName(a1.type) or "Unknown"

        performance.mark("--suspense-suspend-" .. (tostring(u6)) .. "-" .. u10)

        a2:andThen(
            function() -- Line: 122; upvalues: performance (upval), u6 (val), u10 (val)
                performance.mark("--suspense-resolved-" .. (tostring(u6)) .. "-" .. u10)
            end,
            function() -- Line: 126; upvalues: performance (upval), u6 (val), u10 (val)
                performance.mark("--suspense-rejected-" .. (tostring(u6)) .. "-" .. u10)
            end
        )
    end
end

function v1.markLayoutEffectsStarted(a1)
    -- Line: 135
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--layout-effects-start-" .. formatLanes(a1))
        end

        if u43 then
            u43(u44.LayoutEffectsStart)
        end
    end
end

function v1.markLayoutEffectsStopped()
    -- Line: 147
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--layout-effects-stop")
        end

        if u43 then
            u43(u44.LayoutEffectsStop)
        end
    end
end

function v1.markPassiveEffectsStarted(a1)
    -- Line: 159
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--passive-effects-start-" .. formatLanes(a1))
        end

        if u43 then
            u43(u44.PassiveEffectsStart)
        end
    end
end

function v1.markPassiveEffectsStopped(a1)
    -- Line: 171
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--passive-effects-stop")
        end

        if u43 then
            u43(u44.PassiveEffectsStop, a1)
        end
    end
end

function v1.markRenderStarted(a1)
    -- Line: 183
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--render-start-" .. formatLanes(a1))
        end

        if u43 then
            u43(u44.RenderStart)
        end
    end
end

function v1.markRenderYielded()
    -- Line: 195
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--render-yield")
        end

        if u43 then
            u43(u44.RenderYield)
        end
    end
end

function v1.markRenderStopped()
    -- Line: 207
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val), u43 (ref), u44 (val)
    if enableSchedulingProfiler then
        if u37 then
            performance.mark("--render-stop")
        end

        if u43 then
            u43(u44.RenderStop)
        end
    end
end

function v1.markRenderScheduled(a1)
    -- Line: 219
    -- upvalues: enableSchedulingProfiler (val), u37 (val), performance (val)
    if enableSchedulingProfiler and u37 then
        performance.mark("--schedule-render-" .. formatLanes(a1))
    end
end

function v1.markForceUpdateScheduled(a1, a2)
    -- Line: 227
    -- upvalues: enableSchedulingProfiler (val), u37 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u37 then
        performance.mark("--schedule-forced-update-" .. (formatLanes(a2)) .. "-" .. (getComponentName(a1.type) or "Unknown"))
    end
end

function v1.markStateUpdateScheduled(a1, a2)
    -- Line: 239
    -- upvalues: enableSchedulingProfiler (val), u37 (val), getComponentName (val), performance (val)
    if enableSchedulingProfiler and u37 then
        performance.mark("--schedule-state-update-" .. (formatLanes(a2)) .. "-" .. (getComponentName(a1.type) or "Unknown"))
    end
end

v1.profilerEventTypes = u44

function v1.registerProfilerEventCallback(a1) -- Line: 254; upvalues: u43 (ref); types: a1: function
    if u43 then
        warn("SchedulingProfiler: Another event callback was already registered.")
    end

    u43 = a1
end

return v1