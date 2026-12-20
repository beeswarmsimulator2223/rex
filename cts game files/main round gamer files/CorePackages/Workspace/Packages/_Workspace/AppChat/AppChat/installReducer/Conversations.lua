-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.Conversations
-- Decompile time: 84.43 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Rodux = require(Parent.Rodux)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Conversations = require(AppChat.Conversations)
local ChangedParticipants = require(AppChat.Conversations.Actions.ChangedParticipants)
local MessageFailedToSend = Conversations.Actions.MessageFailedToSend
local MessageModerated = Conversations.Actions.MessageModerated
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local ReceivedMessages = Conversations.Actions.ReceivedMessages
local ReconciledPushHistory = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local ReceivedChannelsMigrationConflict = require(AppChat.Conversations.Actions.ReceivedChannelsMigrationConflict)
local RenamedGroupConversation = require(AppChat.Conversations.Actions.RenamedGroupConversation)
local SendingMessage = Conversations.Actions.SendingMessage
local SentMessage = Conversations.Actions.SentMessage
local SetUserTyping = require(AppChat.Conversations.Actions.SetUserTyping)
local FriendConversationCreated = require(AppChat.Conversations.Actions.FriendConversationCreated)
local FriendshipDestroyed = require(AppChat.Actions.FriendshipDestroyed)
local ReloadedMessagesForConversations = require(AppChat.Conversations.Actions.ReloadedMessagesForConversations)
local ConversationModerationTypeChanged = require(AppChat.Conversations.Actions.ConversationModerationTypeChanged)
local NetworkingChat = require(AppChat.Http.NetworkingChat)
local NetworkingBlocking = require(AppChat.Http.NetworkingBlocking)
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local Immutable = require(Parent.AppCommonLib).Immutable
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local MessageModel = require(AppChat.Models.MessageModel)
local Cryo = require(Parent.Cryo)
local addConversation = require(AppChat.Utils.addConversation)
local getFFlagAppChatPCMFixBlocking = require(Parent.SharedFlags).getFFlagAppChatPCMFixBlocking
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local updateConversationReducer = require(script.Parent.updateConversationReducer)
local getOneToOneConversationIdFromFriendId = require(AppChat.Utils.getOneToOneConversationIdFromFriendId)
local getFFlagAppChatEnableManualTranslation = require(AppChat.Flags.getFFlagAppChatEnableManualTranslation)
local FFlagAppChatEnableU13ChatOptIn = (require(Parent.SharedFlags)).FFlagAppChatEnableU13ChatOptIn
local Constants = require(AppChat.Constants)
local u150 = {}
u150[Constants.OptInVariant.OsaContextCard] = {
    field = "osaAcknowledgementStatus",
    value = ConversationChannels.OsaAcknowledgementStatus.Acknowledged,
}
local ChatOptInInfoCard = Constants.OptInVariant.ChatOptInInfoCard
u150[ChatOptInInfoCard] = if not FFlagAppChatEnableU13ChatOptIn then
    nil
else
    {
        field = "userOptedIntoChatMessages",
        value = ConversationChannels.UserOptedIntoChatMessagesStatus.OptedIn,
    }

local function markConversationAndMessagesAsRead(a1, a2)
    -- Line: 69
    -- upvalues: Immutable (val)
    -- types: a1: table, a2: string
    local v1 = a1[a2]

    if not v1 then
        warn("Conversation " .. a2 .. " not found when marking conversation as read")
        return a1
    end

    assert(v1, "FFlagLuauTinyControlFlowAnalysis")

    local v2 = v1.messages:Map(function(a1) -- Line: 78; upvalues: Immutable (upval)
        if a1.read then
            return a1
        end

        return Immutable.Set(a1, "read", true)
    end)
    local v3 = Immutable.Set(v1, "messages", v2)
    v3 = Immutable.Set(v3, "hasUnreadMessages", false)

    return (Immutable.Set(a1, v3.id, v3))
end

