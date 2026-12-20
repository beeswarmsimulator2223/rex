-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetConversationMessages
-- Decompile time: 3.48 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagEnableSocialCards = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatRefreshHistoryOnPush = (require(Parent.SharedFlags)).FFlagAppChatRefreshHistoryOnPush

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: default (val), HttpService (val), GetFFlagEnableSocialCards (val)
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: string?, a4: boolean?
    local v1 = ("conversation_id=%*"):format((HttpService:UrlEncode(a2)))

    if a3 ~= nil and a3 ~= "" then
        v1 = ("%*&cursor=%*"):format(v1, (HttpService:UrlEncode(a3)))
    end

    v1 = ("%*&include_cards=%*"):format(v1, if not GetFFlagEnableSocialCards() then "false" else "true")

    if FFlagAppChatRefreshHistoryOnPush and a4 then
        v1 = v1 .. "&include_reactions=true"
    end

    return (a1 or default)(("%*/v1/get-conversation-messages?%*"):format(CHAT_PLATFORM_BASE_URL, v1), "GET")
end