-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetPendingStateModal
-- Decompile time: 1.88 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3) -- Line: 6; upvalues: CHAT_PLATFORM_BASE_URL (val)
        return ((a1(CHAT_PLATFORM_BASE_URL):path("v2")):path("get-modal-sequence")):body({modal_sequence = "pending_state_modal", is_in_experience = a3, conversation_id = a2})
    end
)