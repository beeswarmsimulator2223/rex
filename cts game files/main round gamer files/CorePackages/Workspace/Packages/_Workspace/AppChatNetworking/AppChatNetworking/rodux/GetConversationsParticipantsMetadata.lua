-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetConversationsParticipantsMetadata
-- Decompile time: 1.16 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2) -- Line: 6; upvalues: CHAT_PLATFORM_BASE_URL (val); types: a2: table
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-conversations-participants-metadata")):body({conversation_ids = a2})):setStatusIds(a2)
    end
)