-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.ThumbLayout.toThumbTrackFraction
-- Decompile time: 0.57 ms

local getThumbTravel = require(script.Parent.getThumbTravel)
return function(a1, a2, a3, a4)
    -- Line: 8
    -- upvalues: getThumbTravel (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = getThumbTravel(a3, a4)

    if v1 == nil then
        return a1
    end

    return a1 * v1 + (a2 - 1) * a4
end