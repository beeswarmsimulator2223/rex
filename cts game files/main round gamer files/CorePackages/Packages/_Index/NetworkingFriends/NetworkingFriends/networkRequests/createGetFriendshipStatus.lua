-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFriendshipStatus
-- Decompile time: 0.88 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 6; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFriendshipStatus"},
        function(a1, a2) -- Line: 11; upvalues: FRIENDS_URL (upval)
            return (((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2.currentUserId)):path("friends")):path("statuses")):expandedQueryArgsWithIds(
                "userIds",
                {a2.targetUserId}
            )
        end
    )
end