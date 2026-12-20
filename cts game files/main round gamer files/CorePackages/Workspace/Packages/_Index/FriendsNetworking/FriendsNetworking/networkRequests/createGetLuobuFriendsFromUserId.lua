-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetLuobuFriendsFromUserId
-- Decompile time: 0.76 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 4; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetLuobuFriendsFromUserId",
        function(a1, a2, a3) -- Line: 9; upvalues: FRIENDS_URL (upval)
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("luobu-friends")):queryArgs({
                userOpenId = a3.userOpenId,
                userAccessToken = a3.userAccessToken,
                type = a3.type,
                appType = a3.appType,
            })
        end
    )
end