-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createSendGameLinkMessage
-- Decompile time: 0.64 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "SendGameLinkMessage"},
        function(a1, a2, a3, a4) -- Line: 9; upvalues: CHAT_URL (upval)
            return (((a1(CHAT_URL):path("v2")):path("send-game-link-message")):body({universeId = a2, conversationId = a3, decorators = a4})):setStatusIds({a3})
        end
    )
end