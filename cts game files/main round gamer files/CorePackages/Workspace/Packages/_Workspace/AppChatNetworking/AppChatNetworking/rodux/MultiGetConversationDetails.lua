-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.MultiGetConversationDetails
-- Decompile time: 1.54 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local RoduxNetworking = require(script.Parent.RoduxNetworking)
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

return RoduxNetworking.POST(
    script.Name,
    function(a1, a2)
        -- Line: 9
        -- upvalues: CHAT_PLATFORM_BASE_URL (val), GetFFlagEnableSocialCards (val)
        -- types: a2: table
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-conversations")):body({
            include_participants = true,
            include_user_data = true,
            include_messages = true,
            check_for_group_up = true,
            ids = a2,
            include_cards = not not GetFFlagEnableSocialCards(),
        })):setStatusIds(a2)
    end
)