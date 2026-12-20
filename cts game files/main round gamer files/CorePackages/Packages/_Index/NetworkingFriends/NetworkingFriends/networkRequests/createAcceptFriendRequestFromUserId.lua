-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createAcceptFriendRequestFromUserId
-- Decompile time: 0.63 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "AcceptFriendRequestFromUserId"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("users")):id(a2.targetUserId)):path("accept-friend-request")):body({})
        end
    )
end