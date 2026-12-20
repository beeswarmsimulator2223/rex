-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsStore.sendMessageReaction
-- Decompile time: 9.94 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local Promise = require(Parent.Promise)
local u23 = (require(AppChat.Logger)):new(script.Name)
local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local applyPendingReaction = require(AppChat.Stores.GetMessageReactionsViewModelStore.applyPendingReaction)
local queueMessageReactionsFetch = require(script.Parent.queueMessageReactionsFetch)
local u38 = {}

local function getStoredEmoteId(a1) -- Line: 27; upvalues: GetMessageReactionsStore (val); types: a1: string
    local v1 = GetMessageReactionsStore(false).getMessageReactions(a1, false)

    if v1 == nil then
        return nil
    end

    for i, j in v1.reactions do
        if j.has_user_reacted then
            return j.emote_id
        end
    end

    return nil
end

local function sendRequest(a1, a2, a3)
    -- Line: 40
    -- upvalues: GetMessageReactionsStore (val), AppChatNetworking (val)
    -- types: a1: string, a2: string, a3: string?
    local emote_id
    local v1 = GetMessageReactionsStore(false).getMessageReactions(a2, false)

    if v1 ~= nil then
        for i, j in v1.reactions do
            if j.has_user_reacted then
                emote_id = j.emote_id

                if a3 ~= nil then
                    return AppChatNetworking.http.SetMessagesReactions(nil, a1, a2, a3, emote_id)
                end

                return AppChatNetworking.http.RemoveMessagesReactions(nil, a1, a2, emote_id)
            end
        end
    end

    if a3 ~= nil then
        return AppChatNetworking.http.SetMessagesReactions(nil, a1, a2, a3, nil)
    end

    return AppChatNetworking.http.RemoveMessagesReactions(nil, a1, a2, emote_id)
end

local function clearPendingAfterRefetch(a1, a2)
    -- Line: 48
    -- upvalues: queueMessageReactionsFetch (val), u38 (val), GetMessageReactionsStore (val)
    -- types: a1: string, a2: table
    (queueMessageReactionsFetch(a2.conversationId, a1)):finally(function()
        -- Line: 49
        -- upvalues: u38 (upval), a1 (val), a2 (val), GetMessageReactionsStore (upval)
        if u38[a1] ~= a2 then
            return
        end

        u38[a1] = nil
        GetMessageReactionsStore(false).setPendingReaction(a1, nil)
    end)
end

local u42 = nil

local function onRequestFinished(a1, a2, a3)
    -- Line: 62
    -- upvalues: GetMessageReactionsStore (val), u38 (val), LocalUserIdStore (val), applyPendingReaction (val)
    -- upvalues: u42 (ref), queueMessageReactionsFetch (val)
    -- types: a1: string, a2: table, a3: boolean
    a2.isSending = false
    local v1 = GetMessageReactionsStore(false)
    local v2 = v1.getMessageReactions(a1, false)
    local pending = if not v2 then nil else v2.pending

    if v2 ~= nil and pending ~= nil then
        if a3 then
            local v3 = tonumber((LocalUserIdStore.getCurrentUserId(false)))
            v1.setConfirmedReactions(
                a1,
                applyPendingReaction(
                    {reactions = v2.reactions, pending = {emoteId = a2.sentEmoteId}},
                    v3
                )
            )
        end

        if pending.emoteId ~= a2.sentEmoteId then
            u42(a1, a2, pending.emoteId)
            return
        end

        if a3 then
            (queueMessageReactionsFetch(a2.conversationId, a1)):finally(function()
                -- Line: 49
                -- upvalues: u38 (upval), a1 (val), a2 (val), GetMessageReactionsStore (upval)
                if u38[a1] ~= a2 then
                    return
                end

                u38[a1] = nil
                GetMessageReactionsStore(false).setPendingReaction(a1, nil)
            end)
            return
        end

        u38[a1] = nil
        v1.setPendingReaction(a1, nil)
        queueMessageReactionsFetch(a2.conversationId, a1)

        return
    end

    u38[a1] = nil
end

function u42(a1, a2, a3)
    -- Line: 91
    -- upvalues: Promise (val), sendRequest (val), onRequestFinished (val), u23 (val), GetMessageReactionsStore (val)
    -- upvalues: u38 (val), u42 (ref), queueMessageReactionsFetch (val)
    -- types: a1: string, a2: table, a3: string?
    a2.isSending = true
    a2.sentEmoteId = a3

    ;(Promise.try(function() -- Line: 94; upvalues: sendRequest (upval), a2 (val), a1 (val), a3 (val)
        return sendRequest(a2.conversationId, a1, a3)
    end)):andThen(
        function() -- Line: 96; upvalues: onRequestFinished (upval), a1 (val), a2 (val)
            onRequestFinished(a1, a2, true)
        end,
        function(a1_2)
            -- Line: 98
            -- upvalues: u23 (upval), a2 (val), a1 (val), a3 (val), GetMessageReactionsStore (upval), u38 (upval)
            -- upvalues: u42 (upval), queueMessageReactionsFetch (upval)
            u23:warning("Failed to update reaction for conversationId: {}, messageId: {}, emoteId: {}, error: {}", a2.conversationId, a1, a3, (tostring(a1_2)))

            local v1 = a1
            local v2 = a2
            v2.isSending = false
            local v3 = GetMessageReactionsStore(false)
            local v4 = v3.getMessageReactions(v1, false)
            local pending = if not v4 then nil else v4.pending

            if v4 ~= nil and pending ~= nil then
                if pending.emoteId ~= v2.sentEmoteId then
                    u42(v1, v2, pending.emoteId)
                    return
                end

                u38[v1] = nil
                v3.setPendingReaction(v1, nil)
                queueMessageReactionsFetch(v2.conversationId, v1)

                return
            end

            u38[v1] = nil
        end
    )
end

return function(a1, a2, a3)
    -- Line: 116
    -- upvalues: GetMessageReactionsStore (val), u38 (val), u42 (ref)
    -- types: a1: string, a2: string, a3: string?
    (GetMessageReactionsStore(false)).setPendingReaction(
        a2,
        {emoteId = a3}
    )

    local v1 = u38[a2]

    if v1 and v1.isSending then
        return
    end

    local v2 = {isSending = false, conversationId = a1}
    u38[a2] = v2

    u42(a2, v2, a3)
end