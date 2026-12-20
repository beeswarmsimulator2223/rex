-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Middleware.ChatModerationStatusHydrationMiddleware
-- Decompile time: 2.64 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local ClearUserSpecificData = require(Parent.UserLib).Actions.ClearUserSpecificData
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local GetChatModerationStatusDataHydration = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local FFlagAppChatReactiveFeatureRestrictions = (require(Parent.SharedFlags)).FFlagAppChatReactiveFeatureRestrictions

return function(a1, a2)
    -- Line: 14
    -- upvalues: AppChatNetworking (val), GetChatModerationStatusDataHydration (val)
    -- upvalues: FFlagAppChatReactiveFeatureRestrictions (val), RemovedConversation (val), ClearUserSpecificData (val)
    -- types: a1: function
    return function(a1_2)
        -- Line: 15
        -- upvalues: a1 (val), AppChatNetworking (upval), GetChatModerationStatusDataHydration (upval)
        -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), RemovedConversation (upval)
        -- upvalues: ClearUserSpecificData (upval)
        local v1 = a1(a1_2)

        if a1_2.type == AppChatNetworking.rodux.GetChatModerationStatuses.Succeeded.name then
            local ids = a1_2.postBody and a1_2.postBody.ids or {}
            GetChatModerationStatusDataHydration(false).ingestResponse(
                a1_2.responseBody,
                {
                    includeUser = FFlagAppChatReactiveFeatureRestrictions or #ids == 0,
                    conversationIds = ids,
                }
            )

            return v1
        end

        if a1_2.type == RemovedConversation.name and a1_2.conversationId then
            GetChatModerationStatusDataHydration(false).setConversationStatusNone(a1_2.conversationId)
            return v1
        end

        if a1_2.type == ClearUserSpecificData.name then
            GetChatModerationStatusDataHydration(false).clear()
        end

        return v1
    end
end