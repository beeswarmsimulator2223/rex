-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.NetworkRequests.getOlderMessages
-- Decompile time: 4.12 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local FFlagAppChatIncrementalPaginationProjection = require(AppChat.Flags.FFlagAppChatIncrementalPaginationProjection)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val)
    -- upvalues: FFlagAppChatIncrementalPaginationProjection (val), GetConversationMessageViewModelStore (val)
    -- upvalues: AppChatNetworking (val), FFlagAppChatEnableReactions (val), GetMessageReactionsStore (val)
    -- types: a1: string, a3: string?
    return function(a1_2)
        -- Line: 14
        -- upvalues: FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval), a3 (val), a1 (val)
        -- upvalues: AppChatPerfTracker (upval), FFlagAppChatIncrementalPaginationProjection (upval)
        -- upvalues: GetConversationMessageViewModelStore (upval), AppChatNetworking (upval)
        -- upvalues: FFlagAppChatEnableReactions (upval), GetMessageReactionsStore (upval)
        local v1
        local v2 = FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and a3 == nil

        if v2 then
            v1 = {conversationId = a1}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, v1)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, AppChatPerfTracker.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, v1)
            AppChatPerfTracker.trackRequest(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, "GetOlderMessages", v1)
        end

        if FFlagAppChatIncrementalPaginationProjection then
            GetConversationMessageViewModelStore(false).conversationMessageListStore.setLoading(a1, true)
        end

        local v3 = a1
        v1 = a1_2:dispatch((AppChatNetworking.rodux.GetOlderMessages.API(v3, a3)))

        if v2 then
            v1 = v1:tap(function() -- Line: 46; upvalues: a1 (upval), AppChatPerfTracker (upval)
                local v1 = {conversationId = a1}
                AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, v1)
                AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived, v1)
            end)
        end

        if FFlagAppChatEnableReactions then
            v1 = v1:andThen(function(a1) -- Line: 63; upvalues: GetMessageReactionsStore (upval)
                if a1.responseBody then
                    GetMessageReactionsStore(false).ingestMessageReactions(a1.responseBody.messages)
                end

                return a1
            end)
        end

        if FFlagAppChatIncrementalPaginationProjection then
            v1 = v1:finally(function() -- Line: 72; upvalues: GetConversationMessageViewModelStore (upval), a1 (upval)
                GetConversationMessageViewModelStore(false).conversationMessageListStore.setLoading(a1, false)
            end)
        end

        return v1:catch(function(a1) -- Line: 77
            warn("AppChatNetworking failure in getOlderMessages, Status: " .. tostring(a1))
        end)
    end
end