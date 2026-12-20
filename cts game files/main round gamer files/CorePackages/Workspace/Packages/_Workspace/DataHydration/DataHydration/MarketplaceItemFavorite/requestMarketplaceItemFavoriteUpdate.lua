-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.requestMarketplaceItemFavoriteUpdate
-- Decompile time: 2.40 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId

require(script.Parent.MarketplaceItemFavoriteStoreTypes)

local MarketplaceItemFavoriteUrlBuilder = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: getLocalPlayerUserId (val), Promise (val), MarketplaceItemFavoriteUrlBuilder (val), HttpRequest (val)
    -- upvalues: HttpService (val)
    -- types: a2: string, a3: boolean
    local v1 = getLocalPlayerUserId()

    if not v1 then
        return Promise.reject({
            ClientError = "Missing or invalid local player ID",
            message = "Cannot update favorite status: missing or invalid local player ID",
        })
    end

    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 32; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
    })(
        MarketplaceItemFavoriteUrlBuilder.buildFavoriteUrl(tostring(v1), a1, a2),
        if not a3 then "DELETE" else "POST",
        {postBody = if not a3 then nil else HttpService:JSONEncode({})}
    )
end