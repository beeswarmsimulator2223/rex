-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetMetadata
-- Decompile time: 0.73 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default

return function(a1) -- Line: 6; upvalues: default (val), CHAT_PLATFORM_BASE_URL (val)
    return (a1 or default)(("%*/v1/metadata"):format(CHAT_PLATFORM_BASE_URL), "GET")
end