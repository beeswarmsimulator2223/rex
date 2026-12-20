-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Middleware.SignalsConversationMiddleware
-- Decompile time: 60.23 ms

local v1
local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local SignalsExperimental = require(Parent.SignalsExperimental)
local Constants = require(AppChat.Constants)
local Conversations = require(AppChat.Conversations)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local Conversation = require(AppChat.Models.Conversation)
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
local GetConversationListStore = require(AppChat.Stores.GetConversationListStore)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationSearchDataHydration = require(AppChat.Stores.GetConversationSearchDataHydration)
local searchIntroducedConversationIds = require(AppChat.Stores.searchIntroducedConversationIds)
local NetworkingBlocking = require(AppChat.Http.NetworkingBlocking)
local NetworkingChat = require(AppChat.Http.NetworkingChat)
local getMessageSentUnixSeconds = require(AppChat.Utils.getMessageSentUnixSeconds)
local getUnixTimestampMillis = require(AppChat.Utils.getUnixTimestampMillis)
local getUnixTimestampSeconds = require(AppChat.Utils.getUnixTimestampSeconds)

require(AppChat.AppChatData.Types)

local findNewestPreviewableMessage = require(AppChat.AppChatData.Conversations.findNewestPreviewableMessage)
local hasPreviewableMessageNewerThan = require(AppChat.AppChatData.Conversations.hasPreviewableMessageNewerThan)
local shouldMarkUnread = require(AppChat.AppChatData.Unread.shouldMarkUnread)
local ChangedParticipants = require(AppChat.Conversations.Actions.ChangedParticipants)
local ConversationModerationTypeChanged = require(AppChat.Conversations.Actions.ConversationModerationTypeChanged)
local FriendConversationCreated = require(AppChat.Conversations.Actions.FriendConversationCreated)
local FriendshipDestroyed = require(AppChat.Actions.FriendshipDestroyed)
local ReceivedChannelsMigrationConflict = require(AppChat.Conversations.Actions.ReceivedChannelsMigrationConflict)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local ReceivedPageConversations = require(AppChat.Conversations.Actions.ReceivedPageConversations)
local ReconciledPushHistory = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local RenamedGroupConversation = require(AppChat.Conversations.Actions.RenamedGroupConversation)
local RequestPageConversations = require(AppChat.Conversations.Actions.RequestPageConversations)
local ReceivedMessages = Conversations.Actions.ReceivedMessages
local SetUserTyping = require(AppChat.Conversations.Actions.SetUserTyping)
local FFlagAppChatConversationLoadRetry = require(AppChat.Flags.FFlagAppChatConversationLoadRetry)
local FFlagAppChatAnyServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)
local u167 = game:DefineFastFlag("AppChatBatchConversationPageUpsert", false)
local FFlagAppChatDerivedConversationLatestActivity = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local FFlagAppChatRefreshHistoryOnPush = (require(Parent.SharedFlags)).FFlagAppChatRefreshHistoryOnPush
local u176 = {}
u176[Constants.OptInVariant.OsaContextCard] = {
    field = "osaAcknowledgementStatus",
    value = ConversationChannels.OsaAcknowledgementStatus.Acknowledged,
}
u176[Constants.OptInVariant.ChatOptInInfoCard] = {
    field = "userOptedIntoChatMessages",
    value = ConversationChannels.UserOptedIntoChatMessagesStatus.OptedIn,
}

local function upsertConversationResponse(a1, a2)
    -- Line: 63
    -- upvalues: ConversationChannels (val), FFlagAppChatAnyServerSideConversationSearch (val)
    -- upvalues: SignalsExperimental (val), searchIntroducedConversationIds (val)
    if a2 ~= nil and a2.status ~= "failed" then
        local u6 = ConversationChannels.fromChannelsApi(a2)

        if FFlagAppChatAnyServerSideConversationSearch then
            SignalsExperimental.batch(function()
                -- Line: 73
                -- upvalues: a1 (val), u6 (val), searchIntroducedConversationIds (upval)
                a1.upsertConversation(u6)
                searchIntroducedConversationIds.remove(u6.id)
            end)
            return
        end

        a1.upsertConversation(u6)
    end
end

