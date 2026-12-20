-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.DebugTracing
-- Decompile time: 6.09 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local v1 = {}
local log = nil

require(script.Parent.ReactFiberLane)

local enableDebugTracing = require(Parent.Shared).ReactFeatureFlags.enableDebugTracing
local u22 = nil
local u23 = {}
local u24 = 0

function decimalToBinaryString(a1) -- Line: 40; types: a1: number
    local v1, v2
    local v3 = ""

    repeat
        v1, v2 = math.modf(a1 / 2)
        v3 = (math.ceil(v2)) .. v3
    until v1 == 0

    return (string.rep("0", 31 - (string.len(v3)))) .. v3
end

local function formatLanes(a1) -- Line: 53
    return "0b" .. decimalToBinaryString(a1)
end

local function group(...) -- Line: 59; upvalues: u23 (val), u22 (ref), console (val), log (ref)
    for i, j in {...} do
        table.insert(u23, j)
    end

    if u22 == nil then
        u22 = console.log
        console.log = log
    end
end

local function groupEnd() -- Line: 69; upvalues: u23 (val), u24 (ref), console (val), u22 (ref)
    local v1
    table.remove(u23, 1)

    while true do
        v1 = u24

        if not (#u23 < v1) then
            break
        end

        console.groupEnd()

        u24 = u24 - 1
    end

    if #u23 == 0 then
        console.log = u22
        u22 = nil
    end
end

function log(...) -- Line: 81; upvalues: u24 (ref), u23 (val), console (val), u22 (ref)
    if u24 < #u23 then
        local v1 = u24 + 1
        local v2 = #u23

        for i = v1, v2 do
            console.group(u23[i])
        end

        u24 = #u23
    end

    if typeof(u22) == "function" then
        u22(...)
        return
    end

    console.log(...)
end

function v1.logCommitStarted(a1) -- Line: 99; upvalues: ReactGlobals (val), enableDebugTracing (val), group (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        group(string.format("* commit (%s)", "0b" .. decimalToBinaryString(a1)), "", "", "")
    end
end

function v1.logCommitStopped() -- Line: 114; upvalues: ReactGlobals (val), enableDebugTracing (val), groupEnd (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        groupEnd()
    end
end

function v1.logComponentSuspended(a1, a2)
    -- Line: 142
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), log (ref)
    -- types: a1: string
    if ReactGlobals.__DEV__ and enableDebugTracing then
        log(string.format("* %s suspended", a1))

        a2:andThen(
            function() -- Line: 156; upvalues: log (upval), a1 (val)
                log(string.format("* %s resolved", a1))
            end,
            function() -- Line: 165; upvalues: log (upval), a1 (val)
                log(string.format("* %s rejected", a1))
            end
        )
    end
end

function v1.logLayoutEffectsStarted(a1)
    -- Line: 180
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), group (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        group(string.format("* layout effects (%s)", "0b" .. decimalToBinaryString(a1)))
    end
end

function v1.logLayoutEffectsStopped()
    -- Line: 195
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), groupEnd (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        groupEnd()
    end
end

function v1.logPassiveEffectsStarted(a1)
    -- Line: 204
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), group (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        group(string.format("* passive effects (%s)", "0b" .. decimalToBinaryString(a1)))
    end
end

function v1.logPassiveEffectsStopped()
    -- Line: 219
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), groupEnd (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        groupEnd()
    end
end

function v1.logRenderStarted(a1) -- Line: 228; upvalues: ReactGlobals (val), enableDebugTracing (val), group (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        group(string.format("* render (%s)", "0b" .. decimalToBinaryString(a1)))
    end
end

function v1.logRenderStopped() -- Line: 243; upvalues: ReactGlobals (val), enableDebugTracing (val), groupEnd (val)
    if ReactGlobals.__DEV__ and enableDebugTracing then
        groupEnd()
    end
end

function v1.logForceUpdateScheduled(a1, a2)
    -- Line: 252
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), log (ref)
    -- types: a1: string
    if ReactGlobals.__DEV__ and enableDebugTracing then
        log(string.format("* %s forced update (%s)", a1, "0b" .. decimalToBinaryString(a2)))
    end
end

function v1.logStateUpdateScheduled(a1, a2, a3)
    -- Line: 267
    -- upvalues: ReactGlobals (val), enableDebugTracing (val), log (ref)
    -- types: a1: string
    if ReactGlobals.__DEV__ and enableDebugTracing then
        log(string.format("* %s updated state (%s)", a1, "0b" .. decimalToBinaryString(a2)))
    end
end

return v1