local function addMessagesToConversation(a1, a2, a3)
    -- Line: 94
    -- upvalues: Immutable (val), OrderedMap (val)
    -- types: a1: table, a2: string, a3: table
    local read, v1, v2, v3, v4
    local v5 = a1[a2]

    if not v5 then
        return a1
    end

    local v6 = nil
    local previewMessageId = v5.previewMessageId
    local v7 = 0

    if previewMessageId and v5.messages then
        v3 = v5.messages:Get(previewMessageId)

        if v3 then
            v7 = v3.sent:GetUnixTimestamp()
        end
    end

    v3 = #a3.messages
    local v8, v9 = a3, a1

    for i = 1, v3 do
        v1 = v8.messages[i]
        v2 = v5.messages:Get(v1.id)

        if v2 then
            if v6 then
                v6.previousMessageId = v2.id
            end

            if v1.previousMessageId == nil and v2.previousMessageId ~= nil then
                v1.previousMessageId = v2.previousMessageId
            end

            read = v1.read or v2.read
            v1.read = read
        elseif v1.isPreviewable and v7 < v1.sent:GetUnixTimestamp() then
            previewMessageId = v1.id
            v7 = v1.sent:GetUnixTimestamp()
        end

        v6 = v1
    end

    v5 = Immutable.JoinDictionaries(
        v5,
        {previewMessageId = previewMessageId}
    )
    local Insert = OrderedMap.Insert
    local messages_2 = v5.messages
    local messages_3 = v8.messages
    v3 = Insert(messages_2, unpack(messages_3))

    if v8.exclusiveStartMessageId then
        v4 = #v8.messages

        if v4 > 0 and v3:Get(v8.exclusiveStartMessageId) then
            v4 = v8.messages[1]
            v3 = v3:Insert((Immutable.Set(v3:Get(v8.exclusiveStartMessageId), "previousMessageId", v4.id)))
        end
    end

    v4 = previewMessageId and v3 and v3:Get(previewMessageId)
    local lastUpdated = v5.lastUpdated

    if v4 then
        lastUpdated = (lastUpdated and lastUpdated:GetUnixTimestamp() or 0)
            < v4.sent:GetUnixTimestamp()
            and v4.sent
            or v5.lastUpdated
    end

    v2 = Immutable.Set(
        Immutable.JoinDictionaries(
            v5,
            {
                messages = v3,
                lastUpdated = lastUpdated,
                hasUnreadMessages = v8.shouldMarkConversationUnread or v5.hasUnreadMessages,
                nextCursor = v8.nextCursor,
                previousCursor = v8.previousCursor,
            }
        ),
        "usersTyping",
        {}
    )

    return Immutable.Set(v9, v2.id, v2)
end

local function updateMessageContentToDisplay(a1, a2, a3, a4)
    -- Line: 179
    -- upvalues: Immutable (val)
    -- types: a1: table, a2: string, a3: string, a4: string
    local v1 = a1[a2]

    if v1 then
        local v2 = v1.messages:Get(a3)

        if v2 then
            local v3 = Immutable.Set(v1, "messages", (v1.messages:Insert((Immutable.Set(v2, "contentToDisplay", a4)))))
            return Immutable.Set(a1, v3.id, v3)
        end
    end

    return a1
end

local function messagesFromResponseOfChannelsApi(a1, a2)
    -- Line: 198
    -- upvalues: MessageModel (val)
    -- types: a1: string
    local v1

    if not a2 then
        return {}
    end

    local id = nil
    local v2 = {}
    local v3, v4 = a2, a1

    for i = #a2, 1, -1 do
        v1 = MessageModel.fromChannelsApi(v3[i], v4, id)

        if v1 then
            table.insert(v2, v1)

            id = v1.id
        end
    end

    return v2
end

local function getMessagesFromConversationResponse(a1) -- Line: 220
    return a1.messages or {}
end

