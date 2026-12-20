-- Script path: game:GetService("CorePackages").Packages._Index["NetworkingAliases-31ab8d40-1.15.0"].NetworkingAliases.networkRequests.createSetUserTag
-- Decompile time: 0.61 ms

local ALIAS_URL = require(script.Parent.Parent.ALIAS_URL)
require(script.Parent.Parent.networkingAliasesTypes)

return function(a1) -- Line: 4; upvalues: ALIAS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "SetUserTag"},
        function(a1, a2, a3) -- Line: 9; upvalues: ALIAS_URL (upval); types: a3: string
            return (((a1(ALIAS_URL):path("v1")):path("user")):path("tag")):body({targetUserId = a2, userTag = a3})
        end
    )
end