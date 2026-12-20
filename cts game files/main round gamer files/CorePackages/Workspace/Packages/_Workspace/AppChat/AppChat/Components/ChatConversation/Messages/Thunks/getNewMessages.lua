-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.Thunks.getNewMessages
-- Decompile time: 5.70 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Promise = require(Parent.Promise)
local FFlagDisableLegacyReportToDiag = require(Parent.SharedFlags.FFlagDisableLegacyReportToDiag)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local Constants = require(AppChat.Constants)
local reportToDiagByCountryCode = require(AppChat.Utils.reportToDiagByCountryCode)
local u34 = (require(AppChat.Logger)):new(script.Name)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)

local function v1(a1) -- Line: 17; upvalues: reportToDiagByCountryCode (val), Constants (val)
    reportToDiagByCountryCode(Constants.PerformanceMeasurement.LUA_CHAT_RECEIVE_MESSAGE, "MessageReceivedTime", tick() - a1)
end

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: u34 (val), AppChatNetworking (val), FFlagAppChatPerfTracking (val)
    -- upvalues: FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val), FFlagDisableLegacyReportToDiag (val)
    -- upvalues: reportToDiagByCountryCode (val), Constants (val), FFlagAppChatEnableReactions (val)
    -- upvalues: GetMessageReactionsStore (val), Promise (val)
    -- types: a1: string, a2: boolean, a3: number
    u34:info("Getting new messages for {}", a1)
    return function(a1_2)
        -- Line: 28
        -- upvalues: a1 (val), AppChatNetworking (upval), u34 (upval), FFlagAppChatPerfTracking (upval)
        -- upvalues: FFlagAppChatMessageTTIMilestones (upval), a2 (val), AppChatPerfTracker (upval)
        -- upvalues: FFlagDisableLegacyReportToDiag (upval), a3 (val), reportToDiagByCountryCode (upval)
        -- upvalues: Constants (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStore (upval)
        -- upvalues: Promise (upval)
        local v1 = {}

        if not a1_2:getState().ChatAppReducer.Conversations[a1] then
            local v2 = a1
            table.insert(
                v1,
                ((a1_2:dispatch((AppChatNetworking.rodux.GetConversationDetails.API(v2)))):catch(function(a1)
                    -- Line: 35
                    -- upvalues: u34 (upval)
                    u34:error((("AppChatNetworking failure in GetConversationDetails: %*"):format((tostring(a1)))))
                end))
            )
        end

        local u28 = FFlagAppChatPerfTracking

        if u28 then
            u28 = FFlagAppChatMessageTTIMilestones

            if u28 then
                u28 = not a2
            end
        end

        if u28 then
            local v3 = {conversationId = a1}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageReceiveTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, v3)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.MessageReceiveTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, AppChatPerfTracker.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, v3)
            AppChatPerfTracker.trackRequest(AppChatPerfTracker.Events.MessageReceiveTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, "GetNewerMessages", v3)
        end

        local v4 = a1
        table.insert(
            v1,
            (((a1_2:dispatch((AppChatNetworking.rodux.GetNewerMessages.API(v4)))):andThen(function(a1_2)
                -- Line: 70
                -- upvalues: FFlagDisableLegacyReportToDiag (upval), a3 (upval), reportToDiagByCountryCode (upval)
                -- upvalues: Constants (upval), u28 (val), a1 (upval), AppChatPerfTracker (upval)
                -- upvalues: FFlagAppChatEnableReactions (upval), GetMessageReactionsStore (upval)
                local v1

                if not FFlagDisableLegacyReportToDiag then
                    v1 = a3
                    local v2 = tick() - v1

                    reportToDiagByCountryCode(Constants.PerformanceMeasurement.LUA_CHAT_RECEIVE_MESSAGE, "MessageReceivedTime", v2)
                end

                if u28 then
                    v1 = {conversationId = a1}
                    AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageReceiveTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, v1)
                    AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.MessageReceiveTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived, v1)
                end

                if FFlagAppChatEnableReactions and a1_2.responseBody then
                    GetMessageReactionsStore(false).ingestMessageReactions(a1_2.responseBody.messages)
                end
            end)):catch(function(a1) -- Line: 92; upvalues: u34 (upval)
                u34:error((("AppChatNetworking failure in GetNewerMessages: %*"):format((tostring(a1)))))
            end))
        )

        return Promise.allSettled(v1)
    end
end