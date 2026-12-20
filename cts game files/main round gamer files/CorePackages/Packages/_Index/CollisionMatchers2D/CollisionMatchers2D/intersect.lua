-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.intersect
-- Decompile time: 1.46 ms

local toRect = require(script.Parent.toRect)
local returnValue = require(script.Parent.returnValue)

return function(a1, a2) -- Line: 24; upvalues: toRect (val), returnValue (val)
    local v1 = toRect(a1)
    local v2 = toRect(a2)
    local v3 = false

    if math.abs(v1.Min.X - v2.Min.X) * 2 < v1.Width + v2.Width then
        v3 = math.abs(v1.Min.Y - v2.Min.Y) * 2
            < v1.Height + v2.Height
    end

    return returnValue(v3, "Intersects the element", "Does not intersect the element")
end