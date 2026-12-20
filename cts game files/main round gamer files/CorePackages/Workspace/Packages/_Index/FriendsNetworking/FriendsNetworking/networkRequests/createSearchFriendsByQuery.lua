-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createSearchFriendsByQuery
-- Decompile time: 1.08 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 11; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "SearchFriendsByQuery",
        function(a1, a2, a3) -- Line: 16; upvalues: FRIENDS_URL (upval); types: a3: table?
            return (((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):path("search")):queryArgs({
                query = if not a3 then nil else a3.query,
                userSort = if not a3 then nil else a3.userSort,
                cursor = if not a3 then nil else a3.cursor,
                limit = if not a3 then nil else a3.limit,
            })
        end
    )
end