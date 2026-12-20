-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Middleware.SignalsMessageIngestionMiddleware
-- Decompile time: 27.37 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local AppChatNetworking = require(Parent.AppChatNetworking)
local SharedFlags = require(Parent.SharedFlags)
local buildConversationMessageFromApi = require(AppChat.Stores.Ingestion.buildConversationMessageFromApi)
local ingestBatch = require(AppChat.Stores.Ingestion.ingestBatch)
local IngestOperation = require(AppChat.Stores.Ingestion.IngestOperation)
local Conversations = require(AppChat.Conversations)
local ReceivedMessages = Conversations.Actions.ReceivedMessages
local ReconciledPushHistory = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local SendingMessage = Conversations.Actions.SendingMessage
local SentMessage = Conversations.Actions.SentMessage
local MessageModerated = Conversations.Actions.MessageModerated
local MessageFailedToSend = Conversations.Actions.MessageFailedToSend
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local ReloadedMessagesForConversations = require(AppChat.Conversations.Actions.ReloadedMessagesForConversations)

require(AppChat.MessageData.Types)

local Enums = require(AppChat.MessageData.Enums)
local MessageStatus = Enums.MessageStatus
local MessageType = Enums.MessageType
local MessageVisibility = Enums.MessageVisibility
local GetFFlagEnableSocialCards = SharedFlags.GetFFlagEnableSocialCards
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local parseIsoDateUnixMillis = require(AppChat.Utils.parseIsoDateUnixMillis)
local FFlagAppChatIncrementalPaginationProjection = require(AppChat.Flags.FFlagAppChatIncrementalPaginationProjection)
local FFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions
local FFlagAppChatRefreshHistoryOnPush = SharedFlags.FFlagAppChatRefreshHistoryOnPush

local function determineStatus(a1, a2, a3, a4)
    -- Line: 68
    -- upvalues: MessageStatus (val), MessageVisibility (val)
    -- types: a1: boolean?, a2: boolean?, a3: boolean?, a4: string?
    if a1 then
        return MessageStatus.Pending
    end

    if a2 then
        return MessageStatus.Failed
    end

    if a3 then
        return MessageStatus.Moderated
    end

    if a4 == MessageVisibility.Hidden then
        return MessageStatus.Hidden
    end

    return MessageStatus.Default
end

local function extractLegacyTimestamp(a1) -- Line: 87
    if a1 ~= nil and typeof(a1) == "table" then
        if a1.ToIsoDate then
            return a1:ToIsoDate()
        end

        local UnixTimestamp = nil

        if a1.GetUnixTimestamp then
            UnixTimestamp = a1:GetUnixTimestamp()
        elseif a1.UnixTimestamp then
            UnixTimestamp = a1.UnixTimestamp
        end

        if UnixTimestamp and UnixTimestamp > 0 then
            local success, err = pcall(DateTime.fromUnixTimestamp, UnixTimestamp)

            if success and err then
                return err:ToIsoDate()
            end
        end

        return nil
    end

    return nil
end

local function buildFromLegacy(a1, a2)
    -- Line: 111
    -- upvalues: extractLegacyTimestamp (val), MessageType (val), GetFFlagEnableSocialCards (val), MessageStatus (val)
    -- upvalues: MessageVisibility (val)
    -- types: a2: string
    local v1
    local v2 = nil

    if a1.repliesTo and a1.repliesTo.id then
        v1 = {
            id = a1.repliesTo.id,
            content = a1.repliesTo.content,
            sender_user_id = if not a1.repliesTo.senderTargetId then
                nil
            else
                tonumber(a1.repliesTo.senderTargetId),
            created_at = extractLegacyTimestamp(a1.repliesTo.sent),
        }
        local System = if a1.repliesTo.messageType ~= "System" then
            MessageType.User
        else
            MessageType.System
        v1.type = System
        v2 = v1
    end

    v1 = {}
    local id = a1.id or a1.messageId
    v1.id = id
    local System_2 = if a1.messageType ~= "System" then MessageType.User else MessageType.System
    v1.type = System_2
    v1.content = a1.content
    v1.created_at = extractLegacyTimestamp(a1.sent)
    v1.sender_user_id = if not a1.senderTargetId then nil else tonumber(a1.senderTargetId)
    v1.moderation_type = a1.moderationType
    v1.visibility = a1.visibility
    v1.preview_content = a1.previewContent
    local contentToDisplay = a1.contentToDisplay or a1.content
    v1.content_to_display = contentToDisplay
    v1.replies_to = v2
    v1.cards = if not GetFFlagEnableSocialCards() then nil else a1.cards
    v1.filtered_for_receivers = a1.filteredForReceivers
    v1.is_previewable = a1.isPreviewable
    v1.conversationId = a2
    local isSending = a1.isSending
    local failed = a1.failed
    local moderated = a1.moderated
    local visibility = a1.visibility
    local Pending = if not isSending then
        if not failed then
            if not moderated then
                if visibility ~= MessageVisibility.Hidden then
                    MessageStatus.Default
                else
                    MessageStatus.Hidden
            else
                MessageStatus.Moderated
        else
            MessageStatus.Failed
    else
        MessageStatus.Pending
    v1.status = Pending
    local stableKey = a1.stableKey or a1.stable_key or a1.id or a1.messageId
    v1.stableKey = stableKey

    return v1
