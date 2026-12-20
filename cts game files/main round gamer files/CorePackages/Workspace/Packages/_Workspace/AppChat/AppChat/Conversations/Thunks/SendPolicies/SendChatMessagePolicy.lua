-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendPolicies.SendChatMessagePolicy
-- Decompile time: 12.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local SendMessagePolicy = require(script.Parent.SendMessagePolicy)
local MessageModel = require(AppChat.Models.MessageModel)
local DateTime = require(Parent.Time).DateTime
local ReceivedChatResponse = require(AppChat.Conversations.Thunks.ReceivedChatResponse)
local SendingMessage = require(AppChat.Conversations.Actions.SendingMessage)
local SentMessage = require(AppChat.Conversations.Actions.SentMessage)
local StatusCodes = require(Parent.Http).StatusCodes
local MessageFailedToSend = require(AppChat.Conversations.Actions.MessageFailedToSend)
local MessageModerated = require(AppChat.Conversations.Actions.MessageModerated)
local ResponseStatus = require(Parent.AppChatNetworking).Constants.ResponseStatus
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local ReceivedChannelsMigrationConflict = require(AppChat.Conversations.Actions.ReceivedChannelsMigrationConflict)
local EnumScreens = require(AppChat.EnumScreens)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)

require(AppChat.Models.ConversationChannels)

local GetConversationMessageListStore = require(AppChat.Stores.GetConversationMessageListStore)
local FFlagAppChatCoalesceSendMessageWrites = require(AppChat.Flags.FFlagAppChatCoalesceSendMessageWrites)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local u97 = 0
local u105 = (require(AppChat.Logger)):new(script.Name)

local function getAscendingNumber() -- Line: 33; upvalues: u97 (ref)
    u97 = u97 + 1
    return u97
end

local v1 = setmetatable(
    {},
    SendMessagePolicy
)
v1.__index = v1

function v1.new(a1, a2, a3) -- Line: 41; upvalues: MessageModel (val)
    return (setmetatable(
        {
            messageSendingId = MessageModel.newSendingId(),
            conversationId = a2,
            replyingToMessage = a3,
        },
        a1
    ))
end

function v1.onBeforeSendingMessage(a1, a2)
    -- Line: 49
    -- upvalues: u105 (val), getDeepValue2 (val), MessageModel (val), Immutable (val), u97 (ref), DateTime (val)
    -- upvalues: SendingMessage (val)
    u105:trace("onBeforeSendingMessage conversationId: {} messageSendingId: {}, replyingToId: {}", a1.conversationId, a1.messageSendingId, if not a1.replyingToMessage then nil else a1.replyingToMessage.id)

    local v1 = getDeepValue2(a2:getState(), (("ChatAppReducer.Conversations.%*"):format(a1.conversationId)))
    local v2 = v1 and v1.moderationType
    local newSending = MessageModel.newSending
    local JoinDictionaries = Immutable.JoinDictionaries
    local v3 = {id = a1.messageSendingId}
    u97 = u97 + 1
    v3.order = u97
    v3.conversationId = a1.conversationId
    v3.repliesTo = a1.replyingToMessage
    v3.sent = DateTime.now()
    v3.moderationType = v2
    local v4 = newSending(JoinDictionaries(v3, a1:sendingMessagePayload()))
    a1.sendingMessageStableKey = v4.stableKey

    assert(v4, "Failed to create sending message placeholder")
    a2:dispatch((SendingMessage(a1.conversationId, v4)))
end

function v1.sendingMessagePayload(a1) -- Line: 76
    error("Override me")
end

