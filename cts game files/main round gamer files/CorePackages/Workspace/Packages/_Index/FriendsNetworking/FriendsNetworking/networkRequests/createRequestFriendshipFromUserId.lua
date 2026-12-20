-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createRequestFriendshipFromUserId
-- Decompile time: 1.84 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 18; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "RequestFriendshipFromUserId",
        function(a1, a2) -- Line: 23; upvalues: FRIENDS_URL (upval)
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