end

local function clearConversationStores(a1, a2)
    -- Line: 144
    -- upvalues: FFlagAppChatEnableReactions (val), GetMessageReactionsStore (val)
    -- upvalues: GetMessageReactionsViewModelStore (val)
    -- types: a1: table, a2: string
    local v1 = a1.conversationMessageListStore.getOrderedIds(a2)

    for i, j in v1 do
        a1.conversationMessageStore.removeMessage(j)
    end

    if FFlagAppChatEnableReactions then
        GetMessageReactionsStore(false).evictMessageReactions(v1)
        GetMessageReactionsViewModelStore(false).evictMessages(v1)
    end

    a1.conversationMessageViewModelStore.evictConversation(a2)
    a1.conversationMessageListStore.clearConversation(a2)
end

local function messageTimestamp(a1) -- Line: 170; upvalues: parseIsoDateUnixMillis (val)
    if not a1 then
        return nil
    end

    local createdAtUnixMillis = a1.createdAtUnixMillis

    if not createdAtUnixMillis then
        return (parseIsoDateUnixMillis(a1.created_at))
    end

    return createdAtUnixMillis
end

local function ingestConversationsFromResponse(a1, a2)
    -- Line: 292
    -- upvalues: Cryo (val), buildConversationMessageFromApi (val), ingestBatch (val), IngestOperation (val)
    -- types: a2: table
    if a1 and a1.conversations then
        for i, j in a1.conversations do
            local id = j.id

            if id and j.messages then
                ingestBatch(
                    id,
                    Cryo.List.filterMap(
                        j.messages,
                        function(a1) -- Line: 299; upvalues: buildConversationMessageFromApi (upval), id (val)
                            if a1 and a1.id then
                                return (buildConversationMessageFromApi(a1, id))
                            end

                            return nil
                        end
                    ),
                    IngestOperation.Prepend
                )
            end
        end
    end
end

local u111 = {}

u111[ReceivedMessages.name] = function(a1, a2)
    -- Line: 159
    -- upvalues: Cryo (val), buildFromLegacy (val), ingestBatch (val), IngestOperation (val)
    -- types: a2: table
    local conversationId = a1.conversationId
    local messages = a1.messages

    if messages and conversationId then
        ingestBatch(
            conversationId,
            Cryo.List.filterMap(
                messages,
                function(a1) -- Line: 163; upvalues: buildFromLegacy (upval), conversationId (val)
                    if a1 and a1.id then
                        return (buildFromLegacy(a1, conversationId))
                    end

                    return nil
                end
            ),
            IngestOperation.Prepend
        )
    end
end

u111[SendingMessage.name] = function(a1, a2)
    -- Line: 209
    -- upvalues: buildFromLegacy (val), MessageStatus (val), ingestBatch (val), IngestOperation (val)
    -- types: a2: table
    local conversationId = a1.conversationId
    local message = a1.message

    if message and message.id and conversationId then
        local v1 = buildFromLegacy(message, conversationId)
        v1.status = MessageStatus.Pending

        ingestBatch(
            conversationId,
            {v1},
            IngestOperation.Prepend
        )
    end
end

