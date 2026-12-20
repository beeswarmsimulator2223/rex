-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.networkRequests.createGetItemAndBundleDetails
-- Decompile time: 0.70 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local Cryo = require(Parent.Cryo)
local CATALOG_URL = require(CatalogNetworking.CATALOG_URL)

return function(a1) -- Line: 12; upvalues: CATALOG_URL (val), Cryo (val); types: a1: table
    return a1.roduxNetworking.POST(
        "GetItemDetails",
        function(a1, a2) -- Line: 15; upvalues: CATALOG_URL (upval), Cryo (upval); types: a2: table
            return ((((a1(CATALOG_URL):path("v1")):path("catalog")):path("items")):path("details")):body({
                items = Cryo.List.map(
                    a2,
                    function(a1) -- Line: 17
                        return {itemType = a1.itemType, id = a1.assetId}
                    end
                ),
            })
        end
    )
end