-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetConversations
-- Decompile time: 2.34 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default
local Object = require(Parent.LuauPolyfill).Object
local GetFFlagEnableSocialCards = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatEnableReactions = (require(Parent.SharedFlags)).FFlagAppChatEnableReactions
local u32 = {include_participants = true, include_user_data = true, include_messages = true}

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: default (val), Object (val), u32 (val), HttpService (val), FFlagAppChatEnableReactions (val)
    -- upvalues: GetFFlagEnableSocialCards (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: table?
    local v1 = Object.assign(
        {},
        u32,
        a3 or {}
    )
    return (a1 or default)(
        ("%*/v1/get-conversations"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                ids = {a2},
                include_participants = v1.include_participants,
                include_user_data = v1.include_user_data,
                include_messages = v1.include_messages,
                check_for_group_up = if not FFlagAppChatEnableReactions then nil else v1.check_for_group_up,
                include_cards = not not GetFFlagEnableSocialCards(),
            }),
        }
    )
end