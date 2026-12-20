-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.DuplicateConversation
-- Decompile time: 2.07 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local RoduxNetworking = require(script.Parent.RoduxNetworking)

require(AppChatNetworking.responses.SharedTypes)

return RoduxNetworking.POST(
    script.Name,
    function(a1, a2, a3) -- Line: 10; upvalues: CHAT_PLATFORM_BASE_URL (val); types: a2: string
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("create-conversations")):body({
            conversations = {
                {
                    type = "group",
                    conversation_to_duplicate = a2,
                    moderation_type = a3,
                    participant_user_ids = {},
                },
            },
        })):setStatusIds({a2})
    end
)