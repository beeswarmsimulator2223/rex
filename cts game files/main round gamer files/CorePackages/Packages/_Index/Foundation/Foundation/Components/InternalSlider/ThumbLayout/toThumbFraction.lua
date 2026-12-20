-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.ThumbLayout.toThumbFraction
-- Decompile time: 0.45 ms

local getThumbTravel = require(script.Parent.getThumbTravel)
return function(a1, a2, a3, a4)
    -- Line: 5
    -- upvalues: getThumbTravel (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = getThumbTravel(a3, a4)

    if v1 == nil then
        return a1
    end

    return (math.clamp((a1 - (a2 - 1) * a4) / v1, 0, 1))
end