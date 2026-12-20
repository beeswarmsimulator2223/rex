-- Script path: game:GetService("CorePackages").Packages._Index["NetworkingAliases-31ab8d40-1.15.0"].NetworkingAliases.networkRequests.createGetTagsFromUserIds
-- Decompile time: 0.90 ms

local ALIAS_URL = require(script.Parent.Parent.ALIAS_URL)
require(script.Parent.Parent.networkingAliasesTypes)

return function(a1) -- Line: 4; upvalues: ALIAS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "GetTagsFromUserIds"},
        function(a1, a2) -- Line: 7; upvalues: ALIAS_URL (upval)
            return (((a1(ALIAS_URL):path("v1")):path("user")):path("get-tags")):body({targetUserIds = a2})
        end
    )
end