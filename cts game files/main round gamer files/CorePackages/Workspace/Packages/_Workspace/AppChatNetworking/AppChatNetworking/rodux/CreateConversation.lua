-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.CreateConversation
-- Decompile time: 1.90 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local RoduxNetworking = require(script.Parent.RoduxNetworking)

require(AppChatNetworking.responses.SharedTypes)

return RoduxNetworking.POST(
    script.Name,
    function(a1, a2, a3, a4)
        -- Line: 15
        -- upvalues: LuauPolyfill (val), CHAT_PLATFORM_BASE_URL (val)
        -- types: a3: table, a4: string?
        local v1 = LuauPolyfill.Array.map(
            a3,
            function(a1) -- Line: 21
                return (tonumber(a1))
            end
        )
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("create-conversations")):body({conversations = {{type = a2, name = a4, participant_user_ids = v1}}})):setStatusIds(a3)
    end
)