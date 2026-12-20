-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.RemoveUserFromConversation
-- Decompile time: 1.05 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3) -- Line: 6; upvalues: CHAT_PLATFORM_BASE_URL (val); types: a2: string, a3: string
        local v1 = tonumber(a3)
        assert(v1, "Invalid removingUserId provided. Could not be converted to a number.")

        return ((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("remove-users")):body({conversation_id = a2, user_ids = {v1}})
    end
)