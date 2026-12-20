-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFollowingExists
-- Decompile time: 0.59 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "GetFollowingExists",
        function(a1, a2) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return (((a1(FRIENDS_URL):path("v1")):path("user")):path("following-exists")):body({targetUserIds = a2.targetUserIds})
        end
    )
end