-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.alignedVertically
-- Decompile time: 1.06 ms

local toRect = require(script.Parent.toRect)
local returnValue = require(script.Parent.returnValue)

return function(a1, a2, a3) -- Line: 29; upvalues: toRect (val), returnValue (val)
    local v1 = toRect(a1)
    local v2 = toRect(a2)

    if a3 == Enum.VerticalAlignment.Top then
        return returnValue(v1.Min.Y == v2.Min.Y, "", "")
    end

    if a3 == Enum.VerticalAlignment.Center then
        return returnValue(((v1.Min + v1.Max) / 2).Y == ((v2.Min + v2.Max) / 2).Y, "", "")
    end

    if a3 == Enum.VerticalAlignment.Bottom then
        return returnValue(v1.Max.Y == v2.Max.Y, "", "")
    end

    return returnValue(false, "Invalid VerticalAlignment!")
end