function v1.onSuccess(a1, a2, a3)
    -- Line: 80
    -- upvalues: u105 (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
    -- upvalues: AppChatPerfTracker (val), FFlagAppChatCoalesceSendMessageWrites (val)
    -- upvalues: GetConversationMessageListStore (val), SentMessage (val), ReceivedChatResponse (val)
    u105:debug("Message sent successfully. conversationId: {} messageSendingId: {} replyingToId: {}", a1.conversationId, a1.messageSendingId, if not a1.replyingToMessage then nil else a1.replyingToMessage.id)

    if FFlagAppChatPerfTracking then
        if not FFlagAppChatMessageTTIMilestones then
            AppChatPerfTracker.start(
                AppChatPerfTracker.Events.MessageSendResponseToFinalRender,
                {conversationId = a1.conversationId}
            )
        else
            local v1 = {conversationId = a1.conversationId}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, v1)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived, v1)
        end
    end

    if FFlagAppChatCoalesceSendMessageWrites then
        (GetConversationMessageListStore(false)).batchMutations(function()
            -- Line: 112
            -- upvalues: a2 (val), SentMessage (upval), a1 (val), ReceivedChatResponse (upval), a3 (val)
            a2:dispatch((SentMessage(a1.conversationId, a1.messageSendingId)))
            a2:dispatch((ReceivedChatResponse(a1.conversationId, a3.responseBody, a1.sendingMessageStableKey)))
        end)
        return a3
    end

    a2:dispatch((SentMessage(a1.conversationId, a1.messageSendingId)))
    a2:dispatch((ReceivedChatResponse(a1.conversationId, a3.responseBody, a1.sendingMessageStableKey)))

    return a3
end

function v1.onFailure(a1, a2, a3)
    -- Line: 126
    -- upvalues: u105 (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
    -- upvalues: AppChatPerfTracker (val), StatusCodes (val), ReceivedChannelsMigrationConflict (val)
    -- upvalues: NavigateIntoChat (val), EnumScreens (val), MessageFailedToSend (val), ResponseStatus (val)
    -- upvalues: MessageModerated (val)
    local v1
    u105:error("Failed to send message. conversationId: {}, messageSendingId: {}, responseCode: {}", a1.conversationId, a1.messageSendingId, a3.responseCode)

    if FFlagAppChatPerfTracking then
        if not FFlagAppChatMessageTTIMilestones then
            AppChatPerfTracker.start(
                AppChatPerfTracker.Events.MessageSendResponseToFinalRender,
                {conversationId = a1.conversationId}
            )
        else
            v1 = {conversationId = a1.conversationId}
            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, v1)
            AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.PrimaryDataReady.Name, AppChatPerfTracker.Milestone.PrimaryDataReady.Subphase.ResponseReceived, v1)
        end
    end

    v1 = not a3

    if not v1 then
        if a3.responseCode ~= nil then
            v1 = true

            if a3.responseCode == StatusCodes.OK then
                if a3.StatusCode == nil then
                    v1 = not a3.responseBody
                        or not a3.responseBody.messages
                            or #a3.responseBody.messages == 0
                else
                    v1 = true

                    if a3.StatusCode == StatusCodes.OK then
                        v1 = not a3.responseBody
                            or not a3.responseBody.messages
                                or #a3.responseBody.messages == 0
                    end
                end
            end
        elseif a3.StatusCode == nil then
            v1 = not a3.responseBody
                or not a3.responseBody.messages or #a3.responseBody.messages == 0
        else
            v1 = true

            if a3.StatusCode == StatusCodes.OK then
                v1 = not a3.responseBody
                    or not a3.responseBody.messages or #a3.responseBody.messages == 0
            end
        end
    end

    if v1 then
        if a3.StatusCode ~= StatusCodes.CONFLICT then
            a2:dispatch((MessageFailedToSend(a1.conversationId, a1.messageSendingId)))
            u105:error("Message could not be sent, no response body or no messages in response body")

            return a3
        end

        u105:error("Message sent conflicting system (409). Reloading messages...")
        a2:dispatch((ReceivedChannelsMigrationConflict()))

        a2:dispatch(
            (NavigateIntoChat({
                screen = EnumScreens.ChatLanding,
                params = {key = tostring((os.clock()))},
            }))
        )

        return a3
    end

    if a3.responseBody.messages[1].status
        and a3.responseBody.messages[1].status == ResponseStatus.MODERATED then
        a2:dispatch((MessageModerated(a1.conversationId, a1.messageSendingId)))
        u105:error("Message was moderated.")

        return a3
    end

    a2:dispatch((MessageFailedToSend(a1.conversationId, a1.messageSendingId)))
    u105:error("Message could not be sent, no response body or no messages in response body")

    return a3
end

return v1