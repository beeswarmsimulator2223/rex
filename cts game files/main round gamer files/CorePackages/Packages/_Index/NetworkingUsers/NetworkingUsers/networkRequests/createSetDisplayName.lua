-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUsers.NetworkingUsers.networkRequests.createSetDisplayName
-- Decompile time: 0.76 ms

local USERS_URL = require(script.Parent.Parent.USERS_URL)
return function(a1) -- Line: 3; upvalues: USERS_URL (val)
    return a1.roduxNetworking.PATCH(
        {Name = "SetDisplayName"},
        function(a1, a2, a3) -- Line: 6; upvalues: USERS_URL (upval)
            return ((((a1(USERS_URL):path("v1")):path("users")):id(a2)):path("display-names")):body({newDisplayName = a3})
        end
    )
end