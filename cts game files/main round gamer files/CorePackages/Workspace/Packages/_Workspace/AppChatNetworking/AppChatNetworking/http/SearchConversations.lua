-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.SearchConversations
-- Decompile time: 1.77 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

return function(a1, a2, a3, a4, a5)
    -- Line: 13
    -- upvalues: default (val), HttpService (val), GetFFlagEnableSocialCards (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: string?, a4: number?, a5: string?
    local v1 = {
        include_user_data = true,
        include_participants = true,
        include_messages = true,
        query = a2,
        limit = a4,
    }
    v1.cursor = if a3 == nil then nil else if a3 == "" then nil else a3
    v1.placement = a5
    v1.include_cards = not not GetFFlagEnableSocialCards()
    v1.check_for_group_up = not not GetFFlagIsSquadEnabled()

    return (a1 or default)(
        ("%*/v1/search-conversations"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {postBody = HttpService:JSONEncode(v1)}
    )
end