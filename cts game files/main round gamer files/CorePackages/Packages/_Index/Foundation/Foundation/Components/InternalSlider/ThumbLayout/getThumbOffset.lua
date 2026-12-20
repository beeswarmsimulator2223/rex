-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.ThumbLayout.getThumbOffset
-- Decompile time: 0.67 ms

local getThumbTravel = require(script.Parent.getThumbTravel)
return function(a1, a2, a3, a4, a5)
    -- Line: 8
    -- upvalues: getThumbTravel (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: boolean?
    if getThumbTravel(a3, a4, a5) == nil then
        return 0
    end

    if a5 then
        return (a2 - 0.5 - a1 * a3) * a4
    end

    return (a2 - 1 - a1 * (a3 - 1)) * a4
end