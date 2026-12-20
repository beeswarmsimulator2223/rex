-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.calculateAdjacentStepValue
-- Decompile time: 1.70 ms

local SliderStepDirection = require(script.Parent.SliderStepDirection)
local SliderStepSize = require(script.Parent.SliderStepSize)

return function(a1, a2, a3, a4, a5)
    -- Line: 11
    -- upvalues: SliderStepDirection (val), SliderStepSize (val)
    -- types: a1: number, a3: userdata, a4: number?
    local v1
    local v2 = a3.Max - a3.Min
    local v3 = a2 == SliderStepDirection.Increment

    if a4 and a4 > 0 then
        v1 = if a5 ~= SliderStepSize.Page then
            1
        else
            math.max(1, (math.round(0.1 * v2 / a4)))
        local v4 = (a1 - a3.Min) / a4
        local v5 = math.max(1, (math.abs(v4))) * 1e-06

        return (math.clamp(a3.Min + (if not v3 then math.ceil(v4 - v5) - v1 else math.floor(v4 + v5) + v1) * a4, a3.Min, a3.Max))
    end

    v1 = if a5 ~= SliderStepSize.Page then 0.01 * v2 else 0.1 * v2

    return (math.clamp(a1 + (if not v3 then -v1 else v1), a3.Min, a3.Max))
end