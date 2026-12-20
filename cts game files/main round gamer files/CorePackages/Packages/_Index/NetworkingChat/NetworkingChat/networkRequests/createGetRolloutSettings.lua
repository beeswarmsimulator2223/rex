-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingChat.NetworkingChat.networkRequests.createGetRolloutSettings
-- Decompile time: 1.08 ms

local Parent = script.Parent.Parent
require(Parent.networkingChatTypes)

local CHAT_URL = require(Parent.CHAT_URL)

return function(a1) -- Line: 6; upvalues: CHAT_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetRolloutSettings"},
        function(a1, a2) -- Line: 9; upvalues: CHAT_URL (upval)
            return ((a1(CHAT_URL):path("v2")):path("get-rollout-settings")):expandedQueryArgsWithIds("featureNames", a2)
        end
    )
end