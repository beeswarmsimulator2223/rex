-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetSchedulerFlagOverrides
-- Decompile time: 13.79 ms

local u5 = game:DefineFastInt("LuaAppSchedulerYieldInterval", -1)
local u11 = game:DefineFastInt("LuaAppSchedulerDeferredWork", -1)
local u17 = game:DefineFastInt("LuaAppSchedulerHeartbeatFrameMarker", -1)
local u23 = game:DefineFastInt("LuaAppSchedulerTargetMsByHeartbeatDelta", -1)
local u29 = game:DefineFastInt("LuaAppSchedulerNumberOfLookbackFrames", -1)
local u35 = game:DefineFastInt("LuaAppSchedulerLookbackUseRingBuffer", -1)
local u41 = game:DefineFastInt("LuaAppSchedulerDesiredFrameRate", -1)
local u47 = game:DefineFastInt("LuaAppSchedulerMinimumFrameRate", -1)
local u53 = game:DefineFastInt("LuaInExpSchedulerYieldInterval", -1)
local u59 = game:DefineFastInt("LuaInExpSchedulerDeferredWork", -1)
local u65 = game:DefineFastInt("LuaInExpSchedulerHeartbeatFrameMarker", -1)
local u71 = game:DefineFastInt("LuaInExpSchedulerTargetMsByHeartbeatDelta", -1)
local u77 = game:DefineFastInt("LuaInExpSchedulerNumberOfLookbackFrames", -1)
local u83 = game:DefineFastInt("LuaInExpSchedulerLookbackUseRingBuffer", -1)
local u89 = game:DefineFastInt("LuaInExpSchedulerDesiredFrameRate", -1)
local u95 = game:DefineFastInt("LuaInExpSchedulerMinimumFrameRate", -1)

local function buildFlags(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 36
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: number
    local v1 = {}
    local v2 = false

    if a1 ~= -1 then
        v1.yieldInterval = a1
        v2 = true
    end

    if a2 ~= -1 then
        v1.deferredWork = a2 == 1
        v2 = true
    end

    if a3 ~= -1 then
        v1.heartbeatFrameMarker = a3 == 1
        v2 = true
    end

    if a4 ~= -1 then
        v1.targetMsByHeartbeatDelta = a4 == 1
        v2 = true
    end

    if a5 ~= -1 then
        v1.numberOfLookbackFrames = a5
        v2 = true
    end

    if a6 ~= -1 then
        v1.lookbackUseRingBuffer = a6 == 1
        v2 = true
    end

    if a7 ~= -1 then
        v1.desiredFrameRate = a7
        v2 = true
    end

    if a8 ~= -1 then
        v1.minimumFrameRate = a8
        v2 = true
    end

    if v2 then
        return v1
    end

    return nil
end

return {
    getApp = function()
        -- Line: 88
        -- upvalues: buildFlags (val), u5 (val), u11 (val), u17 (val), u23 (val), u29 (val), u35 (val), u41 (val)
        -- upvalues: u47 (val)
        return (buildFlags(u5, u11, u17, u23, u29, u35, u41, u47))
    end,
    getInExp = function()
        -- Line: 103
        -- upvalues: buildFlags (val), u53 (val), u59 (val), u65 (val), u71 (val), u77 (val), u83 (val), u89 (val)
        -- upvalues: u95 (val)
        return (buildFlags(u53, u59, u65, u71, u77, u83, u89, u95))
    end,
}