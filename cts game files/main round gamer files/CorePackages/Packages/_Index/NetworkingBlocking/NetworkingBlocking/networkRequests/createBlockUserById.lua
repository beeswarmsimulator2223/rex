-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingBlocking.NetworkingBlocking.networkRequests.createBlockUserById
-- Decompile time: 0.68 ms

local Parent_2 = script.Parent.Parent
local ACCOUNT_SETTINGS_URL = require(Parent_2.ACCOUNT_SETTINGS_URL)

return function(a1) -- Line: 13; upvalues: ACCOUNT_SETTINGS_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        {Name = "BlockUserById"},
        function(a1, a2) -- Line: 16; upvalues: ACCOUNT_SETTINGS_URL (upval); types: a2: table
            return (((((a1(
                ACCOUNT_SETTINGS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("users")):id(a2.userId)):path("block")):body({})
        end
    )
end