local function upsertConversationResponses(a1, a2)
    -- Line: 82
    -- upvalues: u167 (val), SignalsExperimental (val), upsertConversationResponse (val)
    if a2 ~= nil and a2.conversations ~= nil then
        if u167 then
            SignalsExperimental.batch(function()
                -- Line: 89
                -- upvalues: a2 (val), upsertConversationResponse (upval), a1 (val)
                for i, j in a2.conversations do
                    upsertConversationResponse(a1, j)
                end
            end)
            return
        end

        for i, j in a2.conversations do
            upsertConversationResponse(a1, j)
        end
    end
end

local function updateConversation(a1, a2, a3) -- Line: 101; upvalues: Cryo (val); types: a2: string?, a3: table
    if a2 == nil then
        return
    end

    local v1 = a1.getConversation(a2, false)

    if v1 == nil then
        return
    end

    a1.upsertConversation(Cryo.Dictionary.join(v1, a3), false)
end

local function getNewestMessageUnixSeconds(a1)
    -- Line: 112
    -- upvalues: GetConversationMessageViewModelStore (val), getMessageSentUnixSeconds (val)
    -- types: a1: string?
    if a1 == nil then
        return 0
    end

    local v1 = GetConversationMessageViewModelStore(false)
    local v2 = v1.conversationMessageListStore.getOrderedIds(a1, false)[1]
    local v3 = v2 and v1.conversationMessageStore.getMessage(v2, false)

    return v3 and getMessageSentUnixSeconds(v3) or 0
end

local function shouldMarkConversationUnreadFromMessages(a1, a2)
    -- Line: 125
    -- upvalues: shouldMarkUnread (val), getNewestMessageUnixSeconds (val), Players (val)
    -- types: a1: string?, a2: table?
    if a2 == nil then
        return false
    end

    return shouldMarkUnread(a2, getNewestMessageUnixSeconds(a1), (tostring(Players.LocalPlayer.UserId)))
end

local function getPreviewMessageUnixSeconds(a1)
    -- Line: 140
    -- upvalues: GetConversationMessageViewModelStore (val), getMessageSentUnixSeconds (val)
    if a1.previewMessageId == nil then
        return 0
    end

    local v1 = GetConversationMessageViewModelStore(false).conversationMessageStore.getMessage(a1.previewMessageId, false)

    return v1 and getMessageSentUnixSeconds(v1) or 0
end

local function updateConversationLastUpdatedFromMessages(a1, a2, a3, a4)
    -- Line: 150
    -- upvalues: findNewestPreviewableMessage (val), GetConversationMessageViewModelStore (val)
    -- upvalues: getMessageSentUnixSeconds (val), getUnixTimestampSeconds (val)
    -- upvalues: FFlagAppChatAnyServerSideConversationSearch (val), searchIntroducedConversationIds (val), Cryo (val)
    -- types: a2: string?, a3: table?, a4: boolean?
    if a2 ~= nil and a3 ~= nil then
        local v1, v2
        local v3 = a1.getConversation(a2, false)

        if v3 == nil then
            return
        end

        if v3.previewMessageId ~= nil then
            local v4 = GetConversationMessageViewModelStore(false).conversationMessageStore.getMessage(v3.previewMessageId, false)
            v1 = v4 and getMessageSentUnixSeconds(v4) or 0
        else
            v1 = 0
        end

        local v5 = findNewestPreviewableMessage(a3, v1)
        local v6 = getUnixTimestampSeconds(v3.lastUpdated) or 0

        if v5 == nil then
            if a4 then
                if a2 == nil then
                    return
                end

                v2 = a1.getConversation(a2, false)

                if v2 == nil then
                    return
                end

                a1.upsertConversation(
                    Cryo.Dictionary.join(
                        v2,
                        {hasUnreadMessages = true}
                    ),
                    false
                )
            end

            return
        end

        v1 = {previewMessageId = v5.messageId}

        if v6 < v5.sentUnixSeconds then
            v1.lastUpdated = v5.sentDateTime

            if FFlagAppChatAnyServerSideConversationSearch then
                searchIntroducedConversationIds.remove(a2)
            end
        end

        if a4 then
            v1.hasUnreadMessages = true
        end

        if a2 == nil then
            return
        end

        v2 = a1.getConversation(a2, false)

        if v2 == nil then
            return
        end

        a1.upsertConversation(Cryo.Dictionary.join(v2, v1), false)
    end
end

