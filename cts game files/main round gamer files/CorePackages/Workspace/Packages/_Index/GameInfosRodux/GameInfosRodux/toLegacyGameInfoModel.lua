-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameInfosRodux.GameInfosRodux.toLegacyGameInfoModel
-- Decompile time: 0.48 ms

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
require(Parent.DataHydration)
require(Parent.DiscoveryTypes)

return function(a1) -- Line: 16
    local creator = a1.creator
    return {
        universeId = a1.universeId,
        placeId = a1.rootPlaceId,
        name = a1.name,
        playerCount = a1.playerCount,
        contentMaturity = a1.contentMaturity,
        minimumAge = a1.gameMinimumAge,
        ageRecommendationDisplayName = a1.gameAgeDisplayName,
        creatorId = if not creator then nil else creator.id,
        creatorName = if not creator then nil else creator.name,
    }
end