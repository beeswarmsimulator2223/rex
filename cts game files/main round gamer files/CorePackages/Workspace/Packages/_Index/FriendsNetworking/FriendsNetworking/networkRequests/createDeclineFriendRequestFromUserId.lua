-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createDeclineFriendRequestFromUserId
-- Decompile time: 0.68 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "DeclineFriendRequesterUserId",
        function(a1, a2) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("users")):id(a2.targetUserId)):path("decline-friend-request")):body({})
        end
    )
end