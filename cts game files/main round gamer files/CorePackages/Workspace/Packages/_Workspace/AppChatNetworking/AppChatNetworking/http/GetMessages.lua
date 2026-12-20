-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetMessages
-- Decompile time: 2.00 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: default (val), HttpService (val), GetFFlagEnableSocialCards (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: table, a4: table?
    local v1 = {}

    for i, j in a3 do
        table.insert(
            v1,
            {conversation_id = a2, message_id = j}
        )
    end

    local v2 = {messages = v1}
    v2.include_reactions = if not a4 then false else not not a4.include_reactions
    v2.include_cards = not not GetFFlagEnableSocialCards()

    return (a1 or default)(
        ("%*/v1/get-messages"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {postBody = HttpService:JSONEncode(v2)}
    )
end