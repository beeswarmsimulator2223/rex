-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetConversationMetadata
-- Decompile time: 0.99 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).GET(
    script.Name,
    function(a1) -- Line: 6; upvalues: CHAT_PLATFORM_BASE_URL (val)
        return (a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-conversation-metadata")
    end
)