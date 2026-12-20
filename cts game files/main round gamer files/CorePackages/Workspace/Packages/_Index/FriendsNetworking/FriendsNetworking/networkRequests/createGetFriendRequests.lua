-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createGetFriendRequests
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("FriendsNetworking")).Parent
local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)

require(script.Parent.Parent.networkingFriendsTypes)

local FFlagAddFriendsSessionId = (require(Parent.SharedFlags)).FFlagAddFriendsSessionId

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val), FFlagAddFriendsSessionId (val)
    return a1.roduxNetworking.GET(
        "GetFriendRequests",
        function(a1, a2) -- Line: 14; upvalues: FRIENDS_URL (upval), FFlagAddFriendsSessionId (upval)
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("my")):path("friends")):path("requests")):queryArgs({
                uprankUnseen = true,
                fetchMutualFriends = a2.fetchMutualFriends,
                sortOrder = a2.sortOrder,
                limit = a2.limit,
                cursor = a2.cursor,
                sessionId = if not FFlagAddFriendsSessionId then nil else a2.sessionId,
            })
        end
    )
end