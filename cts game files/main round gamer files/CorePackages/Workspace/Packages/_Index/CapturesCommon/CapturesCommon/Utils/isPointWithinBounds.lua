-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Utils.isPointWithinBounds
-- Decompile time: 0.67 ms

return function(a1, a2, a3) -- Line: 1; types: a1: userdata, a2: userdata, a3: userdata
    local v1 = false

    if (math.clamp(a1.X, a2.X, a2.X + a3.X)) == a1.X then
        v1 = (math.clamp(a1.Y, a2.Y, a2.Y + a3.Y)) == a1.Y
    end

    return v1
end