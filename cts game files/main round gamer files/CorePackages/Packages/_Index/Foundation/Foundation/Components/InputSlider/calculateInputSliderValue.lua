-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.calculateInputSliderValue
-- Decompile time: 1.14 ms

local getStepGridPosition = require(script.Parent.getStepGridPosition)
return function(a1, a2, a3, a4, a5)
    -- Line: 11
    -- upvalues: getStepGridPosition (val)
    -- types: a1: number, a2: number, a3: number, a4: number?, a5: userdata
    local v1 = a2 * a3
    local v2 = (math.sign(v1)) * math.floor((math.abs(v1)))

    if v2 == 0 then
        return (math.clamp(a1, a5.Min, a5.Max))
    end

    local v3 = a1 + v2

    if a4 ~= nil then
        local v4 = getStepGridPosition(a1, a4, a5)
        local v5 = if not (v2 > 0) then math.ceil(v4) else math.floor(v4)
        v3 = a5.Min + (v5 + v2) * a4
    end

    return (math.clamp(v3, a5.Min, a5.Max))
end