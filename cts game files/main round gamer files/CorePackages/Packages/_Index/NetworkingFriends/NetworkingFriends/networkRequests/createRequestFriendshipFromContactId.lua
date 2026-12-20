-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createRequestFriendshipFromContactId
-- Decompile time: 0.72 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 12; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "RequestFriendshipFromContactId"},
        function(a1, a2) -- Line: 17; upvalues: FRIENDS_URL (upval); types: a2: table
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("contacts")):id(a2.contactId)):path("request-friendship")):body({})
        end
    )
end