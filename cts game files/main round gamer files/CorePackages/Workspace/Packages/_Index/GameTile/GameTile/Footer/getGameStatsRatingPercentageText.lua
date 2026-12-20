-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.getGameStatsRatingPercentageText
-- Decompile time: 0.93 ms

return function(a1, a2) -- Line: 1
    local v1 = "--"

    if a1 == nil or a1 < 0 then
        a1 = 0
    end

    if a2 == nil or a2 < 0 then
        a2 = 0
    end

    local v2 = a1 + a2

    if v2 > 0 then
        v1 = tostring((math.floor(a1 / v2 * 100)))
    end

    return v1
end