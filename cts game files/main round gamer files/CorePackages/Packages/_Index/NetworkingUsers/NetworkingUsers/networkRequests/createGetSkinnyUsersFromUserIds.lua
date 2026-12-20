-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingUsers.NetworkingUsers.networkRequests.createGetSkinnyUsersFromUserIds
-- Decompile time: 0.71 ms

local USERS_URL = require(script.Parent.Parent.USERS_URL)
return function(a1) -- Line: 3; upvalues: USERS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "GetSkinnyUsersFromUserIds"},
        function(a1, a2) -- Line: 6; upvalues: USERS_URL (upval)
            return ((a1(USERS_URL):path("v1")):path("users")):body({userIds = a2})
        end
    )
end