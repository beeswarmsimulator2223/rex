-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Internal.isInputInsideObject
-- Decompile time: 1.21 ms

return function(a1, a2) -- Line: 1; types: a1: vector, a2: userdata?
    if not a2 then
        return false
    end

    local AbsolutePosition = a2.AbsolutePosition
    local AbsoluteSize = a2.AbsoluteSize
    local v1 = Rect.new(AbsolutePosition, AbsolutePosition + AbsoluteSize)
    local v2 = false

    if v1.Min.X <= a1.X then
        v2 = false

        if v1.Min.Y <= a1.Y then
            v2 = false

            if a1.X <= v1.Max.X then
                v2 = a1.Y <= v1.Max.Y
            end
        end
    end

    return v2
end