-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetLuobuFriendRequests
-- Decompile time: 1.05 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetLuobuFriendRequests",
        function(a1, a2) -- Line: 14; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("my")):path("luobu-friends")):path("requests")):queryArgs({
                userOpenId = a2.userOpenId,
                userAccessToken = a2.userAccessToken,
                type = a2.type,
                appType = a2.appType,
                sortOrder = a2.sortOrder,
                limit = a2.limit,
                cursor = a2.cursor,
            })
        end
    )
end