-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetChatLandingModal
-- Decompile time: 1.05 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2) -- Line: 6; upvalues: CHAT_PLATFORM_BASE_URL (val)
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v2")):path("get-modal-sequence")):body({modal_sequence = "chat_landing_modal", is_in_experience = a2})):setStatusIds({"chat_landing_modal"})
    end
)