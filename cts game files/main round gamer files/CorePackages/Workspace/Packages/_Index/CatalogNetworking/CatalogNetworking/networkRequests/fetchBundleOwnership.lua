-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.networkRequests.fetchBundleOwnership
-- Decompile time: 1.01 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local CATALOG_URL = require(CatalogNetworking.CATALOG_URL)

return function(a1, a2) -- Line: 5; upvalues: CATALOG_URL (val); types: a2: number
    return ((a1(
        ("%*/v1/catalog/items/%*/details?itemType=bundle"):format(CATALOG_URL, a2),
        "GET",
        {}
    )):andThen(function(a1) -- Line: 8; upvalues: a2 (val)
        local responseBody = a1.responseBody

        if responseBody then
            return {id = tostring(a2), owned = responseBody.owned == true}
        end

        return nil
    end)):catch(function(a1) -- Line: 15; upvalues: a2 (val)
        warn("[CatalogNetworking] fetchBundleOwnership failed for bundle", a2, ":", (tostring(a1)))
        return nil
    end)
end