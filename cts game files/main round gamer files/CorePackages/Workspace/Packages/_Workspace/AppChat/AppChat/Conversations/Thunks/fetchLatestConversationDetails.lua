-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.fetchLatestConversationDetails
-- Decompile time: 3.10 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local processConversations = require(script.Parent.processConversations)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local Logger = require(AppChat.Logger)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)

return function(a1)
    -- Line: 18
    -- upvalues: Logger (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
    -- upvalues: AppChatPerfTracker (val), AppChatNetworking (val), processConversations (val)
    -- upvalues: ConversationChannels (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 19
        -- upvalues: Logger (upval), a1 (val), FFlagAppChatPerfTracking (upval)
        -- upvalues: FFlagAppChatMessageTTIMilestones (upval), AppChatPerfTracker (upval), AppChatNetworking (upval)
        -- upvalues: processConversations (upval), ConversationChannels (upval)
        Logger:info("Fetching latest conversation details for conversationId: {}", a1)

        if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones then
            local v1 = {conversationId = a1}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, v1)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, AppChatPerfTracker.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, v1)
            AppChatPerfTracker.trackRequest(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, "GetConversationDetails", v1)
        end

        local v2 = a1

        return ((a1_2:dispatch((AppChatNetworking.rodux.GetConversationDetails.API(v2)))):andThen(function(a1_3)
            -- Line: 45
            -- upvalues: a1_2 (val), processConversations (upval), FFlagAppChatPerfTracking (upval)
            -- upvalues: FFlagAppChatMessageTTIMilestones (upval), a1 (upval), AppChatPerfTracker (upval)
            -- upvalues: ConversationChannels (upval)
            local responseBody = a1_3.responseBody
            assert(responseBody.conversations and #responseBody.conversations == 1, "Expected exactly one conversation in response body")
            a1_2:dispatch((processConversations(responseBody.conversations)))

            if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones then
                local v1 = {conversationId = a1}
                AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, v1)
                AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived, v1)
            end

            return ConversationChannels.fromChannelsApi(responseBody.conversations[1])
        end)):catch(function(a1) -- Line: 72; upvalues: Logger (upval)
            Logger:warning("Failure in fetchLatestConversationDetails, Status: " .. (tostring(a1)))
        end)
    end
end