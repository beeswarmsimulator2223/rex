-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Slider.calculateDirectionalStepValue
-- Decompile time: 1.20 ms

local Foundation = script:FindFirstAncestor("Foundation")
local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)
local SliderStepSize = require(Foundation.Components.InternalSlider.SliderStepSize)

return function(a1, a2, a3, a4, a5)
    -- Line: 14
    -- upvalues: SliderStepSize (val), SliderStepDirection (val)
    -- types: a1: number, a3: userdata, a4: number?
    local v1 = a3.Max - a3.Min
    local v2 = if a5 ~= SliderStepSize.Page then
        if not a4 then 0.01 * v1 else if not (a4 > 0) then 0.01 * v1 else a4
    else
        math.max(0.1 * v1, a4 or 0)

    return (math.clamp(a1 + (if a2 ~= SliderStepDirection.Increment then -v2 else v2), a3.Min, a3.Max))
end