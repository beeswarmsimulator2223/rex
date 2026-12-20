-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFriendshipStatuses
-- Decompile time: 1.11 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetFriendshipStatuses",
        function(a1, a2) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return (((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2.currentUserId)):path("friends")):path("statuses")):expandedQueryArgsWithIds("userIds", a2.targetUserIds)
        end
    )
end