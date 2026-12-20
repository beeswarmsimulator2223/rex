-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.formatExperienceRating
-- Decompile time: 0.63 ms

return function(a1, a2, a3, a4) -- Line: 1; types: a1: number, a2: number, a3: string?, a4: boolean?
    if a1 + a2 == 0 then
        return a3 or "--"
    end

    local v1 = math.round(a1 / (a1 + a2) * 100)

    if a4 then
        return (("%*%%"):format(v1))
    end

    return (tostring(v1))
end