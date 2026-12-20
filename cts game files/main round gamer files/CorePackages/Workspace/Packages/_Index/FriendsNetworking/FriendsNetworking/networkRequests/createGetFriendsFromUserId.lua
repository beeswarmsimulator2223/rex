-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFriendsFromUserId
-- Decompile time: 0.61 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 8; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.GET(
        "GetFriendsFromUserId",
        function(a1, a2, a3) -- Line: 13; upvalues: FRIENDS_URL (upval); types: a3: table?
            return ((((a1(FRIENDS_URL):path("v1")):path("users")):id(a2)):path("friends")):queryArgs({userSort = a3 and a3.userSort or nil})
        end
    )
end