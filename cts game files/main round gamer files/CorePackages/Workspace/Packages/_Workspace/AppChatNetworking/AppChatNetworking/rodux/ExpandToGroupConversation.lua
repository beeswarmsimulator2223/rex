-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.ExpandToGroupConversation
-- Decompile time: 2.68 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3)
        -- Line: 10
        -- upvalues: LuauPolyfill (val), CHAT_PLATFORM_BASE_URL (val)
        -- types: a2: string, a3: table
        local v1 = LuauPolyfill.Array.map(
            a3,
            function(a1) -- Line: 11
                return (tonumber(a1))
            end
        )
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("expand-to-group-conversation")):body({source_conversation_id = a2, participant_user_ids = v1})):setStatusIds({a2})
    end
)