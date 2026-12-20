-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.ClearGlobalUnreadCount
-- Decompile time: 1.83 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1) -- Line: 8; upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    return (a1 or default)(
        ("%*/v1/clear-global-unread-count"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {postBody = HttpService:JSONEncode({})}
    )
end