-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.snapInputSliderValue
-- Decompile time: 1.00 ms

local getStepGridPosition = require(script.Parent.getStepGridPosition)
return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: getStepGridPosition (val)
    -- types: a1: number, a2: number?, a3: userdata
    local v1 = math.clamp(a1, a3.Min, a3.Max)

    if a2 == nil then
        return v1
    end

    local v2 = a3.Min + math.round((getStepGridPosition(v1, a2, a3))) * a2

    if (math.abs(a3.Max - v1)) < math.abs(v2 - v1) then
        return a3.Max
    end

    return (math.clamp(v2, a3.Min, a3.Max))
end