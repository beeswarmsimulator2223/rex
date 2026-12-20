-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetChatModerationStatuses
-- Decompile time: 1.47 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1, a2)
    -- Line: 8
    -- upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: table?
    return (a1 or default)(
        ("%*/v1/get-chat-moderation-statuses"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {postBody = HttpService:JSONEncode({ids = a2 or {}})}
    )
end