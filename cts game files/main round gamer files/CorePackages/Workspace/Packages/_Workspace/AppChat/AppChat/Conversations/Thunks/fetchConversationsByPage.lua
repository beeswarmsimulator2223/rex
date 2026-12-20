-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.fetchConversationsByPage
-- Decompile time: 6.30 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local u16 = (require(AppChat.Logger)):new(script.Name)
local processConversations = require(script.Parent.processConversations)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local ReceivedPageConversations = require(AppChat.Conversations.Actions.ReceivedPageConversations)
local RequestPageConversations = require(AppChat.Conversations.Actions.RequestPageConversations)

return function(a1)
    -- Line: 20
    -- upvalues: u16 (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
    -- upvalues: AppChatPerfTracker (val), RequestPageConversations (val), AppChatNetworking (val)
    -- upvalues: processConversations (val), ReceivedPageConversations (val)
    -- types: a1: string?
    u16:info("Fetching conversations by page with cursor {}", a1 or "nil")
    return function(a1_2)
        -- Line: 22
        -- upvalues: FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval), a1 (val)
        -- upvalues: AppChatPerfTracker (upval), RequestPageConversations (upval), AppChatNetworking (upval)
        -- upvalues: processConversations (upval), ReceivedPageConversations (upval), u16 (upval)
        if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and a1 == nil then
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatLandingTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatLandingTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, AppChatPerfTracker.Milestone.PrimaryDataStarted.Subphase.NetworkFetch)
            AppChatPerfTracker.trackRequest(AppChatPerfTracker.Events.ChatLandingTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, "GetUserConversations")
        end

        a1_2:dispatch((RequestPageConversations()))

        local v1 = a1

        return (((a1_2:dispatch((AppChatNetworking.rodux.GetUserConversations.API(v1)))):tap(function(a1_3)
            -- Line: 44
            -- upvalues: a1_2 (val), processConversations (upval), ReceivedPageConversations (upval)
            -- upvalues: FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval), a1 (upval)
            -- upvalues: AppChatPerfTracker (upval)
            a1_2:dispatch((processConversations(a1_3.responseBody.conversations)))
            a1_2:dispatch((ReceivedPageConversations()))

            if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and a1 == nil then
                AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatLandingTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name)
                AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatLandingTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived)
            end
        end)):andThen(function(a1_2) -- Line: 60; upvalues: u16 (upval), a1 (upval)
            local responseBody = a1_2.responseBody

            if responseBody and responseBody.next_cursor and responseBody.next_cursor ~= "" then
                u16:debug("Next cursor found: {}", responseBody.next_cursor)
                return a1, responseBody.next_cursor
            end

            u16:debug("No next cursor found")

            return a1, ""
        end)):catch(function(a1) -- Line: 70; upvalues: a1_2 (val), ReceivedPageConversations (upval), u16 (upval)
            a1_2:dispatch((ReceivedPageConversations()))
            u16:warning("Error in GetUserConversations request. Error: {}", (tostring(a1)))
        end)
    end
end