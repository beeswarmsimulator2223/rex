-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Dwell.GameDwellItem
-- Decompile time: 0.43 ms

return {
    identity = function(a1) -- Line: 13; types: a1: table
        local v1 = if not (0 < a1.rank) then
            ("cell:%*"):format(a1.cell)
        else
            ("rank:%*"):format(a1.rank)
        return (("%*/%*/%*/%*"):format(v1, a1.universeId, a1.adFlag, a1.adId))
    end,
}