-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationMessageViewModelStore.createConversationMessageViewModelStore
-- Decompile time: 15.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)

require(AppChat.MessageData.Types)

local Enums = require(AppChat.MessageData.Enums)
local FFlagAppChatParseMessageTimestampsOnce = require(AppChat.Flags.FFlagAppChatParseMessageTimestampsOnce)
local FFlagAppChatGroupedVariantNeighbourIds = require(AppChat.Flags.FFlagAppChatGroupedVariantNeighbourIds)
local parseIsoDateUnixMillis = require(AppChat.Utils.parseIsoDateUnixMillis)

require(script.Parent.Parent.GetConversationMessageStore.createConversationMessageStore)
require(script.Parent.Parent.GetConversationMessageListStore.createConversationMessageListStore)

local GroupedMessageVariant = Enums.GroupedMessageVariant
local MessageStatus = Enums.MessageStatus
local MessageType = Enums.MessageType
local MessageVisibility = Enums.MessageVisibility

local function isChatMessage(a1) -- Line: 46; upvalues: MessageType (val)
    if a1 == nil then
        return false
    end

    return a1.type == MessageType.User
end

local function parseTimestamp(a1) -- Line: 53; types: a1: string?
    if a1 == nil then
        return nil
    end

    local v1 = DateTime.fromIsoDate(a1)

    if v1 then
        return v1.UnixTimestamp
    end

    return nil
end

local function getCreatedAtUnixTimestamp(a1) -- Line: 64; upvalues: parseIsoDateUnixMillis (val)
    local createdAtUnixMillis = a1.createdAtUnixMillis

    if createdAtUnixMillis == nil then
        createdAtUnixMillis = parseIsoDateUnixMillis(a1.created_at)
    end

    if createdAtUnixMillis == nil then
        return nil
    end

    return (math.floor(createdAtUnixMillis / 1000))
end

local function timeDiffExceedsThreshold(a1, a2)
    -- Line: 75
    -- upvalues: FFlagAppChatParseMessageTimestampsOnce (val), parseIsoDateUnixMillis (val)
    if a1 ~= nil and a2 ~= nil then
        local UnixTimestamp, UnixTimestamp_2

        if not FFlagAppChatParseMessageTimestampsOnce then
            local created_at = a1.created_at

            if created_at ~= nil then
                local v1 = DateTime.fromIsoDate(created_at)
                UnixTimestamp = if not v1 then nil else v1.UnixTimestamp
            else
                UnixTimestamp = nil
            end
        else
            local createdAtUnixMillis = a1.createdAtUnixMillis

            if createdAtUnixMillis == nil then
                createdAtUnixMillis = parseIsoDateUnixMillis(a1.created_at)
            end

            UnixTimestamp = if createdAtUnixMillis ~= nil then
                math.floor(createdAtUnixMillis / 1000)
            else
                nil
        end

        if not FFlagAppChatParseMessageTimestampsOnce then
            local created_at_2 = a2.created_at

            if created_at_2 ~= nil then
                local v2 = DateTime.fromIsoDate(created_at_2)
                UnixTimestamp_2 = if not v2 then nil else v2.UnixTimestamp
            else
                UnixTimestamp_2 = nil
            end
        else
            local createdAtUnixMillis_2 = a2.createdAtUnixMillis

            if createdAtUnixMillis_2 == nil then
                createdAtUnixMillis_2 = parseIsoDateUnixMillis(a2.created_at)
            end

            UnixTimestamp_2 = if createdAtUnixMillis_2 ~= nil then
                math.floor(createdAtUnixMillis_2 / 1000)
            else
                nil
        end

        if UnixTimestamp ~= nil and UnixTimestamp_2 ~= nil then
            return 300 < (math.abs(UnixTimestamp - UnixTimestamp_2))
        end

        return false
    end

    return false
end