local function updateConversationFromMessages(a1, a2, a3, a4)
    -- Line: 194
    -- upvalues: FFlagAppChatAnyServerSideConversationSearch (val), searchIntroducedConversationIds (val)
    -- upvalues: hasPreviewableMessageNewerThan (val), getUnixTimestampMillis (val), Cryo (val)
    -- types: a2: string?, a3: table?, a4: boolean?
    if a2 ~= nil and a3 ~= nil then
        local v1 = a1.getConversation(a2, false)

        if v1 == nil then
            return
        end

        local v2 = false

        if FFlagAppChatAnyServerSideConversationSearch
            and searchIntroducedConversationIds.has(a2)
            and hasPreviewableMessageNewerThan(a3, getUnixTimestampMillis(v1.lastUpdated) or 0) then
            searchIntroducedConversationIds.remove(a2)

            v2 = true
        end

        local v3 = {}

        if a4 then
            v3.hasUnreadMessages = true
        end

        if not v2 and not a4 then
            return
        end

        if a2 == nil then
            return
        end

        local v4 = a1.getConversation(a2, false)

        if v4 == nil then
            return
        end

        a1.upsertConversation(Cryo.Dictionary.join(v4, v3), false)
    end
end

local function isInitialConversationPage(a1) -- Line: 244
    local queryArgs

    if type(if a1 == nil then nil else a1.queryArgs) ~= "table" then
        return true
    end

    if queryArgs.pageNumber ~= nil then
        return queryArgs.pageNumber == 1
    end

    local cursor = queryArgs.cursor
    local v1 = true

    if cursor ~= nil then
        v1 = cursor == ""
    end

    return v1
end

local function applyConversationLoadSuccessStatus(a1, a2)
    -- Line: 256
    -- upvalues: FFlagAppChatConversationLoadRetry (val), Cryo (val)
    local v1

    if not FFlagAppChatConversationLoadRetry then
        return
    end

    a2.error = Cryo.None
    a2.isFetchingNextPage = false
    local queryArgs = if a1 == nil then nil else a1.queryArgs

    if type(queryArgs) ~= "table" then
        v1 = true
    elseif queryArgs.pageNumber == nil then
        local cursor = queryArgs.cursor
        v1 = true

        if cursor ~= nil then
            v1 = cursor == ""
        end
    else
        v1 = queryArgs.pageNumber == 1
    end

    if v1 then
        a2.hasFetchedInitialPage = true
    end
end

local function applyConversationLoadFailureStatus(a1, a2)
    -- Line: 267
    -- upvalues: FFlagAppChatConversationLoadRetry (val)
    local v1

    if not FFlagAppChatConversationLoadRetry then
        return
    end

    a2.isFetchingNextPage = false
    local queryArgs = if a1 == nil then nil else a1.queryArgs

    if type(queryArgs) ~= "table" then
        v1 = true
    elseif queryArgs.pageNumber == nil then
        local cursor = queryArgs.cursor
        v1 = true

        if cursor ~= nil then
            v1 = cursor == ""
        end
    else
        v1 = queryArgs.pageNumber == 1
    end

    if v1 then
        a2.error = if a1 == nil then true else if a1.error == nil then true else a1.error
    end
end

local function handleGetUserConversationsFailed(a1, a2)
    -- Line: 290
    -- upvalues: FFlagAppChatConversationLoadRetry (val)
    local v1 = {isFetchingConversations = false}

    if FFlagAppChatConversationLoadRetry then
        local v2
        v1.isFetchingNextPage = false
        local queryArgs = if a1 == nil then nil else a1.queryArgs

        if type(queryArgs) ~= "table" then
            v2 = true
        elseif queryArgs.pageNumber == nil then
            local cursor = queryArgs.cursor
            v2 = true

            if cursor ~= nil then
                v2 = cursor == ""
            end
        else
            v2 = queryArgs.pageNumber == 1
        end

        if v2 then
            v1.error = if a1 == nil then true else if a1.error == nil then true else a1.error
        end
    end

    a2.setListStatus(v1)
end

local function handleGetConversationDetailsSucceeded(a1, a2) -- Line: 298; upvalues: upsertConversationResponses (val)
    upsertConversationResponses(a2, a1.responseBody)
end

local u222 = {}

u222[AppChatNetworking.rodux.CreateConversation.Succeeded.name] = function(a1, a2)
    -- Line: 230
    -- upvalues: upsertConversationResponse (val), FFlagAppChatAnyServerSideConversationSearch (val)
    -- upvalues: GetConversationSearchDataHydration (val)
    local responseBody = a1.responseBody
    upsertConversationResponse(a2, responseBody and responseBody.conversations and responseBody.conversations[1])

    if FFlagAppChatAnyServerSideConversationSearch then
        GetConversationSearchDataHydration(false).invalidate()
    end