u111[SentMessage.name] = function(a1, a2) -- Line: 219; types: a2: table
    local conversationId = a1.conversationId
    local messageId = a1.messageId

    if conversationId and messageId then
        a2.conversationMessageListStore.removeMessage(conversationId, messageId)
        a2.conversationMessageStore.removeMessage(messageId)
    end
end

u111[MessageModerated.name] = function(a1, a2)
    -- Line: 228
    -- upvalues: MessageStatus (val), FFlagAppChatIncrementalPaginationProjection (val)
    -- types: a2: table
    local messageId = a1.messageId

    if messageId then
        a2.conversationMessageStore.updateMessage(
            messageId,
            {status = MessageStatus.Moderated}
        )

        if FFlagAppChatIncrementalPaginationProjection and a1.conversationId then
            a2.conversationMessageListStore.publishMessageUpdates(
                a1.conversationId,
                {messageId}
            )
        end
    end
end

u111[MessageFailedToSend.name] = function(a1, a2)
    -- Line: 238
    -- upvalues: MessageStatus (val), FFlagAppChatIncrementalPaginationProjection (val)
    -- types: a2: table
    local messageId = a1.messageId

    if messageId then
        a2.conversationMessageStore.updateMessage(
            messageId,
            {status = MessageStatus.Failed}
        )

        if FFlagAppChatIncrementalPaginationProjection and a1.conversationId then
            a2.conversationMessageListStore.publishMessageUpdates(
                a1.conversationId,
                {messageId}
            )
        end
    end
end

u111[AppChatNetworking.rodux.GetOlderMessages.Succeeded.name] = function(a1, a2)
    -- Line: 248
    -- upvalues: Cryo (val), buildConversationMessageFromApi (val), ingestBatch (val), IngestOperation (val)
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val)
    -- types: a2: table
    local queryArgs = a1.queryArgs

    if queryArgs then
        queryArgs = a1.queryArgs.conversation_id
    end

    local responseBody = a1.responseBody

    if queryArgs and responseBody and responseBody.messages then
        local v1 = Cryo.List.filterMap(
            responseBody.messages,
            function(a1) -- Line: 252; upvalues: buildConversationMessageFromApi (upval), queryArgs (val)
                if a1 and a1.id then
                    return (buildConversationMessageFromApi(a1, queryArgs))
                end

                return nil
            end
        )
        local next_cursor = responseBody.next_cursor
        local v2 = ingestBatch(queryArgs, v1, IngestOperation.AppendAndAdvanceCursor, if next_cursor ~= "" then next_cursor else nil)

        if FFlagAppChatRefreshHistoryOnPush then
            a2.conversationMessageListStore.confirmHistoryPage(queryArgs, a1.queryArgs.cursor, v2, responseBody.messages)
        end
    end
end

u111[AppChatNetworking.rodux.GetNewerMessages.Succeeded.name] = function(a1, a2)
    -- Line: 273
    -- upvalues: Cryo (val), buildConversationMessageFromApi (val), ingestBatch (val), IngestOperation (val)
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val)
    -- types: a2: table
    local queryArgs = a1.queryArgs

    if queryArgs then
        queryArgs = a1.queryArgs.conversation_id
    end

    local responseBody = a1.responseBody

    if queryArgs and responseBody and responseBody.messages then
        local v1 = ingestBatch(
            queryArgs,
            Cryo.List.filterMap(
                responseBody.messages,
                function(a1) -- Line: 277; upvalues: buildConversationMessageFromApi (upval), queryArgs (val)
                    if a1 and a1.id then
                        return (buildConversationMessageFromApi(a1, queryArgs))
                    end

                    return nil
                end
            ),
            IngestOperation.Prepend
        )

        if FFlagAppChatRefreshHistoryOnPush then
            a2.conversationMessageListStore.confirmHistoryPage(queryArgs, a1.queryArgs.cursor, v1, responseBody.messages)
        end
    end
end

