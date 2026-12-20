-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetChatModerationStatuses
-- Decompile time: 1.62 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return ((require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2) -- Line: 9; upvalues: CHAT_PLATFORM_BASE_URL (val); types: a2: table?
        local v1 = ((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-chat-moderation-statuses")):body({ids = a2 or {}})

        if a2 and #a2 > 0 then
            v1 = v1:setStatusIds(a2)
        end

        return v1
    end
))