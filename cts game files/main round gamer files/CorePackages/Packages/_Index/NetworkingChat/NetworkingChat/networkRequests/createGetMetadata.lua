-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createGetMetadata
-- Decompile time: 0.58 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetMetadata"},
        function(a1) -- Line: 9; upvalues: CHAT_URL (upval)
            return (a1(CHAT_URL):path("v2")):path("metadata")
        end
    )
end