-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFollowingExists
-- Decompile time: 0.57 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "GetFollowingExists"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return (((a1(FRIENDS_URL):path("v1")):path("user")):path("following-exists")):body({targetUserIds = a2.targetUserIds})
        end
    )
end