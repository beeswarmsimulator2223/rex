-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.networkRequests.fetchCollectibleProductIds
-- Decompile time: 1.41 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("CatalogNetworking").Parent
local buildApiSiteUrl = (require(Parent.SocialCommon)).Utils.buildApiSiteUrl
local Dash = require(Parent.Dash)
local u23 = (buildApiSiteUrl("apis")) .. "/marketplace-items/v1/items/details"

return function(a1, a2) -- Line: 11; upvalues: HttpService (val), u23 (val), Dash (val); types: a2: table
    return ((a1(
        u23,
        "POST",
        {postBody = HttpService:JSONEncode({itemIds = a2})}
    )):andThen(function(a1) -- Line: 14; upvalues: Dash (upval)
        return Dash.collectArray(
            a1.responseBody or {},
            function(a1, a2) -- Line: 15
                if a2.collectibleItemId and a2.collectibleProductId then
                    return {
                        collectibleItemId = a2.collectibleItemId,
                        collectibleProductId = a2.collectibleProductId,
                        resaleProductId = a2.lowestAvailableResaleProductId,
                    }
                end

                return nil
            end
        )
    end)):catch(function(a1) -- Line: 26
        warn("[CatalogNetworking] fetchCollectibleProductIds failed:", (tostring(a1)))
        return {}
    end)
end