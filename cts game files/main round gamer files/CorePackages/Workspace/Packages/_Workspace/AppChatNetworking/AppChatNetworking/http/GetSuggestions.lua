-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetSuggestions
-- Decompile time: 1.21 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1, a2, a3, a4)
    -- Line: 8
    -- upvalues: default (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: table, a4: number
    return (a1 or default)(
        ("%*/v1/get-suggestions"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({conversation_id = a2, suggestion_types = a3, max_suggestions = a4}),
        }
    )
end