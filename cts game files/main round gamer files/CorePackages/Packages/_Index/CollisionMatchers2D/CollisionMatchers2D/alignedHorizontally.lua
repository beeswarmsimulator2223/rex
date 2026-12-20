-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.alignedHorizontally
-- Decompile time: 1.19 ms

local toRect = require(script.Parent.toRect)
local returnValue = require(script.Parent.returnValue)

return function(a1, a2, a3) -- Line: 28; upvalues: toRect (val), returnValue (val)
    local v1 = toRect(a1)
    local v2 = toRect(a2)

    if a3 == Enum.HorizontalAlignment.Left then
        return returnValue(v1.Min.X == v2.Min.X, "", "")
    end

    if a3 == Enum.HorizontalAlignment.Center then
        return returnValue(((v1.Min + v1.Max) / 2).X == ((v2.Min + v2.Max) / 2).X, "", "")
    end

    if a3 == Enum.HorizontalAlignment.Right then
        return returnValue(v1.Max.X == v2.Max.X, "", "")
    end

    return returnValue(false, "Invalid horizontal alignment!")
end