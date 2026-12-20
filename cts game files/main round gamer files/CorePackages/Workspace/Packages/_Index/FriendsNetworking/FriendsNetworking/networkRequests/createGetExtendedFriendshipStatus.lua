-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetExtendedFriendshipStatus
-- Decompile time: 0.90 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 6; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetExtendedFriendshipStatus",
        function(a1, a2) -- Line: 11; upvalues: FRIENDS_URL (upval); types: a2: table
            return ((((a1(FRIENDS_URL):path("v1")):path("my")):path("friends")):id(a2.targetUserId)):path("status")
        end
    )
end