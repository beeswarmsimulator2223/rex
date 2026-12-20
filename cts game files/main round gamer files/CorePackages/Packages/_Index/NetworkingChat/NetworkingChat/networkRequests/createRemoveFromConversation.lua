-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createRemoveFromConversation
-- Decompile time: 0.60 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "RemoveFromConversation"},
        function(a1, a2, a3) -- Line: 9; upvalues: CHAT_URL (upval)
            return (((a1(CHAT_URL):path("v2")):path("remove-from-conversation")):body({participantUserId = a2, conversationId = a3})):setStatusIds({a3})
        end
    )
end