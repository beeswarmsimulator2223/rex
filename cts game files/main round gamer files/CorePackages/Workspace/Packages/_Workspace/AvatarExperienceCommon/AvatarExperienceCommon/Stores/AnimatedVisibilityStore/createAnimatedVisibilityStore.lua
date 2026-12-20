-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AnimatedVisibilityStore.createAnimatedVisibilityStore
-- Decompile time: 2.86 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local Signals = require(Parent.Signals)
local Otter = require(Parent.Otter)
local u12 = {dampingRatio = 1, frequency = 3, restingVelocityLimit = 0.1, restingPositionLimit = 0.1}

return function(a1) -- Line: 38; upvalues: Signals (val), Otter (val), u12 (val); types: a1: number?
    local v1 = a1 or 1
    local v2, u6 = Signals.createSignal(v1)
    local v3, u11 = Signals.createSignal(false)
    local v4, u20 = Signals.createSignal(v1 > 0.5)
    local u25 = Otter.createSingleMotor(v1)
    local u26 = u12

    u25:onStep(function(a1) -- Line: 51; upvalues: u6 (val)
        u6(a1)
    end)

    u25:onComplete(function() -- Line: 55; upvalues: u11 (val)
        u11(false)
    end)

    return {
        getVisibilityRatio = v2,
        getIsVisible = v4,
        getIsAnimating = v3,
        show = function() -- Line: 60; upvalues: u20 (val), u11 (val), u25 (val), Otter (upval), u26 (val)
            u20(true)
            u11(true)
            u25:setGoal((Otter.spring(1, u26)))
        end,
        hide = function() -- Line: 67; upvalues: u20 (val), u11 (val), u25 (val), Otter (upval), u26 (val)
            u20(false)
            u11(true)
            u25:setGoal((Otter.spring(0, u26)))
        end,
        destroy = function() -- Line: 73; upvalues: u25 (val)
            u25:destroy()
        end,
    }
end