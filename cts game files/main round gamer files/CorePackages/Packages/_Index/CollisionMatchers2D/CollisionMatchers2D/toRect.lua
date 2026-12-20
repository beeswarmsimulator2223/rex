-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.toRect
-- Decompile time: 0.68 ms

return function(a1) -- Line: 11
    local v1 = typeof(a1)

    if v1 == "Rect" then
        return a1
    end

    if v1 == "Instance" then
        return Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize)
    end
end