end

u222[AppChatNetworking.rodux.DuplicateConversation.Succeeded.name] = function(a1, a2)
    -- Line: 240
    -- upvalues: upsertConversationResponse (val), FFlagAppChatAnyServerSideConversationSearch (val)
    -- upvalues: GetConversationSearchDataHydration (val)
    local responseBody = a1.responseBody
    upsertConversationResponse(a2, responseBody and responseBody.conversations and responseBody.conversations[1])

    if FFlagAppChatAnyServerSideConversationSearch then
        GetConversationSearchDataHydration(false).invalidate()
    end
end

u222[AppChatNetworking.rodux.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 277
    -- upvalues: upsertConversationResponses (val), FFlagAppChatConversationLoadRetry (val), Cryo (val)
    upsertConversationResponses(a2, a1.responseBody)

    local responseBody = a1.responseBody and a1.responseBody.next_cursor
    local v1 = {isFetchingConversations = false}

    if responseBody == nil or responseBody == "" then
        v1.oldestConversationIsFetched = true
    end

    if FFlagAppChatConversationLoadRetry then
        local v2
        v1.error = Cryo.None
        v1.isFetchingNextPage = false
        local queryArgs = if a1 == nil then nil else a1.queryArgs

        if type(queryArgs) ~= "table" then
            v2 = true
        elseif queryArgs.pageNumber == nil then
            local cursor = queryArgs.cursor
            v2 = true

            if cursor ~= nil then
                v2 = cursor == ""
            end
        else
            v2 = queryArgs.pageNumber == 1
        end

        if v2 then
            v1.hasFetchedInitialPage = true
        end
    end

    a2.setListStatus(v1)
end

u222[AppChatNetworking.rodux.GetUserConversations.Failed.name] = handleGetUserConversationsFailed
u222[AppChatNetworking.rodux.GetConversationDetails.Succeeded.name] = handleGetConversationDetailsSucceeded
u222[AppChatNetworking.rodux.MultiGetConversationDetails.Succeeded.name] = handleGetConversationDetailsSucceeded

u222[AppChatNetworking.rodux.MarkConversation.Succeeded.name] = function(a1, a2) -- Line: 349; upvalues: Cryo (val)
    local v1
    local postBody = a1.postBody and a1.postBody.conversation_ids

    if postBody == nil then
        return
    end

    for i, j in postBody do
        if j ~= nil then
            v1 = a2.getConversation(j, false)

            if v1 ~= nil then
                a2.upsertConversation(
                    Cryo.Dictionary.join(
                        v1,
                        {hasUnreadMessages = false}
                    ),
                    false
                )
            end
        end
    end
end

u222[AppChatNetworking.rodux.GetConversationsParticipantsMetadata.Succeeded.name] = function(a1, a2) -- Line: 431
    local responseBody = a1.responseBody

    if responseBody ~= nil and responseBody.conversation_participants_metadata ~= nil then
        local v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in responseBody.conversation_participants_metadata, v3, v4 do
            v2 = {}

            for k, n in j.participants_metadata do
                v1 = {
                    isPending = n.is_pending,
                    isBlocked = n.is_blocked,
                    isInviter = n.is_inviter,
                    isInvited = n.is_invited,
                }
                v2[k] = v1
            end

            v5.setParticipantMetadata(i, v2)
        end
    end
end

u222[AppChatNetworking.rodux.RecordModalSequenceResponse.Succeeded.name] = function(a1, a2)
    -- Line: 377
    -- upvalues: Constants (val), u176 (val), ConversationChannels (val), Cryo (val)
    local postBody = a1.postBody

    if postBody ~= nil and postBody.action_type == Constants.ModalAction.Accept then
        local v1 = u176[postBody.modal_variant]

        if v1 == nil then
            return
        end

        local conversation_id = postBody.conversation_id
            or ConversationChannels.getFriendConversationId({postBody.friend_id})
        local v2 = {}
        v2[v1.field] = v1.value

        if conversation_id == nil then
            return
        end

        local v3 = a2.getConversation(conversation_id, false)

        if v3 == nil then
            return
        end

        a2.upsertConversation(Cryo.Dictionary.join(v3, v2), false)
    end
end

u222[NetworkingChat.GetUserConversations.Succeeded.name] = function(a1, a2)
    -- Line: 302
    -- upvalues: Conversation (val), FFlagAppChatConversationLoadRetry (val), Cryo (val)
    local responseBody = a1.responseBody

    if responseBody == nil then
        return
    end

    for i, v in ipairs(responseBody) do
        a2.upsertConversation(Conversation.fromWeb(v))
    end

    local v1 = {isFetchingConversations = false}

    if FFlagAppChatConversationLoadRetry then
        local v2
        v1.error = Cryo.None
        v1.isFetchingNextPage = false
        local queryArgs = if a1 == nil then nil else a1.queryArgs

        if type(queryArgs) ~= "table" then
            v2 = true
        elseif queryArgs.pageNumber == nil then
            local cursor = queryArgs.cursor
            v2 = true

            if cursor ~= nil then
                v2 = cursor == ""
            end
        else
            v2 = queryArgs.pageNumber == 1
        end

        if v2 then
            v1.hasFetchedInitialPage = true
        end
    end

    a2.setListStatus(v1)

    local queryArgs_2 = a1.queryArgs and a1.queryArgs.pageSize

    if queryArgs_2 ~= nil and #responseBody < queryArgs_2 then
        a2.setListStatus({oldestConversationIsFetched = true})
    end
end

u222[NetworkingChat.GetUserConversations.Failed.name] = handleGetUserConversationsFailed

u222[NetworkingBlocking.BlockUserById.Succeeded.name] = function(a1, a2)
    -- Line: 415
    -- upvalues: ConversationChannels (val)
    local participants
    local namedIds = a1.namedIds and a1.namedIds.users

    if namedIds == nil then
        return
    end

    local v1 = tostring(namedIds)
    local v2 = a2

    for i, j in a2.getConversations(false) do
        participants = j.participants or {}

        if j.type == ConversationChannels.Type.OneToOne
            and table.find(participants, v1) then
            v2.removeConversation(j.id)
        end
    end

    v2.removeConversation(
        ConversationChannels.getFriendConversationId({v1})
    )
end

u222[ReceivedConversation.name] = function(a1, a2) -- Line: 323
    a2.upsertConversation(a1.conversation)
end

u222[ReceivedMessages.name] = function(a1, a2)
    -- Line: 463
    -- upvalues: FFlagAppChatDerivedConversationLatestActivity (val), updateConversationFromMessages (val)
    -- upvalues: updateConversationLastUpdatedFromMessages (val)
    if FFlagAppChatDerivedConversationLatestActivity then
        updateConversationFromMessages(a2, a1.conversationId, a1.messages, a1.shouldMarkConversationUnread)
        return
    end

    updateConversationLastUpdatedFromMessages(a2, a1.conversationId, a1.messages, a1.shouldMarkConversationUnread)
end

u222[RemovedConversation.name] = function(a1, a2) -- Line: 327
    if a1.conversationId then
        a2.removeConversation(a1.conversationId)
    end
end

u222[RenamedGroupConversation.name] = function(a1, a2) -- Line: 333; upvalues: Cryo (val)
    local conversationId = a1.conversationId
    local v1 = {
        lastUpdated = a1.lastUpdated,
        title = a1.title,
        isDefaultTitle = a1.isDefaultTitle,
    }

    if conversationId == nil then
        return
    end

    local v2 = a2.getConversation(conversationId, false)

    if v2 == nil then
        return
    end

    a2.upsertConversation(Cryo.Dictionary.join(v2, v1), false)
end

u222[ChangedParticipants.name] = function(a1, a2) -- Line: 341; upvalues: Cryo (val)
    local conversationId = a1.conversationId
    local v1 = {
        participants = a1.participants,
        lastUpdated = a1.lastUpdated,
        title = a1.title,
    }

    if conversationId == nil then
        return
    end

    local v2 = a2.getConversation(conversationId, false)

    if v2 == nil then
        return
    end

    a2.upsertConversation(Cryo.Dictionary.join(v2, v1), false)
end

u222[SetUserTyping.name] = function(a1, a2) -- Line: 361
    local conversationId = a1.conversationId and a2.getConversation(a1.conversationId, false)

    if conversationId == nil then
        return
    end

    local v1 = table.clone(
        conversationId.usersTyping or {}
    )
    v1[a1.userId] = a1.value

    a2.setUsersTyping(a1.conversationId, v1)
end

u222[ConversationModerationTypeChanged.name] = function(a1, a2) -- Line: 371; upvalues: Cryo (val)
    local conversationId = a1.conversationId
    local v1 = {moderationType = a1.moderationType}

    if conversationId == nil then
        return
    end

    local v2 = a2.getConversation(conversationId, false)

    if v2 == nil then
        return
    end

    a2.upsertConversation(Cryo.Dictionary.join(v2, v1), false)
end

u222[FriendConversationCreated.name] = function(a1, a2)
    -- Line: 394
    -- upvalues: FFlagAppChatAnyServerSideConversationSearch (val), GetConversationSearchDataHydration (val)
    if a1.oldFriendConversationId then
        a2.removeConversation(a1.oldFriendConversationId)
    end

    if FFlagAppChatAnyServerSideConversationSearch then
        GetConversationSearchDataHydration(false).invalidate()
    end
end

u222[FriendshipDestroyed.name] = function(a1, a2) -- Line: 404; upvalues: ConversationChannels (val)
    local userId1

    if (if a1.userId1 == "localUserId" then
        if a1.userId2 == "localUserId" then nil else a1.userId2
    else
        a1.userId1)
        == nil then
        return
    end

    a2.removeConversation(
        ConversationChannels.getFriendConversationId({userId1})
    )
end

u222[RequestPageConversations.name] = function(a1, a2) -- Line: 451
    a2.setListStatus({isFetchingConversations = true})
end

u222[ReceivedPageConversations.name] = function(a1, a2) -- Line: 457
    a2.setListStatus({isFetchingConversations = false})
end

u222[AppChatNetworking.rodux.GetNewerMessages.Succeeded.name] = function(a1, a2)
    -- Line: 481
    -- upvalues: FFlagAppChatDerivedConversationLatestActivity (val), updateConversationFromMessages (val)
    -- upvalues: shouldMarkConversationUnreadFromMessages (val), updateConversationLastUpdatedFromMessages (val)
    local queryArgs = a1.queryArgs and a1.queryArgs.conversation_id
    local responseBody = a1.responseBody
    local messages = responseBody and responseBody.messages

    if FFlagAppChatDerivedConversationLatestActivity then
        updateConversationFromMessages(a2, queryArgs, messages, shouldMarkConversationUnreadFromMessages(queryArgs, messages))
        return
    end

    updateConversationLastUpdatedFromMessages(a2, queryArgs, messages, shouldMarkConversationUnreadFromMessages(queryArgs, messages))
end

u222[ReceivedChannelsMigrationConflict.name] = function(a1, a2) -- Line: 523; upvalues: GetConversationListStore (val)
    a2.clear()
    GetConversationListStore(false).setLatestMessagesFetching(false)
end

if FFlagAppChatRefreshHistoryOnPush and not FFlagAppChatDerivedConversationLatestActivity then
    u222[ReconciledPushHistory.name] = function(a1, a2)
        -- Line: 502
        -- upvalues: AppChat (val), GetConversationMessageViewModelStore (val), Cryo (val)
        local v1 = a2.getConversation(a1.conversationId, false)

        if not v1 then
            return
        end

        local getPushHistoryPreviewUpdate = require(AppChat.Utils.getPushHistoryPreviewUpdate)
        local previewMessageId = v1.previewMessageId
            and GetConversationMessageViewModelStore(false).conversationMessageStore.getMessage(v1.previewMessageId, false)
        local v2 = getPushHistoryPreviewUpdate(a1.messages, if not previewMessageId then nil else previewMessageId.created_at, v1.lastUpdated)

        if v2 then
            local conversationId = a1.conversationId

            if conversationId == nil then
                return
            end

            local v3 = a2.getConversation(conversationId, false)

            if v3 == nil then
                return
            end

            a2.upsertConversation(Cryo.Dictionary.join(v3, v2), false)
        end
    end
end

return function(a1, a2) -- Line: 560; upvalues: u222 (val), GetConversationStore (val)
    return function(a1_2) -- Line: 561; upvalues: a1 (val), u222 (upval), GetConversationStore (upval)
        local v1 = a1(a1_2)
        local v2 = u222[a1_2.type]

        if v2 then
            v2(a1_2, GetConversationStore(false))
        end

        return v1
    end
end