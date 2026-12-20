-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetTencentFriendsSuggestion
-- Decompile time: 0.72 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetTencentFriendsSuggestion",
        function(a1, a2) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return ((a1(FRIENDS_URL):path("v1")):path("tecent-friends-suggestion")):queryArgs({
                userOpenId = a2.userOpenId,
                userAccessToken = a2.userAccessToken,
                type = a2.type,
                appType = a2.appType,
            })
        end
    )
end