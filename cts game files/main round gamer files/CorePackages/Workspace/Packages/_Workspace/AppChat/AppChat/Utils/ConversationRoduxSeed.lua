-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.ConversationRoduxSeed
-- Decompile time: 2.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local DateTime = require(Parent.Time).DateTime
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local u17 = {}

local function hasIteratorMember(a1) -- Line: 19
    local v1 = false

    if type(a1) == "table" then
        v1 = a1.CreateIterator ~= nil
    end

    return v1
end

function u17.isFriendsPlaceholderConversationId(a1) -- Line: 25
    local v1 = false

    if type(a1) == "string" then
        v1 = string.sub(a1, 1, 8) == "friends:"
    end

    return v1
end

function u17.isFriendsPlaceholderConversation(a1, a2) -- Line: 29; upvalues: ConversationChannels (val), u17 (val)
    if a2 ~= nil then
        return a2.source == ConversationChannels.Source.Friends
    end

    return u17.isFriendsPlaceholderConversationId(a1)
end

function u17.normalizeStoreConversationForRodux(a1)
    -- Line: 36
    -- upvalues: DateTime (val), ConversationChannels (val), Cryo (val)
    local lastUpdated = a1.lastUpdated
    local v1 = nil

    if typeof(lastUpdated) == "DateTime" then
        v1 = DateTime.fromUnixTimestamp(lastUpdated.UnixTimestamp)
    elseif type(lastUpdated) == "table" and typeof(lastUpdated.dateTime) == "DateTime" then
        v1 = DateTime.fromUnixTimestamp(lastUpdated.dateTime.UnixTimestamp)
    end

    local messages = a1.messages
    local v2 = false

    if type(messages) == "table" then
        v2 = messages.CreateIterator ~= nil
    end

    local messages_2 = if not v2 then ConversationChannels.getEmptyMessages() else a1.messages
    local sendingMessages = a1.sendingMessages
    local v3 = false

    if type(sendingMessages) == "table" then
        v3 = sendingMessages.CreateIterator ~= nil
    end

    local sendingMessages_2 = if not v3 then
        ConversationChannels.getEmptySendingMessages()
    else
        a1.sendingMessages

    if v1 == nil and messages_2 == a1.messages and sendingMessages_2 == a1.sendingMessages then
        return a1
    end

    return Cryo.Dictionary.join(
        a1,
        {
            lastUpdated = v1 or lastUpdated,
            messages = messages_2,
            sendingMessages = sendingMessages_2,
        }
    )
end

return u17