-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.networkRequests.createValidateFriendRequestNickname
-- Decompile time: 0.75 ms

local FRIENDS_URL = require(script.Parent.Parent.FRIENDS_URL)
require(script.Parent.Parent.networkingFriendsTypes)

return function(a1) -- Line: 8; upvalues: FRIENDS_URL (val)
    return a1.roduxNetworking.POST(
        "ValidateFriendRequestNickname",
        function(a1, a2) -- Line: 13; upvalues: FRIENDS_URL (upval); types: a2: table
            return (((((a1(
                FRIENDS_URL,
                {currentUserId = a2.currentUserId}
            )):path("v1")):path("my")):path("friends")):path("validate-nickname")):body({senderNickname = a2.senderNickname})
        end
    )
end