u111[AppChatNetworking.rodux.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 307
    -- upvalues: ingestConversationsFromResponse (val)
    -- types: a2: table
    ingestConversationsFromResponse(a1.responseBody, a2)
end

u111[AppChatNetworking.rodux.GetConversationDetails.Succeeded.name] = function(a1, a2)
    -- Line: 311
    -- upvalues: ingestConversationsFromResponse (val)
    -- types: a2: table
    ingestConversationsFromResponse(a1.responseBody, a2)
end

u111[AppChatNetworking.rodux.MultiGetConversationDetails.Succeeded.name] = function(a1, a2)
    -- Line: 315
    -- upvalues: ingestConversationsFromResponse (val)
    -- types: a2: table
    ingestConversationsFromResponse(a1.responseBody, a2)
end

u111[RemovedConversation.name] = function(a1, a2)
    -- Line: 319
    -- upvalues: clearConversationStores (val)
    -- types: a2: table
    local conversationId = a1.conversationId

    if conversationId then
        clearConversationStores(a2, conversationId)
    end
end

u111[ReloadedMessagesForConversations.name] = function(a1, a2)
    -- Line: 326
    -- upvalues: clearConversationStores (val)
    -- types: a2: table
    local conversationIds = a1.conversationIds

    if conversationIds then
        for i, j in conversationIds do
            clearConversationStores(a2, j)
        end
    end
end

if FFlagAppChatRefreshHistoryOnPush then
    u111[ReconciledPushHistory.name] = function(a1, a2)
        -- Line: 174
        -- upvalues: buildConversationMessageFromApi (val), MessageStatus (val), parseIsoDateUnixMillis (val)
        -- upvalues: FFlagAppChatEnableReactions (val), GetMessageReactionsStore (val)
        -- types: a2: table
        local conversationId = a1.conversationId
        local u3 = {}
        local u4 = {}

        for i, j in a1.messages do
            table.insert(u3, j.id)

            u4[j.id] = (buildConversationMessageFromApi(j, conversationId))
        end

        if #u3 == 0 then
            return
        end

        local conversationMessageStore = a2.conversationMessageStore
        local conversationMessageListStore = a2.conversationMessageListStore
        local newerBoundaryId = a1.newerBoundaryId

        if newerBoundaryId
            and not u4[newerBoundaryId]
            and conversationMessageListStore.getIndex(conversationId, newerBoundaryId, false) then
            table.insert(u3, 1, newerBoundaryId)
        end

        conversationMessageListStore.batchMutations(function()
            -- Line: 192
            -- upvalues: conversationMessageStore (val), u4 (val), conversationMessageListStore (val)
            -- upvalues: conversationId (val), u3 (val), MessageStatus (upval), parseIsoDateUnixMillis (upval)
            -- upvalues: FFlagAppChatEnableReactions (upval), GetMessageReactionsStore (upval), a1 (val)
            conversationMessageStore.upsertMessages(u4)

            conversationMessageListStore.reconcileHistory(
                conversationId,
                u3,
                function(a1, a2)
                    -- Line: 194
                    -- upvalues: conversationMessageStore (upval), MessageStatus (upval), parseIsoDateUnixMillis (upval)
                    -- types: a1: string, a2: string
                    local v1 = conversationMessageStore.getMessage(a1, false)

                    if v1 and v1.status == MessageStatus.Pending then
                        return true
                    end

                    local createdAtUnixMillis = if not v1 then
                        nil
                    else
                        v1.createdAtUnixMillis or parseIsoDateUnixMillis(v1.created_at)
                    local v2 = conversationMessageStore.getMessage(a2, false)
                    local createdAtUnixMillis_2 = if not v2 then
                        nil
                    else
                        v2.createdAtUnixMillis or parseIsoDateUnixMillis(v2.created_at)

                    if createdAtUnixMillis
                        and createdAtUnixMillis_2
                        and createdAtUnixMillis ~= createdAtUnixMillis_2 then
                        return createdAtUnixMillis_2 < createdAtUnixMillis
                    end

                    return nil
                end
            )

            if FFlagAppChatEnableReactions then
                GetMessageReactionsStore(false).ingestMessageReactions(a1.messages)
            end
        end)
    end
end

return function(a1, a2) -- Line: 354; upvalues: u111 (val), GetConversationMessageViewModelStore (val)
    return function(a1_2) -- Line: 355; upvalues: a1 (val), u111 (upval), GetConversationMessageViewModelStore (upval)
        local v1 = a1(a1_2)
        local v2 = u111[a1_2.type]

        if v2 then
            local v3 = GetConversationMessageViewModelStore(false)
            v2(
                a1_2,
                {
                    conversationMessageStore = v3.conversationMessageStore,
                    conversationMessageListStore = v3.conversationMessageListStore,
                    conversationMessageViewModelStore = v3,
                }
            )
        end

        return v1
    end
end