-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Favorites.requestFavoriteUpdate
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local FavoritesUrlBuilder = require(script.Parent.FavoritesUrlBuilder)

return function(a1, a2)
    -- Line: 10
    -- upvalues: FavoritesUrlBuilder (val), HttpService (val), HttpRequest (val)
    -- types: a1: string, a2: boolean
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 18; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(
        FavoritesUrlBuilder.buildFavoriteUpdateUrl(a1),
        "POST",
        {postBody = HttpService:JSONEncode({isFavorited = a2})}
    )
end