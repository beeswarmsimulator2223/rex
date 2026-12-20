-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.SetMessagesReactions
-- Decompile time: 1.66 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1, a2, a3, a4, a5)
    -- Line: 9
    -- upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: string, a4: string, a5: string?
    return (a1 or default)(
        ("%*/v1/set-message-reaction"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({conversation_id = a2, message_id = a3, emote_id = a4, current_emote_id = a5}),
        }
    )
end