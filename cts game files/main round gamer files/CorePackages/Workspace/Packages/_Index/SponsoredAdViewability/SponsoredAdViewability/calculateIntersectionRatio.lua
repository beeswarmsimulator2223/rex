-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.calculateIntersectionRatio
-- Decompile time: 1.39 ms

return function(a1, a2, a3) -- Line: 8; types: a1: userdata, a2: userdata, a3: table
    local v1 = a2.X * a2.Y

    if v1 <= 0 then
        return 0
    end

    local v2 = a1 + a2
    local v3 = (math.max(0, a3.min.X - a1.X))
        + math.max(0, v2.X - a3.max.X)
    local v4 = (math.max(0, a3.min.Y - a1.Y))
        + math.max(0, v2.Y - a3.max.Y)
    local v5 = a2.X - v3
    local v6 = a2.Y - v4

    if not (v5 <= 0) and not (v6 <= 0) then
        return v5 * v6 / v1
    end

    return 0
end