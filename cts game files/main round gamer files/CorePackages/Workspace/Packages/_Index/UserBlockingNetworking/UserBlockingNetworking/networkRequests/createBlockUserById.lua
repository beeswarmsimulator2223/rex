-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingNetworking.UserBlockingNetworking.networkRequests.createBlockUserById
-- Decompile time: 0.95 ms

local Parent_2 = script.Parent.Parent
local API_URL = require(Parent_2.API_URL)

return function(a1) -- Line: 13; upvalues: API_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "BlockUserById",
        function(a1, a2) -- Line: 16; upvalues: API_URL (upval); types: a2: table
            return ((((((a1(
                API_URL,
                {currentUserId = a2.currentUserId}
            )):path("user-blocking-api")):path("v1")):path("users")):id(a2.userId)):path("block-user")):body({})
        end
    )
end