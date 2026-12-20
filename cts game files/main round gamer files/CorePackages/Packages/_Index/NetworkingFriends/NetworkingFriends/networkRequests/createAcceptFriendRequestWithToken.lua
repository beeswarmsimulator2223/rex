-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createAcceptFriendRequestWithToken
-- Decompile time: 0.64 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "AcceptFriendRequestWithToken"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("users")):id(a2.targetUserId)):path("accept-friend-request-with-token")):body({friendingToken = a2.friendingToken})
        end
    )
end