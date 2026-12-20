-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetLuobuFriendsFromUserId
-- Decompile time: 0.80 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetLuobuFriendsFromUserId"},
        function(a1, a2, a3) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("luobu-friends")):queryArgs({
                userOpenId = a3.userOpenId,
                userAccessToken = a3.userAccessToken,
                type = a3.type,
                appType = a3.appType,
            })
        end
    )
end