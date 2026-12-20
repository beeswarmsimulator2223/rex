-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCurrentlyWearing.NetworkingCurrentlyWearing.networkRequests.createGetItemDetails
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("NetworkingCurrentlyWearing")).Parent
local Dash = require(Parent.Dash)
local CATALOG_URL = require(script.Parent.Parent.CATALOG_URL)

return function(a1) -- Line: 11; upvalues: CATALOG_URL (val), Dash (val)
    return a1.roduxNetworking.POST(
        {Name = "GetItemDetails"},
        function(a1, a2) -- Line: 14; upvalues: CATALOG_URL (upval), Dash (upval)
            return ((((a1(CATALOG_URL):path("v1")):path("catalog")):path("items")):path("details")):body({
                items = Dash.map(
                    a2,
                    function(a1) -- Line: 16
                        return {itemType = "Asset", id = a1}
                    end
                ),
            })
        end
    )
end