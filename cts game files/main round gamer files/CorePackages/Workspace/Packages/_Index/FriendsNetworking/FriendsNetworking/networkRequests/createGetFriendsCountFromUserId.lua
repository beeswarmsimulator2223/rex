-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFriendsCountFromUserId
-- Decompile time: 0.68 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 8; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetFriendsCountFromUserId",
        function(a1, a2) -- Line: 11; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):path("count")
        end
    )
end