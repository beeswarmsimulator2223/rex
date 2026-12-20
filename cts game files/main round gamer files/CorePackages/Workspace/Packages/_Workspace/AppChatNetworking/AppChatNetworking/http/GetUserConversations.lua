-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.GetUserConversations
-- Decompile time: 2.42 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local default = require(AppChatNetworking.url.HttpRequest).default
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

local function appendQueryArgs(a1, a2) -- Line: 11; upvalues: HttpService (val); types: a1: string, a2: table
    local v1 = {}

    for i, j in a2 do
        if j ~= nil then
            table.insert(v1, (("%*=%*"):format(HttpService:UrlEncode(i), (HttpService:UrlEncode((tostring(j)))))))
        end
    end

    if #v1 == 0 then
        return a1
    end

    return (("%*?%*"):format(a1, (table.concat(v1, "&"))))
end

return function(a1, a2)
    -- Line: 26
    -- upvalues: default (val), GetFFlagEnableSocialCards (val), GetFFlagIsSquadEnabled (val), appendQueryArgs (val)
    -- upvalues: CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string?
    local v1 = {
        include_user_data = true,
        cursor = if a2 == nil then nil else if a2 == "" then nil else a2,
    }
    v1.include_cards = not not GetFFlagEnableSocialCards()
    v1.check_for_group_up = not not GetFFlagIsSquadEnabled()

    return (a1 or default)(appendQueryArgs(("%*/v1/get-user-conversations"):format(CHAT_PLATFORM_BASE_URL), v1), "GET")
end