-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetConversationDetails
-- Decompile time: 1.45 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local RoduxNetworking = require(script.Parent.RoduxNetworking)
local Parent = AppChatNetworking.Parent
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

return RoduxNetworking.POST(
    script.Name,
    function(a1, a2)
        -- Line: 9
        -- upvalues: CHAT_PLATFORM_BASE_URL (val), GetFFlagEnableSocialCards (val), GetFFlagIsSquadEnabled (val)
        -- types: a2: string
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-conversations")):body({
            include_participants = true,
            include_user_data = true,
            include_messages = true,
            ids = {a2},
            include_cards = not not GetFFlagEnableSocialCards(),
            check_for_group_up = not not GetFFlagIsSquadEnabled(),
        })):setStatusIds({a2})
    end
)