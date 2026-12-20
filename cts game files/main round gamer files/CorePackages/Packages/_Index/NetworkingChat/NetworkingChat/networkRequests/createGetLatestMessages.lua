-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createGetLatestMessages
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetLatestMessages"},
        function(a1, a2, a3) -- Line: 9; upvalues: CHAT_URL (upval)
            return (((a1(CHAT_URL):path("v2")):path("multi-get-latest-messages")):queryArgs({pageSize = a3})):expandedQueryArgsWithIds("conversationIds", a2)
        end
    )
end