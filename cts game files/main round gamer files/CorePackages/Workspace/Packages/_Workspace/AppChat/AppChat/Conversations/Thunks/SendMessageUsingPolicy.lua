-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendMessageUsingPolicy
-- Decompile time: 3.83 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RequestTimeDiag = require(Parent.Analytics).RequestTimeDiag
local FFlagDisableLegacyReportToDiag = require(Parent.SharedFlags.FFlagDisableLegacyReportToDiag)
local Constants = require(AppChat.Constants)
local Promise = require(Parent.Promise)
local StatusCodes = require(Parent.Http).StatusCodes
local ResponseStatus = require(Parent.AppChatNetworking).Constants.ResponseStatus
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local u48 = (require(AppChat.Logger)):new(script.Name)

local function invokeSendMessage(a1, a2) -- Line: 20; upvalues: u48 (val), Promise (val)
    local success, err = pcall(function() -- Line: 21; upvalues: a1 (val), a2 (val)
        return a1:sendMessage(a2)
    end)

    if success then
        return err
    end

    u48:error("sendPolicy:sendMessage threw synchronously: {}", (tostring(err)))

    return Promise.reject({sendMessageSyncError = tostring(err)})
end

return function(a1, a2)
    -- Line: 33
    -- upvalues: FFlagDisableLegacyReportToDiag (val), RequestTimeDiag (val), Constants (val)
    -- upvalues: FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val)
    -- upvalues: invokeSendMessage (val), StatusCodes (val), ResponseStatus (val), Promise (val)
    local u10 = if not FFlagDisableLegacyReportToDiag then
        RequestTimeDiag:new(Constants.PerformanceMeasurement.LUA_CHAT_SEND_MESSAGE)
    else
        nil
    return function(a1_2)
        -- Line: 38
        -- upvalues: a1 (val), FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval)
        -- upvalues: AppChatPerfTracker (upval), invokeSendMessage (upval), u10 (val), StatusCodes (upval)
        -- upvalues: ResponseStatus (upval), Promise (upval)
        a1:onBeforeSendingMessage(a1_2)

        if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones then
            local v1 = {conversationId = a1.conversationId}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, v1)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, AppChatPerfTracker.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, v1)
            AppChatPerfTracker.trackRequest(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataStarted.Name, "SendChatTextMessage", v1)
        end

        return (((invokeSendMessage(a1, a1_2)):andThen(function(a1)
            -- Line: 63
            -- upvalues: u10 (upval), StatusCodes (upval), ResponseStatus (upval), Promise (upval)
            if u10 then
                u10:report()
            end

            if a1
                and a1.responseBody
                and a1.responseCode == StatusCodes.OK
                and a1.responseBody.messages
                and #a1.responseBody.messages ~= 0 then
                if a1.responseBody.messages[1].status
                    and a1.responseBody.messages[1].status ~= ""
                    and a1.responseBody.messages[1].status ~= ResponseStatus.SUCCESS then
                    return Promise.reject(a1)
                end

                return a1
            end

            return Promise.reject(a1)
        end)):andThen(function(a1_3) -- Line: 86; upvalues: a1 (upval), a1_2 (val)
            return a1:onSuccess(a1_2, a1_3)
        end)):catch(function(a1_3) -- Line: 89; upvalues: a1 (upval), a1_2 (val)
            return a1:onFailure(a1_2, a1_3)
        end)
    end
end