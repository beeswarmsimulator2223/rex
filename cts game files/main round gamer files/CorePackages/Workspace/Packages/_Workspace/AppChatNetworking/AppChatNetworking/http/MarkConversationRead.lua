-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.MarkConversationRead
-- Decompile time: 0.92 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1, a2)
    -- Line: 8
    -- upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string
    return (a1 or default)(
        ("%*/v1/mark-conversations"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {postBody = HttpService:JSONEncode({conversation_ids = {a2}})}
    )
end