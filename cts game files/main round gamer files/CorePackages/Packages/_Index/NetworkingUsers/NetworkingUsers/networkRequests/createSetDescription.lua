-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUsers.NetworkingUsers.networkRequests.createSetDescription
-- Decompile time: 0.75 ms

local USERS_URL = require(script.Parent.Parent.USERS_URL)
return function(a1) -- Line: 3; upvalues: USERS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "SetDescription"},
        function(a1, a2, a3) -- Line: 6; upvalues: USERS_URL (upval)
            return (((a1(
                USERS_URL,
                {LocalUserId = a2}
            )):path("v1")):path("description")):body({description = a3})
        end
    )
end