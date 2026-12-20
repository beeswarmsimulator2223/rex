-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.MockConversation
-- Decompile time: 3.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GenerateStringId = require(Parent.AppCommonLib).GenerateStringId
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local Constants = require(AppChat.Constants)
local DateTime = require(Parent.Time).DateTime
local Conversation = require(script.Parent.Conversation)

local function getMessageId(a1) -- Line: 11
    return a1.id
end

local function messageSortPredicate(a1, a2) -- Line: 15
    return (a1.sent:GetUnixTimestamp()) < a2.sent:GetUnixTimestamp()
end

local function sendingMessageSortPredicate(a1, a2) -- Line: 22
    return a1.order < a2.order
end

local v1 = {}
v1.__index = v1

function v1.mock(a1)
    -- Line: 29
    -- upvalues: Conversation (val), OrderedMap (val), getMessageId (val), messageSortPredicate (val)
    -- upvalues: sendingMessageSortPredicate (val), GenerateStringId (val), Constants (val), DateTime (val)
    -- types: a1: table?
    local v1 = Conversation.new()
    v1.messages = OrderedMap.new(getMessageId, messageSortPredicate)
    v1.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
    v1.id = GenerateStringId()
    v1.clientId = GenerateStringId()
    v1.title = ""
    v1.initiator = GenerateStringId()
    v1.hasUnreadMessages = false
    v1.conversationType = Conversation.Type.MULTI_USER_CONVERSATION
    v1.participants = {}
    v1.usersTyping = {}
    v1.isUserLeaving = false
    v1.fetchingOlderMessages = false
    v1.fetchedOldestMessage = false
    v1.serverState = Constants.ServerState.NONE
    v1.pinnedGame = {}
    v1.pinnedGame.universeId = GenerateStringId()
    v1.pinnedGame.rootPlaceId = GenerateStringId()
    v1.lastUpdated = DateTime.now()
    v1.titleForViewer = "title"
    v1.isDefaultTitle = true

    if a1 ~= nil then
        for k, v in pairs(a1) do
            v1[k] = v
        end
    end

    local v2 = {__index = Conversation}
    setmetatable(v1, v2)

    return v1
end

return v1