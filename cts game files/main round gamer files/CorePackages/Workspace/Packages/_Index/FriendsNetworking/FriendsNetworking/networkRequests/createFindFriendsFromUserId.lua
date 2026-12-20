-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createFindFriendsFromUserId
-- Decompile time: 0.97 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 10; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "FindFriendsFromUserId",
        function(a1, a2, a3) -- Line: 15; upvalues: FRIENDS_URL (upval); types: a3: table?
            return (((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):path("find")):queryArgs({
                userSort = if not a3 then nil else a3.userSort,
                cursor = if not a3 then nil else a3.cursor,
                limit = if not a3 then nil else a3.limit,
            })
        end
    )
end