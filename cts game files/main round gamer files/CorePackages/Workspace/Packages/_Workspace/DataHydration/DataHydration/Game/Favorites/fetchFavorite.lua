-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Favorites.fetchFavorite
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)
local FavoritesUrlBuilder = require(script.Parent.FavoritesUrlBuilder)

return function(a1) -- Line: 10; upvalues: FavoritesUrlBuilder (val), HttpRequest (val); types: a1: string
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(FavoritesUrlBuilder.buildFavoriteUrl(a1), "GET")
end