-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createRequestFriendshipFromUserId
-- Decompile time: 1.12 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 19; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "RequestFriendshipFromUserId"},
        function(a1, a2) -- Line: 24; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("users")):id(a2.targetUserId)):path("request-friendship")):body({
                friendshipOriginSourceType = a2.friendshipOriginSourceType,
                senderNickname = a2.senderNickname,
            })
        end
    )
end