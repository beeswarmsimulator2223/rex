-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.inside
-- Decompile time: 1.42 ms

local toRect = require(script.Parent.toRect)
local returnValue = require(script.Parent.returnValue)

local function isPointInside(a1, a2) -- Line: 4
    local v1 = false

    if a2.Min.X <= a1.X then
        v1 = false

        if a1.X <= a2.Max.X then
            v1 = false

            if a2.Min.Y <= a1.Y then
                v1 = a1.Y <= a2.Max.Y
            end
        end
    end

    return v1
end

return function(a1, a2) -- Line: 26; upvalues: toRect (val), returnValue (val)
    local v1 = toRect(a1)
    local v2 = toRect(a2)
    local Min = v1.Min
    local v3 = false

    if v2.Min.X <= Min.X then
        v3 = false

        if Min.X <= v2.Max.X then
            v3 = false

            if v2.Min.Y <= Min.Y then
                v3 = Min.Y <= v2.Max.Y
            end
        end
    end

    if v3 then
        local Max = v1.Max
        v3 = false

        if v2.Min.X <= Max.X then
            v3 = false

            if Max.X <= v2.Max.X then
                v3 = false

                if v2.Min.Y <= Max.Y then
                    v3 = Max.Y <= v2.Max.Y
                end
            end
        end
    end

    return returnValue(v3, "Is inside the element", "Is not inside the element")
end