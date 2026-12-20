-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createClearNewFriendRequests
-- Decompile time: 0.55 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.DELETE(
        "ClearNewFriendRequests",
        function(a1, a2) -- Line: 14; upvalues: FRIENDS_URL (upval)
            return (((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("my")):path("new-friend-requests")
        end
    )
end