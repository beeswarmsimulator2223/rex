-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.SetAgeRecommendation
-- Decompile time: 0.50 ms

return require((script:FindFirstAncestor("GameDetailRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6; types: a1: string
        return {universeId = a1, ageRecommendationDetails = a2}
    end
)