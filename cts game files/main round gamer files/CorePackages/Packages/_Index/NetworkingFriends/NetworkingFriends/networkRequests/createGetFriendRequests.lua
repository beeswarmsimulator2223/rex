-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFriendRequests
-- Decompile time: 0.83 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFriendRequests"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("my")):path("friends")):path("requests")):queryArgs({
                fetchMutualFriends = a2.fetchMutualFriends,
                sortOrder = a2.sortOrder,
                limit = a2.limit,
                cursor = a2.cursor,
            })
        end
    )
end