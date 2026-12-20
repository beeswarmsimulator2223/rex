-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.isPointInGuiObjectBounds
-- Decompile time: 1.16 ms

return function(a1, a2) -- Line: 1; types: a1: userdata?, a2: userdata
    if not a1 then
        return false
    end

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local X = AbsolutePosition.X
    local Y = AbsolutePosition.Y
    local v1 = AbsolutePosition.X + AbsoluteSize.X
    local v2 = AbsolutePosition.Y + AbsoluteSize.Y
    local v3 = false

    if X <= a2.X then
        v3 = false

        if a2.X <= v1 then
            v3 = false

            if Y <= a2.Y then
                v3 = a2.Y <= v2
            end
        end
    end

    return v3
end