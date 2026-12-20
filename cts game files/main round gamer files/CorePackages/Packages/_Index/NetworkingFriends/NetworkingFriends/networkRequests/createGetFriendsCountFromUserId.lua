-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFriendsCountFromUserId
-- Decompile time: 0.68 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFriendsCountFromUserId"},
        function(a1, a2) -- Line: 14; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):path("count")
        end
    )
end