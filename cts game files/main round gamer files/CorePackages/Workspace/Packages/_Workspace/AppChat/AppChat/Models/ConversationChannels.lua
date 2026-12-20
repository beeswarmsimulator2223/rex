-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.ConversationChannels
-- Decompile time: 9.82 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local Constants = require(AppChat.Constants)
local Conversation = require(script.Parent.Conversation)
local DateTime = require(Parent.Time).DateTime

local function getMessageId(a1) -- Line: 13
    return a1.id
end

local function messageSortPredicate(a1, a2) -- Line: 17
    local sent = a1 and a1.sent
    local sent_2 = a2 and a2.sent

    if not sent and not sent_2 then
        local id_2 = a1 and a1.id or ""
        return (a2 and a2.id or "") < id_2
    end

    if not sent then
        return false
    end

    if not sent_2 then
        return true
    end

    local UnixTimestamp = a1.sent:GetUnixTimestamp()
    local UnixTimestamp_2 = a2.sent:GetUnixTimestamp()

    if UnixTimestamp == UnixTimestamp_2 then
        return a2.id < a1.id
    end

    return UnixTimestamp < UnixTimestamp_2
end

local function sendingMessageSortPredicate(a1, a2) -- Line: 40; types: a1: table
    return a1.order < a2.order
end

local function convertToLegacyConversationType(a1, a2)
    -- Line: 46
    -- upvalues: Conversation (val)
    -- types: a1: string, a2: string
    if a2 == "friends" then
        return Conversation.Type.ONE_TO_ONE_CONVERSATION
    end

    if a1 == "group" then
        return Conversation.Type.MULTI_USER_CONVERSATION
    end

    if a1 == "one_to_one" then
        return Conversation.Type.ONE_TO_ONE_CONVERSATION
    end

    return Conversation.Type.ONE_TO_ONE_CONVERSATION
end

local function getFriendId(a1) -- Line: 59; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        for i, j in a1.participant_user_ids do
            if (tostring(j)) ~= tostring(LocalPlayer.UserId) then
                return "friends:" .. tostring(j)
            end
        end
    end

    return "friends:unknown-id"
end

local function getConversationId(a1) -- Line: 72; upvalues: getFriendId (val)
    if a1.source == "friends" then
        return (getFriendId(a1))
    end

    return (tostring(a1.id))
end

local u39 = {
    ModerationType = {
        TrustedComms = "trusted_comms",
        Moderated = "moderated",
        Invalid = "invalid",
        UnknownType = "unknown_type",
    },
    UserPendingStatus = {Invalid = "invalid", Pending = "pending", NotPending = "not_pending"},
    OsaAcknowledgementStatus = AppChatNetworking.Constants.OsaAcknowledgementStatusResponse,
    UserOptedIntoChatMessagesStatus = AppChatNetworking.Constants.UserOptedIntoChatMessagesStatusResponse,
}
u39.CallButtonEligibility = {Eligible = "eligible", Ineligible = "ineligible"}
u39.Source = {Friends = "friends", Channels = "channels", Chat = "chat"}
u39.Type = {Group = "group", OneToOne = "one_to_one"}

function u39.getEmptyMessages()
    -- Line: 112
    -- upvalues: OrderedMap (val), getMessageId (val), messageSortPredicate (val)
    return OrderedMap.new(getMessageId, messageSortPredicate)
end

function u39.getEmptySendingMessages()
    -- Line: 115
    -- upvalues: OrderedMap (val), getMessageId (val), sendingMessageSortPredicate (val)
    return OrderedMap.new(getMessageId, sendingMessageSortPredicate)
end

function u39.mockBase() -- Line: 119; upvalues: u39 (val), Conversation (val), Constants (val), DateTime (val)
    return {
        source = "channels",
        type = "one_to_one",
        id = "1-2-3",
        clientId = "1-2-3",
        initiator = "1",
        hasUnreadMessages = false,
        hasGroupUp = false,
        isUserLeaving = false,
        fetchingOlderMessages = false,
        title = "test",
        titleForViewer = "test",
        isDefaultTitle = false,
        messages = u39.getEmptyMessages(),
        sendingMessages = u39.getEmptySendingMessages(),
        conversationType = Conversation.Type.ONE_TO_ONE_CONVERSATION,
        usersTyping = {},
        serverState = Constants.ServerState.CREATED,
        pinnedGame = {},
        moderationType = u39.ModerationType.TrustedComms,
        userPendingStatus = u39.UserPendingStatus.NotPending,
        participantPendingStatus = u39.UserPendingStatus.NotPending,
        lastUpdated = DateTime.now(),
        participants = {"1"},
        osaAcknowledgementStatus = u39.OsaAcknowledgementStatus.NotApplicable,
        userOptedIntoChatMessages = u39.UserOptedIntoChatMessagesStatus.NotApplicable,
    }
end

