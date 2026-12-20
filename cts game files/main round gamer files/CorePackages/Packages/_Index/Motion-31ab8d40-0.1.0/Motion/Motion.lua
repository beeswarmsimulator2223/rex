-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.Motion
-- Decompile time: 2.86 ms

require(script.Parent.Types)

local TransitionPreset = require(script.Parent.Enums.TransitionPreset)
local presets = require(script.Parent.Utility.TimingConfigs).presets
local u19 = presets[TransitionPreset.Default]
local v1 = {}

local function getTransition(a1) -- Line: 12; upvalues: u19 (val)
    return a1.transition or {default = u19}
end

function v1.createState(a1, a2) -- Line: 18; upvalues: u19 (val); types: a1: table, a2: table?
    local transition
    local v1 = {transition = {default = a2 and a2.default or u19}}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1[i] = j

        if a2 and a2[i] then
            transition = v1.transition or {default = u19}
            transition[i] = a2[i]
        end
    end

    return v1
end

function v1.transition(a1, a2) -- Line: 40; upvalues: presets (val), u19 (val)
    local v1 = if type(a1) ~= "string" then a1 else presets[a1] or u19
    local v2 = {}
    local duration = v1 and v1.duration or u19.duration
    v2.duration = duration
    local easingStyle = v1 and v1.easingStyle or u19.easingStyle
    v2.easingStyle = easingStyle
    local delay = v1 and v1.delay or u19.delay
    v2.delay = delay

    if a2 then
        if a2.duration then
            v2.duration = a2.duration
        end

        if a2.easingStyle then
            v2.easingStyle = a2.easingStyle
        end

        if a2.delay then
            v2.delay = a2.delay
        end
    end

    return v2
end

function v1.animate(a1, a2) -- Line: 69; upvalues: u19 (val); types: a2: table
    local default, v1

    if not a1 then
        return
    end

    local transition = a1.transition or {default = u19}
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        v1 = transition[i]
        default = if v1 == nil then transition.default else v1

        if not default.delay or not (0 < default.delay) then
            j(a1[i], default)
        else
            local u26 = table.clone(default)
            task.delay(
                default.delay,
                function() -- Line: 88; upvalues: j (val), a1 (val), i (val), u26 (val)
                    j(a1[i], u26)
                end
            )
        end
    end
end

return v1