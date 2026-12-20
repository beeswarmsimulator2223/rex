-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFriendRecommendationsFromUserId
-- Decompile time: 0.90 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFriendRecommendationsFromUserId"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return (((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2.targetUserId)):path("friends")):path("recommendations")):queryArgs({source = a2.source})
        end
    )
end