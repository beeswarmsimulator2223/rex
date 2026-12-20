-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.Conversation
-- Decompile time: 6.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GenerateStringId = require(Parent.AppCommonLib).GenerateStringId
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local Constants = require(AppChat.Constants)
local DateTime = require(Parent.Time).DateTime
local AppChatNetworking = require(Parent.AppChatNetworking)
local Players = game:GetService("Players")

local function getMessageId(a1) -- Line: 13
    return a1.id
end

local function messageSortPredicate(a1, a2) -- Line: 17
    return (a1.sent:GetUnixTimestamp()) < a2.sent:GetUnixTimestamp()
end

local function sendingMessageSortPredicate(a1, a2) -- Line: 24
    return a1.order < a2.order
end

local u32 = {
    Type = {
        MULTI_USER_CONVERSATION = "MultiUserConversation",
        ONE_TO_ONE_CONVERSATION = "OneToOneConversation",
    },
    OsaAcknowledgementStatus = AppChatNetworking.Constants.OsaAcknowledgementStatusResponse,
    UserOptedIntoChatMessagesStatus = AppChatNetworking.Constants.UserOptedIntoChatMessagesStatusResponse,
}

function u32.IdForFakeOneOnOne(a1) -- Line: 38; upvalues: u32 (val)
    local ONE_TO_ONE_CONVERSATION = u32.Type.ONE_TO_ONE_CONVERSATION
    table.sort(a1)

    for i, v in ipairs(a1) do
        ONE_TO_ONE_CONVERSATION = ONE_TO_ONE_CONVERSATION .. "-" .. tostring(v)
    end

    return ONE_TO_ONE_CONVERSATION
end

function u32.new() -- Line: 50
    return {}
end

function u32.fromUser(a1)
    -- Line: 56
    -- upvalues: u32 (val), OrderedMap (val), getMessageId (val), messageSortPredicate (val)
    -- upvalues: sendingMessageSortPredicate (val), GenerateStringId (val), Players (val), Constants (val)
    local v1 = u32.new()
    v1.messages = OrderedMap.new(getMessageId, messageSortPredicate)
    v1.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
    v1.clientId = GenerateStringId()
    v1.initiator = nil
    v1.hasUnreadMessages = false
    v1.conversationType = u32.Type.ONE_TO_ONE_CONVERSATION
    v1.participants = {tostring(Players.LocalPlayer.UserId), a1.id}
    v1.usersTyping = {}
    v1.isUserLeaving = false
    v1.fetchingOlderMessages = false
    v1.fetchedOldestMessage = false
    v1.serverState = Constants.ServerState.NONE
    v1.id = u32.IdForFakeOneOnOne(v1.participants)
    v1.lastUpdated = nil
    v1.isDefaultTitle = true
    local displayName = a1.displayName or a1.name
    v1.title = displayName

    return v1
end

function u32.empty(a1)
    -- Line: 82
    -- upvalues: u32 (val), OrderedMap (val), getMessageId (val), messageSortPredicate (val)
    -- upvalues: sendingMessageSortPredicate (val), Constants (val), DateTime (val)
    local v1 = u32.new()
    v1.id = "-1"
    v1.messages = OrderedMap.new(getMessageId, messageSortPredicate)
    v1.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
    v1.title = ""
    v1.initiator = "0"
    v1.hasUnreadMessages = false
    v1.conversationType = u32.Type.MULTI_USER_CONVERSATION
    v1.participants = {}
    v1.usersTyping = {}
    v1.isUserLeaving = false
    v1.fetchingOlderMessages = false
    v1.serverState = Constants.ServerState.NONE
    v1.pinnedGame = {}
    v1.lastUpdated = DateTime.now()
    v1.isDefaultTitle = true
    v1.osaAcknowledgementStatus = u32.OsaAcknowledgementStatus.NotApplicable
    v1.userOptedIntoChatMessages = u32.UserOptedIntoChatMessagesStatus.NotApplicable

    if a1 ~= nil then
        for k, v in pairs(a1) do
            v1[k] = v
        end
    end

    return v1
end

function u32.fromWeb(a1, a2)
    -- Line: 116
    -- upvalues: u32 (val), OrderedMap (val), getMessageId (val), messageSortPredicate (val)
    -- upvalues: sendingMessageSortPredicate (val), GenerateStringId (val), Constants (val), DateTime (val)
    local v1 = u32.new()
    v1.messages = OrderedMap.new(getMessageId, messageSortPredicate)
    v1.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
    v1.id = tostring(a1.id)
    v1.clientId = a2 or GenerateStringId()
    v1.title = a1.title
    v1.initiator = tostring(a1.initiator.targetId)
    v1.hasUnreadMessages = a1.hasUnreadMessages
    v1.conversationType = a1.conversationType
    v1.participants = {}
    v1.usersTyping = {}
    v1.isUserLeaving = false
    v1.fetchingOlderMessages = false
    v1.serverState = Constants.ServerState.CREATED
    v1.pinnedGame = {}

    if a1.conversationUniverse ~= nil then
        v1.pinnedGame.universeId = tostring(a1.conversationUniverse.universeId)
        v1.pinnedGame.rootPlaceId = tostring(a1.conversationUniverse.rootPlaceId)
    end

    v1.lastUpdated = DateTime.fromIsoDate(a1.lastUpdated)
    v1.titleForViewer = a1.conversationTitle.titleForViewer
    v1.isDefaultTitle = a1.conversationTitle.isDefaultTitle

    for i, v in ipairs(a1.participants) do
        table.insert(v1.participants, (tostring(v.targetId)))
    end

    return v1
end

return u32