local function isModeratedMessage(a1) -- Line: 91; upvalues: MessageStatus (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1.status == MessageStatus.Moderated
    end

    return v1
end

local function isHiddenMessage(a1) -- Line: 95; upvalues: MessageVisibility (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1.visibility == MessageVisibility.Hidden
    end

    return v1
end

local function isReplyMessage(a1) -- Line: 99
    local v1 = false

    if a1 ~= nil then
        v1 = a1.replies_to ~= nil
    end

    return v1
end

local function canGroupWithAdjacent(a1, a2)
    -- Line: 103
    -- upvalues: MessageType (val), MessageVisibility (val), MessageStatus (val), timeDiffExceedsThreshold (val)
    local v1 = false

    if a2 ~= nil then
        v1 = if a2 ~= nil then a2.type == MessageType.User else false

        if v1 then
            v1 = false

            if a2.sender_user_id == a1.sender_user_id then
                local v2 = false

                if a1 ~= nil then
                    v2 = a1.visibility == MessageVisibility.Hidden
                end

                v1 = not v2

                if v1 then
                    v2 = false

                    if a2 ~= nil then
                        v2 = a2.visibility == MessageVisibility.Hidden
                    end

                    v1 = not v2

                    if v1 then
                        v2 = false

                        if a1 ~= nil then
                            v2 = a1.status == MessageStatus.Moderated
                        end

                        v1 = not v2

                        if v1 then
                            v2 = false

                            if a2 ~= nil then
                                v2 = a2.status == MessageStatus.Moderated
                            end

                            v1 = not v2 and not timeDiffExceedsThreshold(a2, a1)
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function computeGroupedVariant(a1, a2, a3)
    -- Line: 114
    -- upvalues: MessageType (val), canGroupWithAdjacent (val), GroupedMessageVariant (val)
    local v1

    if not (if a1 ~= nil then a1.type == MessageType.User else false) then
        return nil
    end

    local v2 = canGroupWithAdjacent(a1, a2)

    if v2 then
        v1 = false

        if a2 ~= nil then
            v1 = a2.replies_to ~= nil
        end

        v2 = not v1
    end

    v1 = canGroupWithAdjacent(a1, a3)

    if v1 then
        local v3 = false

        if a1 ~= nil then
            v3 = a1.replies_to ~= nil
        end

        v1 = not v3
    end

    if not v2 and not v1 then
        return GroupedMessageVariant.Single
    end

    if not v2 and v1 then
        return GroupedMessageVariant.Last
    end

    if v2 and not v1 then
        return GroupedMessageVariant.First
    end

    return GroupedMessageVariant.Middle
end

return function(a1, a2)
    -- Line: 144
    -- upvalues: Signals (val), MessageType (val), FFlagAppChatGroupedVariantNeighbourIds (val)
    -- upvalues: computeGroupedVariant (val), GroupedMessageVariant (val)
    local u2 = {}
    return {
        conversationMessageStore = a1,
        conversationMessageListStore = a2,
        getGroupedVariant = function(a1_2, a2_2)
            -- Line: 150
            -- upvalues: u2 (val), Signals (upval), a1 (val), MessageType (upval)
            -- upvalues: FFlagAppChatGroupedVariantNeighbourIds (upval), a2 (val), computeGroupedVariant (upval)
            -- upvalues: GroupedMessageVariant (upval)
            -- types: a1_2: string, a2_2: string
            local v1
            local v2 = u2[a2_2]

            if not v2 then
                v2 = {}
                u2[a2_2] = v2
                v1 = Signals.createComputed(function(a1_3)
                    -- Line: 163
                    -- upvalues: a1 (upval), a1_2 (val), MessageType (upval)
                    -- upvalues: FFlagAppChatGroupedVariantNeighbourIds (upval), a2 (upval), a2_2 (val)
                    -- upvalues: computeGroupedVariant (upval), GroupedMessageVariant (upval)
                    local v1
                    local v2 = a1.messages(a1_3)
                    local v3 = v2[a1_2]

                    if v3 == nil then
                        return nil
                    end

                    if not (if v3 ~= nil then v3.type == MessageType.User else false) then
                        return nil
                    end

                    if FFlagAppChatGroupedVariantNeighbourIds then
                        v1 = a2.getNeighbourIds(a2_2, a1_2, a1_3)
                        return (computeGroupedVariant(v3, if v1.prevId == nil then nil else v2[v1.prevId], if v1.nextId == nil then nil else v2[v1.nextId]))
                    end

                    if a2.getIndex(a2_2, a1_2, a1_3) == nil then
                        return GroupedMessageVariant.Single
                    end

                    v1 = a2.getPrevId(a2_2, a1_2, a1_3)
                    local v4 = a2.getNextId(a2_2, a1_2, a1_3)

                    return (computeGroupedVariant(v3, if v1 == nil then nil else v2[v1], if v4 == nil then nil else v2[v4]))
                end)
                v2[a1_2] = v1

                return v1
            end

            v1 = v2[a1_2]

            if v1 ~= nil then
                return v1
            end

            v1 = Signals.createComputed(function(a1_3)
                -- Line: 163
                -- upvalues: a1 (upval), a1_2 (val), MessageType (upval), FFlagAppChatGroupedVariantNeighbourIds (upval)
                -- upvalues: a2 (upval), a2_2 (val), computeGroupedVariant (upval), GroupedMessageVariant (upval)
                local v1
                local v2 = a1.messages(a1_3)
                local v3 = v2[a1_2]

                if v3 == nil then
                    return nil
                end

                if not (if v3 ~= nil then v3.type == MessageType.User else false) then
                    return nil
                end

                if FFlagAppChatGroupedVariantNeighbourIds then
                    v1 = a2.getNeighbourIds(a2_2, a1_2, a1_3)
                    return (computeGroupedVariant(v3, if v1.prevId == nil then nil else v2[v1.prevId], if v1.nextId == nil then nil else v2[v1.nextId]))
                end

                if a2.getIndex(a2_2, a1_2, a1_3) == nil then
                    return GroupedMessageVariant.Single
                end

                v1 = a2.getPrevId(a2_2, a1_2, a1_3)
                local v4 = a2.getNextId(a2_2, a1_2, a1_3)

                return (computeGroupedVariant(v3, if v1 == nil then nil else v2[v1], if v4 == nil then nil else v2[v4]))
            end)
            v2[a1_2] = v1

            return v1
        end,
        evictConversation = function(a1) -- Line: 200; upvalues: u2 (val); types: a1: string
            u2[a1] = nil
        end,
    }
end