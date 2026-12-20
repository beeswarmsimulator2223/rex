-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Favorites.FavoritesUrlBuilder
-- Decompile time: 1.35 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = Http.Url
local v1 = UrlBuilder.new({path = "v1/games/favorites", base = Url.GAME_URL})
local v2 = UrlBuilder.new({path = "v1/games/favorites/update", base = Url.GAME_URL})

return {
    buildFavoriteUrl = function(a1) -- Line: 14; upvalues: UrlBuilder (val), Url (val); types: a1: string
        return UrlBuilder.new({path = "v1/games/{universeId}/favorites", base = Url.GAME_URL})({universeId = a1})
    end,
    buildFavoriteUpdateUrl = function(a1) -- Line: 28; upvalues: UrlBuilder (val), Url (val); types: a1: string
        return UrlBuilder.new({path = "v1/games/{universeId}/favorites", base = Url.GAME_URL})({universeId = a1})
    end,
    FAVORITE_URL = v1,
    FAVORITE_UPDATE_URL = v2,
}