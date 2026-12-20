-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.GetOlderMessages
-- Decompile time: 2.47 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)
local RoduxNetworking = require(script.Parent.RoduxNetworking)
local GetFFlagEnableSocialCards = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatEnableReactions = (require(Parent.SharedFlags)).FFlagAppChatEnableReactions

return RoduxNetworking.GET(
    script.Name,
    function(a1, a2, a3)
        -- Line: 17
        -- upvalues: CHAT_PLATFORM_BASE_URL (val), GetFFlagEnableSocialCards (val), FFlagAppChatEnableReactions (val)
        return (((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("get-conversation-messages")):queryArgs({
            conversation_id = a2,
            cursor = a3,
            include_cards = not not GetFFlagEnableSocialCards(),
            include_reactions = if not FFlagAppChatEnableReactions then nil else true,
        })):setStatusIds({a2})
    end
)