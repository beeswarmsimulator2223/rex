-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.sendFriendsChatMessage
-- Decompile time: 28.07 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local SignalsExperimental = require(Parent.SignalsExperimental)
local ExpChatShared = require(Parent.ExpChatShared)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local AppChatNetworking = require(Parent.AppChatNetworking)
local createConversationFromFriendPlaceholder = require(Parent.AppChat.createConversationFromFriendPlaceholder)
local GetConversationMessageStore = require(Parent.AppChat.GetConversationMessageStore)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local ingestNewerMessages = require(Parent.AppChat.ingestNewerMessages)
local ChatConversationTelemetryEvents = require(Parent.AppChat.ChatConversationTelemetryEvents)
local SendMessageError = require(Parent.AppChat.SendMessageError)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)
local getConversationMessageSentInfo = require(script.Parent.Parent.Telemetry.ChatConversation.getConversationMessageSentInfo)
local FFlagFriendsChatMessageSendPerfTracking = require(FriendsChat.Flags.FFlagFriendsChatMessageSendPerfTracking)
local FriendsChatTabName = require(FriendsChat.FriendsChatTabName)
local serializeParticipantIdsForTelemetry = require(script.Parent.Parent.Telemetry.App.serializeParticipantIdsForTelemetry)
local u89 = ExpChatShared.Logger:new(script.Name)

local function isSendResponseAccepted(a1) -- Line: 55
    if a1 ~= nil and a1.responseBody ~= nil then
        if a1.responseCode ~= nil and a1.responseCode ~= 200 then
            return false
        end

        if a1.StatusCode ~= nil and a1.StatusCode ~= 200 then
            return false
        end

        local messages = a1.responseBody.messages

        if messages ~= nil and #messages ~= 0 then
            local status = messages[1].status
            local v1 = true

            if status ~= nil then
                v1 = true

                if status ~= "" then
                    v1 = status == "success"
                end
            end

            return v1
        end

        return false
    end

    return false
end

