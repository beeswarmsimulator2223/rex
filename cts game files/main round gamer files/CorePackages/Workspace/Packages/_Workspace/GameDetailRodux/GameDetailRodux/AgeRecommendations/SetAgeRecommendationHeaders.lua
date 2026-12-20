-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.SetAgeRecommendationHeaders
-- Decompile time: 0.72 ms

return require((script:FindFirstAncestor("GameDetailRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6; types: a1: string?, a2: string?
        return {headerDisplayName = a1, headerDisplayNameShort = a2}
    end
)