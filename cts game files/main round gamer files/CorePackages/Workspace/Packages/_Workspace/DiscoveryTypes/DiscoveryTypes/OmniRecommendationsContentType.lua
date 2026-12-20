-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.OmniRecommendationsContentType
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("DiscoveryTypes")).Parent
return {
    Game = "Game",
    CatalogAsset = "CatalogAsset",
    CatalogBundle = "CatalogBundle",
    RecommendedFriend = "RecommendedFriend",
    GameCoPlay = "GameCoPlay",
    TrendingSearches = "TrendingSearches",
    Song = "Song",
    AdLink = if not require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning then nil else "AdLink",
}