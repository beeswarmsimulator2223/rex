-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion.Utility.TimingConfigs
-- Decompile time: 3.06 ms

local Parent = script.Parent.Parent
require(Parent.Types)

local TransitionPreset = require(Parent.Enums.TransitionPreset)
local u10 = {}
u10.presets = {
    [TransitionPreset.Default] = {duration = 0.3, delay = 0, easingStyle = {0.2, 0, 0, 1}},
    [TransitionPreset.Quick] = {duration = 0.05, delay = 0, easingStyle = {0.2, 0, 0, 1}},
    [TransitionPreset.Slow] = {duration = 1, delay = 0, easingStyle = {0.2, 0, 0, 1}},
}

function u10.getDefaultTransition() -- Line: 28; upvalues: u10 (val), TransitionPreset (val)
    local v1 = u10.presets[TransitionPreset.Default]
    return {duration = v1.duration, easingStyle = v1.easingStyle, delay = v1.delay}
end

function u10.createDefaultTransitionState() -- Line: 39; upvalues: u10 (val)
    return {default = u10.getDefaultTransition()}
end

return u10