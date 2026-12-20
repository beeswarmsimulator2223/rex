-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AssetFavorites.AssetFavorites.Requests.DeleteFavoriteForAsset
-- Decompile time: 0.79 ms

local AssetFavorites = script:FindFirstAncestor("AssetFavorites")
local HttpService = game:GetService("HttpService")
local Parent = AssetFavorites.Parent
local Url = require(Parent.Http).Url

return function(a1, a2, a3) -- Line: 16; upvalues: Url (val), HttpService (val); types: a2: string, a3: string
    return a1(
        string.format("%s/v1/favorites/users/%s/assets/%s/favorite", Url.CATALOG_URL, a2, a3),
        "DELETE",
        {postBody = HttpService:JSONEncode({})}
    )
end