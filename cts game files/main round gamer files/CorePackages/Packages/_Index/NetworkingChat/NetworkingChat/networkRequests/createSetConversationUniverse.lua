-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createSetConversationUniverse
-- Decompile time: 0.61 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "SetConversationUniverse"},
        function(a1, a2, a3) -- Line: 9; upvalues: CHAT_URL (upval)
            return (((a1(CHAT_URL):path("v2")):path("set-conversation-universe")):body({conversationId = a2, universeId = a3})):setStatusIds({a2})
        end
    )
end