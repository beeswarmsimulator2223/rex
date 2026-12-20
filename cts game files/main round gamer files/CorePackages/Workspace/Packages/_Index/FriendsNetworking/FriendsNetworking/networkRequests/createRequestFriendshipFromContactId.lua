-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createRequestFriendshipFromContactId
-- Decompile time: 0.87 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 11; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "RequestFriendshipFromContactId",
        function(a1, a2) -- Line: 16; upvalues: FRIENDS_URL (upval); types: a2: table
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("contacts")):id(a2.contactId)):path("request-friendship")):body({})
        end
    )
end