return function(a1)
    -- Line: 75
    -- upvalues: HttpService (val), FFlagFriendsChatMessageSendPerfTracking (val), ExpChatPerfTracker (val)
    -- upvalues: FriendsChatTabName (val), Players (val), ExpChatConversationListAdapter (val), u89 (val)
    -- upvalues: createConversationFromFriendPlaceholder (val), GetConversationMessageStore (val)
    -- upvalues: GetConversationMessageListStore (val), serializeParticipantIdsForTelemetry (val)
    -- upvalues: AppChatNetworking (val), ChatConversationTelemetryEvents (val), getConversationMessageSentInfo (val)
    -- upvalues: isSendResponseAccepted (val), SignalsExperimental (val), ingestNewerMessages (val)
    -- upvalues: SendMessageError (val)
    -- types: a1: table
    local text = a1.text
    local conversationId = a1.conversationId
    local isFriendPlaceholder = a1.isFriendPlaceholder
    local hasRealConversation = a1.hasRealConversation
    local emit = a1.emit
    local u12 = "sending-friends-message-" .. HttpService:GenerateGUID(false)
    local u24 = false

    if FFlagFriendsChatMessageSendPerfTracking then
        u24 = ExpChatPerfTracker.start(
            ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
            {messageId = u12},
            {tabName = FriendsChatTabName}
        )
    end

    task.spawn(function()
        -- Line: 102
        -- upvalues: conversationId (val), Players (upval), isFriendPlaceholder (val), u24 (ref)
        -- upvalues: ExpChatPerfTracker (upval), u12 (val), ExpChatConversationListAdapter (upval), u89 (upval)
        -- upvalues: createConversationFromFriendPlaceholder (upval), a1 (val), hasRealConversation (val)
        -- upvalues: GetConversationMessageStore (upval), GetConversationMessageListStore (upval), text (val)
        -- upvalues: serializeParticipantIdsForTelemetry (upval), AppChatNetworking (upval), emit (val)
        -- upvalues: ChatConversationTelemetryEvents (upval), getConversationMessageSentInfo (upval)
        -- upvalues: isSendResponseAccepted (upval), SignalsExperimental (upval), ingestNewerMessages (upval)
        -- upvalues: SendMessageError (upval)
        local u123, u145, u81, u84, v1, v2
        local id = conversationId or ""
        local LocalPlayer = Players.LocalPlayer

        if isFriendPlaceholder and conversationId ~= nil then
            local v3

            if u24 then
                ExpChatPerfTracker.cancel(
                    ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                    {messageId = u12}
                )
            end

            local v4 = ExpChatConversationListAdapter.getConversationStore().getConversation(conversationId, false)

            if v4 == nil then
                u89:warning((("Unable to find friend placeholder %*"):format(conversationId)))
                return
            end

            v1 = createConversationFromFriendPlaceholder(v4, if not LocalPlayer then 0 else LocalPlayer.UserId)

            if v1 == nil then
                u89:warning((("Unable to create conversation for friend placeholder %*"):format(conversationId)))
                return
            end

            v3, v2 = v1:await()

            if v3 and v2 ~= nil then
                id = v2.id

                if a1.onFriendPlaceholderConversationCreated ~= nil then
                    a1.onFriendPlaceholderConversationCreated(id)
                end

                u81 = GetConversationMessageStore(false)
                u84 = GetConversationMessageListStore(false)
                v1 = {
                    type = "user",
                    status = "Pending",
                    id = u12,
                    content = text,
                    created_at = tostring((os.time())),
                    sender_user_id = if not LocalPlayer then nil else LocalPlayer.UserId,
                    conversationId = id,
                }

                u81.upsertMessages({[u12] = v1})

                u84.prependMessages(
                    id,
                    {u12}
                )

                u123 = string.rep("#", utf8.len(text) or #text)
                v2 = ExpChatConversationListAdapter.getConversationStore().getConversation(id, false)
                u145 = serializeParticipantIdsForTelemetry(if not v2 then nil else v2.participants, if not LocalPlayer then 0 else LocalPlayer.UserId)

                ;((AppChatNetworking.http.SendChatTextMessage(nil, id, text)):andThen(function(a1)
                    -- Line: 183
                    -- upvalues: emit (upval), ChatConversationTelemetryEvents (upval)
                    -- upvalues: getConversationMessageSentInfo (upval), u145 (val), isSendResponseAccepted (upval)
                    -- upvalues: u81 (val), u12 (upval), u123 (val), SignalsExperimental (upval)
                    -- upvalues: ingestNewerMessages (upval), id (ref), ExpChatConversationListAdapter (upval)
                    -- upvalues: LocalPlayer (val), u84 (val)
                    emit(ChatConversationTelemetryEvents.ConversationMessageSent, getConversationMessageSentInfo(a1, u145))

                    if not isSendResponseAccepted(a1) then
                        u81.updateMessage(
                            u12,
                            {status = "Failed", content = u123}
                        )
                        return
                    end

                    local messages = a1.responseBody.messages

                    if not messages then
                        messages = {}
                    end

                    SignalsExperimental.batch(function()
                        -- Line: 200
                        -- upvalues: ingestNewerMessages (upval), id (upval), messages (val), u81 (upval), u12 (upval)
                        -- upvalues: u123 (upval), ExpChatConversationListAdapter (upval), LocalPlayer (upval)
                        -- upvalues: u84 (upval)
                        if #ingestNewerMessages(id, messages) == 0 then
                            u81.updateMessage(
                                u12,
                                {status = "Failed", content = u123}
                            )
                            return
                        end

                        local updateConversationPreviewFromMessages = ExpChatConversationListAdapter.updateConversationPreviewFromMessages
                        local v1 = {
                            hasUnreadMessages = false,
                            localUserId = if not LocalPlayer then 0 else LocalPlayer.UserId,
                        }

                        updateConversationPreviewFromMessages(id, messages, v1)
                        u84.removeMessage(id, u12)
                        u81.removeMessage(u12)
                    end)
                end)):catch(function(a1)
                    -- Line: 225
                    -- upvalues: u89 (upval), id (ref), emit (upval), ChatConversationTelemetryEvents (upval)
                    -- upvalues: SendMessageError (upval), u145 (val), u81 (val), u12 (upval), u123 (val)
                    u89:warning((("Failed to send message to %*: %*"):format(id, (tostring(a1)))))

                    emit(
                        ChatConversationTelemetryEvents.ConversationMessageSent,
                        {
                            messageSentResult = SendMessageError.OtherFailure,
                            recipientIds = u145,
                        }
                    )

                    u81.updateMessage(
                        u12,
                        {status = "Failed", content = u123}
                    )
                end)

                return
            end

            u89:warning((("Failed to create conversation for friend placeholder %*"):format(conversationId)))

            return
        end

        if not hasRealConversation then
            if u24 then
                ExpChatPerfTracker.cancel(
                    ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                    {messageId = u12}
                )
            end

            return
        end

        u81 = GetConversationMessageStore(false)
        u84 = GetConversationMessageListStore(false)
        v1 = {
            type = "user",
            status = "Pending",
            id = u12,
            content = text,
            created_at = tostring((os.time())),
            sender_user_id = if not LocalPlayer then nil else LocalPlayer.UserId,
            conversationId = id,
        }

        u81.upsertMessages({[u12] = v1})

        u84.prependMessages(
            id,
            {u12}
        )

        u123 = string.rep("#", utf8.len(text) or #text)
        v2 = ExpChatConversationListAdapter.getConversationStore().getConversation(id, false)
        u145 = serializeParticipantIdsForTelemetry(if not v2 then nil else v2.participants, if not LocalPlayer then 0 else LocalPlayer.UserId)

        ;((AppChatNetworking.http.SendChatTextMessage(nil, id, text)):andThen(function(a1)
            -- Line: 183
            -- upvalues: emit (upval), ChatConversationTelemetryEvents (upval), getConversationMessageSentInfo (upval)
            -- upvalues: u145 (val), isSendResponseAccepted (upval), u81 (val), u12 (upval), u123 (val)
            -- upvalues: SignalsExperimental (upval), ingestNewerMessages (upval), id (ref)
            -- upvalues: ExpChatConversationListAdapter (upval), LocalPlayer (val), u84 (val)
            emit(ChatConversationTelemetryEvents.ConversationMessageSent, getConversationMessageSentInfo(a1, u145))

            if not isSendResponseAccepted(a1) then
                u81.updateMessage(
                    u12,
                    {status = "Failed", content = u123}
                )
                return
            end

            local messages = a1.responseBody.messages

            if not messages then
                messages = {}
            end

            SignalsExperimental.batch(function()
                -- Line: 200
                -- upvalues: ingestNewerMessages (upval), id (upval), messages (val), u81 (upval), u12 (upval)
                -- upvalues: u123 (upval), ExpChatConversationListAdapter (upval), LocalPlayer (upval), u84 (upval)
                if #ingestNewerMessages(id, messages) == 0 then
                    u81.updateMessage(
                        u12,
                        {status = "Failed", content = u123}
                    )
                    return
                end

                local updateConversationPreviewFromMessages = ExpChatConversationListAdapter.updateConversationPreviewFromMessages
                local v1 = {
                    hasUnreadMessages = false,
                    localUserId = if not LocalPlayer then 0 else LocalPlayer.UserId,
                }

                updateConversationPreviewFromMessages(id, messages, v1)
                u84.removeMessage(id, u12)
                u81.removeMessage(u12)
            end)
        end)):catch(function(a1)
            -- Line: 225
            -- upvalues: u89 (upval), id (ref), emit (upval), ChatConversationTelemetryEvents (upval)
            -- upvalues: SendMessageError (upval), u145 (val), u81 (val), u12 (upval), u123 (val)
            u89:warning((("Failed to send message to %*: %*"):format(id, (tostring(a1)))))

            emit(
                ChatConversationTelemetryEvents.ConversationMessageSent,
                {messageSentResult = SendMessageError.OtherFailure, recipientIds = u145}
            )

            u81.updateMessage(
                u12,
                {status = "Failed", content = u123}
            )
        end)
    end)
end