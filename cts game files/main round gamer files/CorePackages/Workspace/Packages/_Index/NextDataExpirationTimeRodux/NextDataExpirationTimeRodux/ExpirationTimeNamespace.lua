-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NextDataExpirationTimeRodux.NextDataExpirationTimeRodux.ExpirationTimeNamespace
-- Decompile time: 0.37 ms

local Parent = (script:FindFirstAncestor("NextDataExpirationTimeRodux")).Parent
return {
    GameDetailPage = "GameDetailPage",
    GameDetailPlayability = "GameDetailPlayability",
    GameSortGroup = "GameSortGroup",
    SongDetailPage = if not require(Parent.SharedFlags).FFlagEnableTopSongsSort then nil else "SongDetailPage",
}