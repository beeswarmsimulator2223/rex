-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createDeclineAllFriendRequests
-- Decompile time: 0.66 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "DeclineAllFriendRequests",
        function(a1, a2) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("user")):path("friend-requests")):path("decline-all")):body({})
        end
    )
end