function u39.mock(a1) -- Line: 167; upvalues: Cryo (val), u39 (val)
    return Cryo.Dictionary.join(
        u39.mockBase(),
        a1 or {}
    )
end

function u39.response(a1) -- Line: 171; types: a1: table
    return {
        source = if not a1.source then "channels" else a1.source,
        type = if not a1.type then "one_to_one" else a1.type,
        created_at = if not a1.created_at then "2021-01-01T00:00:00Z" else a1.created_at,
        created_by = if not a1.created_by then 1 else a1.created_by,
        id = if not a1.id then "1-2-3" else a1.id,
        name = if not a1.name then "test" else a1.name,
        participant_user_ids = if not a1.participant_user_ids then {1} else a1.participant_user_ids,
        unread_message_count = if not a1.unread_message_count then 0 else a1.unread_message_count,
        updated_at = if not a1.updated_at then "2021-01-01T00:00:00Z" else a1.updated_at,
        messages = if not a1.messages then {} else a1.messages,
        moderation_type = if not a1.moderation_type then "trusted_comms" else a1.moderation_type,
        user_pending_status = if not a1.user_pending_status then "not_pending" else a1.user_pending_status,
        participant_pending_status = if not a1.participant_pending_status then "not_pending" else a1.participant_pending_status,
        success = if not a1.success then nil else a1.success,
        preview_message = if not a1.preview_message then nil else a1.preview_message,
        hasGroupUp = if not a1.hasGroupUp then false else a1.hasGroupUp,
        osa_acknowledgement_status = if not a1.osa_acknowledgement_status then nil else a1.osa_acknowledgement_status,
        user_opted_into_chat_messages = if not a1.user_opted_into_chat_messages then nil else a1.user_opted_into_chat_messages,
        call_button_eligibility = a1.call_button_eligibility,
    }
end

function u39.fromChannelsApi(a1)
    -- Line: 222
    -- upvalues: u39 (val), getFriendId (val), Conversation (val), Constants (val), DateTime (val)
    local v1 = {
        source = a1.source,
        type = a1.type,
        createdAt = a1.created_at,
        messages = u39.getEmptyMessages(),
        sendingMessages = u39.getEmptySendingMessages(),
    }
    local v2 = if a1.source ~= "friends" then tostring(a1.id) else getFriendId(a1)
    v1.id = v2
    v1.clientId = ""
    v1.initiator = tostring(a1.created_by)
    v1.hasUnreadMessages = 0 < a1.unread_message_count
    local type = a1.type
    local ONE_TO_ONE_CONVERSATION = if a1.source ~= "friends" then
        if type ~= "group" then
            if type ~= "one_to_one" then
                Conversation.Type.ONE_TO_ONE_CONVERSATION
            else
                Conversation.Type.ONE_TO_ONE_CONVERSATION
        else
            Conversation.Type.MULTI_USER_CONVERSATION
    else
        Conversation.Type.ONE_TO_ONE_CONVERSATION
    v1.conversationType = ONE_TO_ONE_CONVERSATION
    v1.usersTyping = {}
    v1.isUserLeaving = false
    v1.fetchingOlderMessages = false
    local NONE = if a1.source ~= "friends" then
        Constants.ServerState.CREATED
    else
        Constants.ServerState.NONE
    v1.serverState = NONE
    v1.pinnedGame = {}
    v1.moderationType = a1.moderation_type
    v1.userPendingStatus = a1.user_pending_status
    v1.participantPendingStatus = a1.participant_pending_status
    v1.callButtonEligibility = a1.call_button_eligibility
    local preview_message = a1.preview_message

    if preview_message then
        if preview_message.is_previewable then
            v1.previewMessageId = preview_message.id
        end

        local content = preview_message.content or preview_message.preview_content
        v1.previewContent = content
    end

    v1.hasGroupUp = if not a1.has_group_up then false else a1.has_group_up
    v1.lastUpdated = DateTime.fromIsoDate(a1.updated_at)
    v1.title = a1.name
    v1.titleForViewer = ""
    v1.isDefaultTitle = a1.name == nil
    v1.participants = {}

    if a1.participant_user_ids then
        for i, j in a1.participant_user_ids do
            table.insert(v1.participants, (tostring(j)))
        end
    end

    if a1.osa_acknowledgement_status then
        v1.osaAcknowledgementStatus = a1.osa_acknowledgement_status
    end

    if a1.user_opted_into_chat_messages then
        v1.userOptedIntoChatMessages = a1.user_opted_into_chat_messages
    end

    return v1
end

function u39.getFriendConversationId(a1) -- Line: 281; upvalues: getFriendId (val); types: a1: table
    return (getFriendId({participant_user_ids = a1}))
end

function u39.getConversationId(a1) -- Line: 288; upvalues: getFriendId (val)
    if a1.source == "friends" then
        return (getFriendId(a1))
    end

    return (tostring(a1.id))
end

return u39