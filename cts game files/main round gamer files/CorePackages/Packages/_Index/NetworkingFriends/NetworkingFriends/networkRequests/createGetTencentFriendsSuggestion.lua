-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createGetTencentFriendsSuggestion
-- Decompile time: 0.76 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 5; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetTencentFriendsSuggestion"},
        function(a1, a2) -- Line: 8; upvalues: FRIENDS_URL (upval)
            return ((a1(FRIENDS_URL):path("v1")):path("tecent-friends-suggestion")):queryArgs({
                userOpenId = a2.userOpenId,
                userAccessToken = a2.userAccessToken,
                type = a2.type,
                appType = a2.appType,
            })
        end
    )
end