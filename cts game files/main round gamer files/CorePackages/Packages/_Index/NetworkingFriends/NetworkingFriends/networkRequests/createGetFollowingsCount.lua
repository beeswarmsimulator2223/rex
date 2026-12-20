-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFollowingsCount
-- Decompile time: 0.81 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFollowingsCount"},
        function(a1, a2) -- Line: 10; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("followings")):path("count")
        end
    )
end