-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.networkRequests.fetchPurchaseDetails
-- Decompile time: 1.07 ms

local HttpService = game:GetService("HttpService")
local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local LOOK_API_URL = require(CatalogNetworking.LOOK_API_URL)

return function(a1, a2) -- Line: 7; upvalues: HttpService (val), LOOK_API_URL (val); types: a2: table
    return ((a1(
        LOOK_API_URL,
        "POST",
        {postBody = HttpService:JSONEncode({assets = a2})}
    )):andThen(function(a1) -- Line: 10
        return a1.responseBody
    end)):catch(function(a1) -- Line: 13
        warn("[CatalogNetworking] fetchPurchaseDetails failed:", (tostring(a1)))
        return nil
    end)
end