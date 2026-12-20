-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.MarketplaceItemFavoriteUrlBuilder
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

require(script.Parent.MarketplaceItemFavoriteStoreTypes)

local Url = Http.Url
local u19 = {Asset = "assets", Bundle = "bundles"}
local u20 = {
    Asset = "catalog/v1/favorites/users/assets/favorite",
    Bundle = "catalog/v1/favorites/users/bundles/favorite",
}

return {
    buildFavoriteUrl = function(a1, a2, a3)
        -- Line: 22
        -- upvalues: UrlBuilder (val), Url (val), u19 (val)
        -- types: a1: string, a3: string
        return UrlBuilder.new({
            path = "v1/favorites/users/{userId}/{itemPath}/{itemId}/favorite",
            base = Url.CATALOG_URL,
        })({userId = a1, itemPath = u19[a2], itemId = a3})
    end,
    getEndpointName = function(a1) -- Line: 33; upvalues: u20 (val)
        return u20[a1]
    end,
}