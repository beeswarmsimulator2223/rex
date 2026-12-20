-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingBlocking.NetworkingBlocking.networkRequests.createGetBlockedUsers
-- Decompile time: 1.82 ms

local Parent_2 = script.Parent.Parent
local ACCOUNT_SETTINGS_URL = require(Parent_2.ACCOUNT_SETTINGS_URL)

return function(a1) -- Line: 12; upvalues: ACCOUNT_SETTINGS_URL (val); types: a1: table
    return a1.roduxNetworking.GET(
        {Name = "GetBlockedUsers"},
        function(a1, a2) -- Line: 15; upvalues: ACCOUNT_SETTINGS_URL (upval); types: a2: table?
            local v1 = ACCOUNT_SETTINGS_URL
            return (((a1(
                v1,
                {currentUserId = a2 and a2.currentUserId or nil}
            )):path("v1")):path("users")):path("get-detailed-blocked-users")
        end
    )
end