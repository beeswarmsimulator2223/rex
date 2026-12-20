-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFriendRequestsCount
-- Decompile time: 0.53 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetFriendRequestsCount",
        function(a1, a2) -- Line: 7; upvalues: FRIENDS_URL (upval)
            return (((a1(FRIENDS_URL):path("v1")):path("user")):path("friend-requests")):path("count")
        end
    )
end