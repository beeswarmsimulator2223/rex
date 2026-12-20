-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingNetworking.UserBlockingNetworking.networkRequests.createGetBlockedUsers
-- Decompile time: 0.88 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 14; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        "GetBlockedUsers",
        function(a1, a2) -- Line: 17; upvalues: API_URL (upval); types: a2: table?
            local v1 = API_URL
            local v2 = ((((a1(
                v1,
                {currentUserId = a2 and a2.currentUserId or nil}
            )):path("user-blocking-api")):path("v1")):path("users")):path("get-blocked-users")
            local v3 = {cursor = a2 and a2.cursor or nil}
            v3.count = a2 and a2.count or nil

            return v2:queryArgs(v3)
        end
    )
end