-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.networkRequests.createValidateFriendRequestNickname
-- Decompile time: 1.00 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 9; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "ValidateFriendRequestNickname"},
        function(a1, a2) -- Line: 14; upvalues: FRIENDS_URL (upval); types: a2: table
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("my")):path("friends")):path("validate-nickname")):body({senderNickname = a2.senderNickname})
        end
    )
end