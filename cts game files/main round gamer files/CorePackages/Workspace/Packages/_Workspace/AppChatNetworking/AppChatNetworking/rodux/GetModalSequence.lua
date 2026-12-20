-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetModalSequence
-- Decompile time: 0.86 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2) -- Line: 34; upvalues: CHAT_PLATFORM_BASE_URL (val)
        return ((a1(CHAT_PLATFORM_BASE_URL):path("v2")):path("get-modal-sequence")):body({
            is_in_experience = a2.isInExperience,
            modal_sequence = a2.modalSequence,
            conversation_id = a2.conversationId,
            friend_id = a2.friendId,
        })
    end
)