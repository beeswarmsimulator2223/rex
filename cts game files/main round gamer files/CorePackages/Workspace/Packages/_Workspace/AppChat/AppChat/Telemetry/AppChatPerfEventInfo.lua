-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.AppChatPerfEventInfo
-- Decompile time: 7.53 ms

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatPerfEvent = require(AppChat.Telemetry.AppChatPerfEvent)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local u13 = {
    ChatLandingTTI = {baseName = "AppChat_TTI_ChatLanding", page = "ChatLanding"},
    ChatConversationTTI = {baseName = "AppChat_TTI_ChatConversation", page = "ChatConversation"},
    MessageSendTTI = {baseName = "AppChat_TTI_MessageSend", page = "ChatConversation"},
    MessageReceiveTTI = {baseName = "AppChat_TTI_MessageReceive", page = "ChatConversation"},
}
local u18 = {}
u18.ScrollConversationList = {name = "AppChat_Scroll_ConversationList", parentTTI = AppChatPerfEvent.ChatLandingTTI}
u18.PaginationConversationList = {name = "AppChat_Pagination_ConversationList", parentTTI = AppChatPerfEvent.ChatLandingTTI}
u18.ScrollMessageList = {name = "AppChat_Scroll_MessageList", parentTTI = AppChatPerfEvent.ChatConversationTTI}
u18.PaginationMessageList = {name = "AppChat_Pagination_MessageList", parentTTI = AppChatPerfEvent.ChatConversationTTI}
u18.MessageSendToPendingRender = {name = "AppChat_Message_SendToPendingRender", parentTTI = AppChatPerfEvent.ChatConversationTTI}
u18.MessageSendResponseToFinalRender = {
    name = "AppChat_Message_SendResponseToFinalRender",
    parentTTI = AppChatPerfEvent.ChatConversationTTI,
}
u18.MessageSendToFinalRender = {name = "AppChat_Message_SendToFinalRender", parentTTI = AppChatPerfEvent.ChatConversationTTI}
u18.MessageReceiveToRender = {name = "AppChat_Message_ReceiveToRender", parentTTI = AppChatPerfEvent.ChatConversationTTI}
u18.TopBarRenderInterval = {name = "AppChat_TopBar_RenderInterval", parentTTI = AppChatPerfEvent.ChatLandingTTI}

return {
    TTI_CATEGORY = "AppChat",
    Events = AppChatPerfEvent,
    isTTIEvent = function(a1) -- Line: 104; upvalues: u13 (val)
        return u13[a1] ~= nil
    end,
    isIntervalEvent = function(a1) -- Line: 108; upvalues: u18 (val)
        return u18[a1] ~= nil
    end,
    getTTIBaseName = function(a1) -- Line: 116; upvalues: u13 (val)
        return u13[a1].baseName
    end,
    getTTIPage = function(a1) -- Line: 120; upvalues: u13 (val)
        return u13[a1].page
    end,
    getTTICategory = function() -- Line: 124
        return "AppChat"
    end,
    buildTTIEventName = function(a1, a2, a3) -- Line: 129; upvalues: u13 (val), ChatPlacementContext (val); types: a3: boolean
        local baseName = u13[a1].baseName
        return baseName
            .. (if not ChatPlacementContext.isPlacementInExperience(a2) then "_UA" else "_InExp")
                .. (if not a3 then "_Warm" else "_Cold")
    end,
    getIntervalName = function(a1) -- Line: 145; upvalues: u18 (val)
        return u18[a1].name
    end,
    getParentTTI = function(a1) -- Line: 149; upvalues: u18 (val)
        return u18[a1].parentTTI
    end,
    getIntervalsForTTI = function(a1) -- Line: 154; upvalues: u18 (val)
        local v1 = {}

        for i, j in u18 do
            if j.parentTTI == a1 then
                table.insert(v1, i)
            end
        end

        return v1
    end,
}