-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.insideLeftOf
-- Decompile time: 1.27 ms

local toRect = require(script.Parent.toRect)
local returnValue = require(script.Parent.returnValue)

return function(a1, a2, a3) -- Line: 26; upvalues: toRect (val), returnValue (val)
    local v1 = -((toRect(a1)).Max - (toRect(a2)).Max)

    if not a3 then
        return returnValue(0 <= v1.X, "Was not right of the element", "Was too far right of the element")
    end

    if typeof(a3) == "number" then
        a3 = NumberRange.new(a3)
    end

    local v2 = false

    if a3.Min <= v1.X then
        v2 = v1.X <= a3.Max
    end

    return returnValue(v2, "Was within range", "Was not within range ( " .. (tostring(a3)) .. ")")
end