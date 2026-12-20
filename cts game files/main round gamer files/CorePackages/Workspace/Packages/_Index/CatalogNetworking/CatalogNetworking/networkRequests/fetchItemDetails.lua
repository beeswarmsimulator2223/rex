-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.networkRequests.fetchItemDetails
-- Decompile time: 1.01 ms

local HttpService = game:GetService("HttpService")
local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local CATALOG_URL = require(CatalogNetworking.CATALOG_URL)

return function(a1, a2) -- Line: 7; upvalues: HttpService (val), CATALOG_URL (val); types: a2: table
    local v1 = HttpService:JSONEncode({items = a2})
    return ((a1(
        ("%*/v1/catalog/items/details"):format(CATALOG_URL),
        "POST",
        {postBody = v1}
    )):andThen(function(a1) -- Line: 12
        return a1.responseBody
    end)):catch(function(a1) -- Line: 15
        warn("[CatalogNetworking] fetchItemDetails failed:", (tostring(a1)))
        return nil
    end)
end