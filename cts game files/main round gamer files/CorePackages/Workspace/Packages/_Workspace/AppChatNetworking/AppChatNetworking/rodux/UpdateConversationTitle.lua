-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.UpdateConversationTitle
-- Decompile time: 0.95 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3) -- Line: 10; upvalues: CHAT_PLATFORM_BASE_URL (val); types: a2: string, a3: string
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("update-conversations")):body({conversations = {{id = a2, name = a3}}})):setStatusIds(a2)
    end
)