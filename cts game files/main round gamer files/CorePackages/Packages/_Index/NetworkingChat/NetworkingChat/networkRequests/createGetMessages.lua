-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createGetMessages
-- Decompile time: 0.84 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetMessages"},
        function(a1, a2, a3, a4) -- Line: 9; upvalues: CHAT_URL (upval)
            return (((a1(CHAT_URL):path("v2")):path("get-messages")):queryArgs({conversationId = a2, pageSize = a3, exclusiveStartMessageId = a4})):setStatusIds({a2})
        end
    )
end