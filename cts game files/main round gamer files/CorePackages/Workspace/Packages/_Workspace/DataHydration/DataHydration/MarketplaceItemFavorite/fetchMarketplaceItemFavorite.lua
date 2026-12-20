-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.fetchMarketplaceItemFavorite
-- Decompile time: 1.37 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId

require(script.Parent.MarketplaceItemFavoriteStoreTypes)

local MarketplaceItemFavoriteUrlBuilder = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)

return function(a1, a2)
    -- Line: 14
    -- upvalues: getLocalPlayerUserId (val), Promise (val), MarketplaceItemFavoriteUrlBuilder (val), HttpRequest (val)
    -- types: a2: string
    local v1 = getLocalPlayerUserId()

    if not v1 then
        return Promise.reject({
            ClientError = "Missing or invalid local player ID",
            message = "Cannot fetch favorite status: missing or invalid local player ID",
        })
    end

    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 26; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(MarketplaceItemFavoriteUrlBuilder.buildFavoriteUrl(tostring(v1), a1, a2), "GET")
end