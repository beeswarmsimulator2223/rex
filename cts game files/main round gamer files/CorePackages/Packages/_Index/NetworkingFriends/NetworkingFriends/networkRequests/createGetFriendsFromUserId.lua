-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetFriendsFromUserId
-- Decompile time: 0.92 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetFriendsFromUserId"},
        function(a1, a2, a3) -- Line: 12; upvalues: FRIENDS_URL (upval); types: a3: table?
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):queryArgs({userSort = a3 and a3.userSort or nil})
        end
    )
end