local function getShouldMarkConversationUnread(a1, a2) -- Line: 226; upvalues: Players (val)
    if a1 and a1.messages and a2 then
        local v1
        local v2 = a1.messages.values[a1.messages.keys[#a1.messages.keys]]
        local UnixTimestamp = v2 and v2.sent and v2.sent:GetUnixTimestamp() or 0

        for i = #a2, 1, -1 do
            v1 = a2[i]

            if v1 then
                if v1.sent:GetUnixTimestamp() <= UnixTimestamp then
                    return false
                end

                if v1.senderTargetId ~= tostring(Players.LocalPlayer.UserId)
                    and v1.isBadgeable then
                    return true
                end
            end
        end

        return false
    end

    return false
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[ReceivedConversation.name] = function(a1, a2) -- Line: 299; upvalues: updateConversationReducer (val)
    return updateConversationReducer(a1, a2.conversation)
end

v1[AppChatNetworking.rodux.CreateConversation.Succeeded.name] = function(a1, a2)
    -- Line: 302
    -- upvalues: ConversationChannels (val), updateConversationReducer (val)
    local responseBody = a2.responseBody

    if responseBody
        and responseBody.conversations
        and responseBody.conversations[1]
        and responseBody.conversations[1].status == "success" then
        a1 = updateConversationReducer(a1, (ConversationChannels.fromChannelsApi(responseBody.conversations[1])))
    end

    return a1
end

v1[AppChatNetworking.rodux.DuplicateConversation.Succeeded.name] = function(a1, a2)
    -- Line: 316
    -- upvalues: ConversationChannels (val), addConversation (val)
    local responseBody = a2.responseBody

    if responseBody and responseBody.conversations and responseBody.conversations[1] then
        a1 = addConversation(a1, (ConversationChannels.fromChannelsApi(responseBody.conversations[1])))
    end

    return a1
end

v1[ReceivedMessages.name] = function(a1, a2) -- Line: 325; upvalues: addMessagesToConversation (val)
    return addMessagesToConversation(a1, a2.conversationId, a2)
end

local name_5 = ReconciledPushHistory.name
v1[name_5] = if not FFlagAppChatRefreshHistoryOnPush then
    nil
else
    function(a1, a2)
        -- Line: 260
        -- upvalues: messagesFromResponseOfChannelsApi (val), AppChat (val), Immutable (val)
        -- types: a1: table
        local previousMessageId, stableKey, v1
        local v2 = a1[a2.conversationId]

        if not v2 then
            return a1
        end

        local v3 = messagesFromResponseOfChannelsApi(a2.conversationId, a2.messages)

        if #v3 == 0 then
            return a1
        end

        local getPushHistoryPreviewUpdate = require(AppChat.Utils.getPushHistoryPreviewUpdate)
        local previewMessageId = v2.previewMessageId and v2.messages:Get(v2.previewMessageId)
        local v4 = getPushHistoryPreviewUpdate(a2.messages, if not previewMessageId then nil else previewMessageId.sent, v2.lastUpdated)
        local v5 = if not a2.newerBoundaryId then nil else v2.messages:Get(a2.newerBoundaryId)
        local v6 = nil
        local v7 = nil
        local v8, v9 = a1, a2

        for i, j in v3, v6, v7 do
            v1 = v2.messages:Get(j.id)

            if v1 then
                j.read = v1.read
                stableKey = v1.stableKey or j.stableKey
                j.stableKey = stableKey
                previousMessageId = j.previousMessageId or v1.previousMessageId
                j.previousMessageId = previousMessageId
            end

            if j.id == v9.newerBoundaryId then
                v5 = nil
            end
        end

        if v5 then
            table.insert(v3, (Immutable.Set(v5, "previousMessageId", v3[#v3].id)))
        end

        local v10 = Immutable.Set(v2, "messages", v2.messages:Insert((unpack(v3))))

        if v4 then
            v10 = Immutable.JoinDictionaries(v10, v4)
        end

        return Immutable.Set(v8, v9.conversationId, v10)
    end

v1[SendingMessage.name] = function(a1, a2) -- Line: 329; upvalues: OrderedMap (val), Immutable (val)
    local v1 = a1[a2.conversationId]

    if v1 then
        local v2 = Immutable.Set(v1, "sendingMessages", (OrderedMap.Insert(v1.sendingMessages, a2.message)))
        a1 = Immutable.Set(a1, v2.id, v2)
    end

    return a1
end

v1[SentMessage.name] = function(a1, a2) -- Line: 340; upvalues: OrderedMap (val), Immutable (val)
    local v1 = a1[a2.conversationId]

    if v1 then
        local v2 = Immutable.Set(v1, "sendingMessages", (OrderedMap.Delete(v1.sendingMessages, a2.messageId)))
        a1 = Immutable.Set(a1, v2.id, v2)
    end

    return a1
end

v1[RenamedGroupConversation.name] = function(a1, a2) -- Line: 351; upvalues: Immutable (val)
    local conversationId = a2.conversationId
    local v1 = a1[conversationId]

    if v1 then
        a1 = Immutable.Set(
            a1,
            conversationId,
            (Immutable.JoinDictionaries(
                v1,
                {
                    lastUpdated = a2.lastUpdated,
                    title = a2.title,
                    isDefaultTitle = a2.isDefaultTitle,
                }
            ))
        )
    end

    return a1
end

v1[ChangedParticipants.name] = function(a1, a2) -- Line: 366; upvalues: Immutable (val)
    local conversationId = a2.conversationId
    local participants = a2.participants
    local v1 = a1[conversationId]

    if v1 then
        a1 = Immutable.Set(
            a1,
            conversationId,
            (Immutable.JoinDictionaries(
                v1,
                {
                    participants = participants,
                    lastUpdated = a2.lastUpdated,
                    title = a2.title,
                }
            ))
        )
    end

    return a1
end

v1[RemovedConversation.name] = function(a1, a2) -- Line: 382; upvalues: Immutable (val)
    return Immutable.Set(a1, a2.conversationId, nil)
end

v1[SetUserTyping.name] = function(a1, a2) -- Line: 386; upvalues: Immutable (val)
    local v1 = a1[a2.conversationId]

    if v1 then
        local v2 = Immutable.Set(v1, "usersTyping", (Immutable.Set(v1.usersTyping, a2.userId, a2.value)))
        a1 = Immutable.Set(a1, v2.id, v2)
    end

    return a1
end

v1[MessageModerated.name] = function(a1, a2) -- Line: 397; upvalues: Immutable (val)
    local v1 = a1[a2.conversationId]

    if v1 then
        local v2 = v1.sendingMessages:Get(a2.messageId)

        if v2 then
            local v3 = Immutable.Set(v1, "sendingMessages", (v1.sendingMessages:Insert((Immutable.Set(v2, "moderated", true)))))
            a1 = Immutable.Set(a1, v3.id, v3)
        end
    end

    return a1
end

v1[MessageFailedToSend.name] = function(a1, a2) -- Line: 411; upvalues: Immutable (val)
    local v1 = a1[a2.conversationId]

    if v1 then
        local v2 = v1.sendingMessages:Get(a2.messageId)

        if v2 then
            local v3 = Immutable.Set(v1, "sendingMessages", (v1.sendingMessages:Insert((Immutable.Set(v2, "failed", true)))))
            a1 = Immutable.Set(a1, v3.id, v3)
        end
    end

    return a1
end

v1[NetworkingChat.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 425
    -- upvalues: Conversation (val), updateConversationReducer (val)
    local v1 = a1

    for i, v in ipairs(a2.responseBody) do
        v1 = updateConversationReducer(v1, (Conversation.fromWeb(v)))
    end

    return v1
end

v1[AppChatNetworking.rodux.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 434
    -- upvalues: ConversationChannels (val), updateConversationReducer (val), LuauPolyfill (val), MessageModel (val)
    -- upvalues: addMessagesToConversation (val)
    local responseBody = a2.responseBody

    if responseBody and responseBody.conversations then
        local messages
        local v1 = nil
        local v2 = nil

        for i, j in responseBody.conversations, v1, v2 do
            local u17 = ConversationChannels.fromChannelsApi(j)
            a1 = updateConversationReducer(a1, u17)
            messages = j.messages or {}

            if messages and #messages > 0 then
                a1 = addMessagesToConversation(
                    a1,
                    u17.id,
                    {
                        messages = LuauPolyfill.Array.map(
                            messages,
                            function(a1) -- Line: 444; upvalues: MessageModel (upval), u17 (val)
                                return MessageModel.fromChannelsApi(a1, u17.id)
                            end
                        ),
                    }
                )
            end
        end
    end

    return a1
end

v1[AppChatNetworking.rodux.GetOlderMessages.Succeeded.name] = function(a1, a2)
    -- Line: 459
    -- upvalues: messagesFromResponseOfChannelsApi (val), addMessagesToConversation (val), Immutable (val)
    local conversation_id = a2.queryArgs.conversation_id
    local responseBody = a2.responseBody
    local v1 = a1[conversation_id]

    if not v1 then
        return a1
    end

    assert(v1, "FFlagLuauTinyControlFlowAnalysis")

    local previous_cursor = v1.previousCursor or nil
    local v2 = v1.nextCursor or nil

    if not responseBody then
        return a1
    end

    local v3 = messagesFromResponseOfChannelsApi(conversation_id, responseBody.messages)
    local next_cursor = if responseBody.next_cursor ~= "" then responseBody.next_cursor else nil

    if next_cursor then
        v2 = next_cursor
    end

    if previous_cursor == nil then
        previous_cursor = if responseBody.previous_cursor ~= "" then
            responseBody.previous_cursor
        else
            nil
    end

    local v4 = addMessagesToConversation(
        a1,
        conversation_id,
        {messages = v3, nextCursor = v2, previousCursor = previous_cursor}
    )

    if not next_cursor then
        local v5 = v4[conversation_id]

        if v5 then
            local v6 = Immutable.Set(v5, "fetchedOldestMessage", true)
            v4 = Immutable.Set(v4, v6.id, v6)
        end
    end

    return v4
end

v1[AppChatNetworking.rodux.GetNewerMessages.Succeeded.name] = function(a1, a2)
    -- Line: 512
    -- upvalues: messagesFromResponseOfChannelsApi (val), getShouldMarkConversationUnread (val)
    -- upvalues: addMessagesToConversation (val)
    local conversation_id = a2.queryArgs.conversation_id
    local responseBody = a2.responseBody
    local v1 = a1[conversation_id]

    if not v1 then
        return a1
    end

    assert(v1, "FFlagLuauTinyControlFlowAnalysis")

    local v2 = v1.previousCursor or nil
    local next_cursor = v1.nextCursor or nil

    if not responseBody then
        return a1
    end

    local v3 = messagesFromResponseOfChannelsApi(conversation_id, responseBody.messages)

    if next_cursor == nil then
        next_cursor = if responseBody.next_cursor ~= "" then responseBody.next_cursor else nil
    end

    local previous_cursor = if responseBody.previous_cursor ~= "" then
        responseBody.previous_cursor
    else
        nil

    if previous_cursor then
        v2 = previous_cursor
    end

    return (addMessagesToConversation(
        a1,
        conversation_id,
        {
            messages = v3,
            nextCursor = next_cursor,
            previousCursor = v2,
            shouldMarkConversationUnread = getShouldMarkConversationUnread(v1, v3),
        }
    ))
end

v1[AppChatNetworking.rodux.GetConversationDetails.Succeeded.name] = function(a1, a2)
    -- Line: 554
    -- upvalues: ConversationChannels (val), updateConversationReducer (val), LuauPolyfill (val), MessageModel (val)
    -- upvalues: addMessagesToConversation (val)
    local v1 = a2.responseBody.conversations[1]

    if not v1 then
        return a1
    end

    local u8 = ConversationChannels.fromChannelsApi(v1)
    local v2 = updateConversationReducer(a1, u8)
    local messages = v1.messages or {}

    if messages and #messages > 0 then
        v2 = addMessagesToConversation(
            v2,
            u8.id,
            {
                messages = LuauPolyfill.Array.map(
                    messages,
                    function(a1) -- Line: 568; upvalues: MessageModel (upval), u8 (val)
                        return MessageModel.fromChannelsApi(a1, u8.id)
                    end
                ),
            }
        )
    end

    return v2
end

v1[AppChatNetworking.rodux.MultiGetConversationDetails.Succeeded.name] = function(a1, a2)
    -- Line: 581
    -- upvalues: ConversationChannels (val), updateConversationReducer (val), LuauPolyfill (val), MessageModel (val)
    -- upvalues: addMessagesToConversation (val)
    local responseBody = a2.responseBody

    if responseBody and responseBody.conversations then
        local messages
        local v1 = nil
        local v2 = nil
        local v3 = a1

        for i, j in responseBody.conversations, v1, v2 do
            local u18 = ConversationChannels.fromChannelsApi(j)
            v3 = updateConversationReducer(v3, u18)
            messages = j.messages or {}

            if messages and #messages > 0 then
                v3 = addMessagesToConversation(
                    v3,
                    u18.id,
                    {
                        messages = LuauPolyfill.Array.map(
                            messages,
                            function(a1) -- Line: 593; upvalues: MessageModel (upval), u18 (val)
                                return MessageModel.fromChannelsApi(a1, u18.id)
                            end
                        ),
                    }
                )
            end
        end

        return v3
    end

    return a1
end

v1[AppChatNetworking.rodux.MarkConversation.Succeeded.name] = function(a1, a2)
    -- Line: 606
    -- upvalues: markConversationAndMessagesAsRead (val)
    return (markConversationAndMessagesAsRead(a1, a2.postBody.conversation_ids[1]))
end

local name_21 = AppChatNetworking.rodux.TranslateUserMessage.Succeeded.name
v1[name_21] = if not getFFlagAppChatEnableManualTranslation() then
    nil
else
    function(a1, a2) -- Line: 611; upvalues: updateMessageContentToDisplay (val)
        local content_to_display = a2.responseBody.content_to_display

        if a2.postBody.conversation_id and a2.postBody.message_id then
            return updateMessageContentToDisplay(a1, a2.postBody.conversation_id, a2.postBody.message_id, content_to_display)
        end

        return a1
    end

v1[ReceivedChannelsMigrationConflict.name] = function(a1, a2) -- Line: 627
    return {}
end

v1[FriendConversationCreated.name] = function(a1, a2) -- Line: 630; upvalues: Immutable (val)
    if a1[a2.oldFriendConversationId] then
        return Immutable.Set(a1, a2.oldFriendConversationId, nil)
    end

    return a1
end

v1[FriendshipDestroyed.name] = function(a1, a2) -- Line: 637; upvalues: ConversationChannels (val), Immutable (val)
    local userId1

    if not (if a2.userId1 == "localUserId" then
        if a2.userId2 == "localUserId" then nil else a2.userId2
    else
        a2.userId1) then
        return a1
    end

    assert(userId1, "FFlagLuauTinyControlFlowAnalysis")

    local v1 = ConversationChannels.getFriendConversationId({userId1})

    if a1[v1] then
        return Immutable.Set(a1, v1, nil)
    end

    return a1
end

local name_24 = NetworkingBlocking.BlockUserById.Succeeded.name
v1[name_24] = if not getFFlagAppChatPCMFixBlocking() then
    nil
else
    function(a1, a2)
        -- Line: 655
        -- upvalues: getOneToOneConversationIdFromFriendId (val), Immutable (val), ConversationChannels (val)
        local v1 = tostring(a2.namedIds.users)

        if not v1 then
            return a1
        end

        local v2 = getOneToOneConversationIdFromFriendId(a1, v1)
        local v3 = a1

        if v2 and a1[v2] then
            v3 = Immutable.Set(v3, v2, nil)
        end

        local v4 = ConversationChannels.getFriendConversationId({v1})

        if v4 and a1[v4] then
            v3 = Immutable.Set(a1, v4, nil)
        end

        return v3
    end

v1[ReloadedMessagesForConversations.name] = function(a1, a2)
    -- Line: 678
    -- upvalues: Cryo (val), ConversationChannels (val)
    -- types: a1: table
    local join, join_2, v1, v2, v3
    local v4 = a1

    for i, j in a2.conversationIds do
        v3 = v4[j]
        join = Cryo.Dictionary.join
        v1 = {}
        join_2 = Cryo.Dictionary.join
        v2 = {
            fetchedOldestMessage = false,
            messages = ConversationChannels.getEmptyMessages(),
            sendingMessages = ConversationChannels.getEmptySendingMessages(),
            previousCursor = Cryo.None,
            nextCursor = Cryo.None,
        }
        v1[j] = (join_2(v3, v2))
        v4 = join(v4, v1)
    end

    return v4
end

v1[ConversationModerationTypeChanged.name] = function(a1, a2) -- Line: 697; upvalues: Immutable (val)
    local conversationId = a2.conversationId
    local moderationType = a2.moderationType
    local v1 = a1[conversationId]

    if v1 then
        return Immutable.Set(a1, conversationId, (Immutable.Set(v1, "moderationType", moderationType)))
    end

    return a1
end

v1[AppChatNetworking.rodux.RecordModalSequenceResponse.Succeeded.name] = function(a1, a2)
    -- Line: 707
    -- upvalues: Constants (val), u150 (val), ConversationChannels (val), Immutable (val)
    local postBody = a2.postBody

    if postBody.action_type ~= Constants.ModalAction.Accept then
        return a1
    end

    local v1 = u150[postBody.modal_variant]

    if not v1 then
        return a1
    end

    local conversation_id = postBody.conversation_id
        or ConversationChannels.getFriendConversationId({postBody.friend_id})
    local v2 = conversation_id and a1[conversation_id]

    if not v2 then
        return a1
    end

    return Immutable.Set(a1, conversation_id, Immutable.Set(v2, v1.field, v1.value))
end

return createReducer(
    {},
    v1
)