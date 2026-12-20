-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationMessageStore.createConversationMessageStore
-- Decompile time: 5.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local createProxy = (require(Parent.SignalsExperimental)).createProxy

require(AppChat.MessageData.Types)

local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local FFlagAppChatParseMessageTimestampsOnce = require(AppChat.Flags.FFlagAppChatParseMessageTimestampsOnce)
local parseIsoDateUnixMillis = require(AppChat.Utils.parseIsoDateUnixMillis)

local function keepSendingMessageStableKey(a1, a2) -- Line: 35; upvalues: Cryo (val)
    if a1 ~= nil and a1.stableKey ~= nil and a1.stableKey ~= a1.id then
        if a2.stableKey ~= nil and a2.stableKey ~= a2.id then
            return a2
        end

        return Cryo.Dictionary.join(
            a2,
            {stableKey = a1.stableKey}
        )
    end

    return a2
end

local function getCreatedAtUnixMillis(a1, a2) -- Line: 50; upvalues: parseIsoDateUnixMillis (val)
    if a2 ~= nil and a2.created_at == a1.created_at and a2.createdAtUnixMillis ~= nil then
        return a2.createdAtUnixMillis
    end

    return parseIsoDateUnixMillis(a1.created_at)
end

local function withCreatedAtUnixMillis(a1, a2) -- Line: 59; upvalues: parseIsoDateUnixMillis (val), Cryo (val)
    local v1 = {}
    local createdAtUnixMillis = if a2 == nil then
        parseIsoDateUnixMillis(a1.created_at)
    else
        if a2.created_at ~= a1.created_at then
            parseIsoDateUnixMillis(a1.created_at)
        else
            if a2.createdAtUnixMillis == nil then
                parseIsoDateUnixMillis(a1.created_at)
            else
                a2.createdAtUnixMillis

    if createdAtUnixMillis ~= a1.createdAtUnixMillis then
        v1.createdAtUnixMillis = if createdAtUnixMillis ~= nil then createdAtUnixMillis else Cryo.None
    end

    local replies_to = a1.replies_to

    if replies_to ~= nil then
        local replies_to_2 = if a2 == nil then nil else a2.replies_to
        local createdAtUnixMillis_2 = if replies_to_2 == nil then
            parseIsoDateUnixMillis(replies_to.created_at)
        else
            if replies_to_2.created_at ~= replies_to.created_at then
                parseIsoDateUnixMillis(replies_to.created_at)
            else
                if replies_to_2.createdAtUnixMillis == nil then
                    parseIsoDateUnixMillis(replies_to.created_at)
                else
                    replies_to_2.createdAtUnixMillis

        if createdAtUnixMillis_2 ~= replies_to.createdAtUnixMillis then
            v1.replies_to = Cryo.Dictionary.join(
                replies_to,
                {
                    createdAtUnixMillis = if createdAtUnixMillis_2 ~= nil then createdAtUnixMillis_2 else Cryo.None,
                }
            )
        end
    end

    if next(v1) == nil then
        return a1
    end

    return Cryo.Dictionary.join(a1, v1)
end

return function()
    -- Line: 87
    -- upvalues: createProxy (val), SignalsMigrationConfig (val), keepSendingMessageStableKey (val)
    -- upvalues: FFlagAppChatParseMessageTimestampsOnce (val), withCreatedAtUnixMillis (val), Cryo (val)
    local u2 = createProxy({})
    return {
        messages = u2,
        getMessage = function(a1, a2) -- Line: 91; upvalues: u2 (val); types: a1: string
            return u2(a2)[a1]
        end,
        upsertMessages = function(a1)
            -- Line: 95
            -- upvalues: SignalsMigrationConfig (upval), keepSendingMessageStableKey (upval), u2 (val)
            -- upvalues: FFlagAppChatParseMessageTimestampsOnce (upval), withCreatedAtUnixMillis (upval)
            -- types: a1: table
            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                if SignalsMigrationConfig.shouldUseViewRecyclerMessageList then
                    j = keepSendingMessageStableKey(u2[i], j)
                end

                if FFlagAppChatParseMessageTimestampsOnce then
                    j = withCreatedAtUnixMillis(j, u2[i])
                end

                u2[i] = j
            end
        end,
        updateMessage = function(a1, a2)
            -- Line: 107
            -- upvalues: u2 (val), Cryo (upval), FFlagAppChatParseMessageTimestampsOnce (upval)
            -- upvalues: withCreatedAtUnixMillis (upval)
            -- types: a1: string, a2: table
            local v1 = u2[a1]

            if v1 ~= nil then
                local v2 = Cryo.Dictionary.join(v1, a2)

                if FFlagAppChatParseMessageTimestampsOnce then
                    v2 = withCreatedAtUnixMillis(v2, v1)
                end

                u2[a1] = v2
            end
        end,
        removeMessage = function(a1) -- Line: 118; upvalues: u2 (val); types: a1: string
            u2[a1] = nil
        end,
        clear = function() -- Line: 122; upvalues: u2 (val)
            for i in u2 do
                u2[i] = nil
            end
        end,
    }
end