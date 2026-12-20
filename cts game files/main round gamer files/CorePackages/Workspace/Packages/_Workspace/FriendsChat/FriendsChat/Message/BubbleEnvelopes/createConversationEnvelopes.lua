-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.BubbleEnvelopes.createConversationEnvelopes
-- Decompile time: 18.75 ms

local v1
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Signals = require(Parent.Signals)

require(Parent.ChatUIPrimitives.MessageEnvelopeModel)

local GetConversationMessageStore = require(Parent.AppChat.GetConversationMessageStore)
require(script.Parent.Parent.MessageDisplayStore.NameInfo)

local createFrozenSortTimes = require(script.Parent.Parent.MessageDisplayStore.createFrozenSortTimes)
local resolveNameInfos = require(script.Parent.Parent.MessageDisplayStore.resolveNameInfos)
local getLocalUserId = require(script.Parent.Parent.Parent.Utils.getLocalUserId)

require(script.Parent.Parent.Parent.Utils.useLocalize)

local buildMessageEnvelopes = require(script.Parent.buildMessageEnvelopes)
local getReplyQuote = require(script.Parent.getReplyQuote)
local u66 = table.freeze({})

local function currentUnixMilliseconds() -- Line: 42
    return DateTime.now().UnixTimestampMillis
end

local function isSameNameInfo(a1, a2) -- Line: 46
    local v1 = false

    if a1.name == a2.name then
        v1 = a1.username == a2.username
    end

    return v1
end

return {
    create = function(a1, a2)
        -- Line: 50
        -- upvalues: createFrozenSortTimes (val), currentUnixMilliseconds (val), Signals (val), resolveNameInfos (val)
        -- upvalues: isSameNameInfo (val), GetConversationMessageStore (val), u66 (val), getReplyQuote (val)
        -- upvalues: buildMessageEnvelopes (val), getLocalUserId (val)
        -- types: a2: table
        local u2 = {}
        local v1 = {}
        local now = a2.now or currentUnixMilliseconds
        v1.now = now
        local u10 = createFrozenSortTimes(v1)
        local u11 = {}

        local function getNameInfo(a1)
            -- Line: 61
            -- upvalues: u11 (val), Signals (upval), resolveNameInfos (upval), isSameNameInfo (upval)
            -- types: a1: number
            local v1 = u11[a1]

            if v1 ~= nil then
                return v1
            end

            v1 = Signals.createComputed(
                function(a1_2) -- Line: 66; upvalues: resolveNameInfos (upval), a1 (val)
                    return (resolveNameInfos(
                        {a1},
                        a1_2
                    ))[a1] or {}
                end,
                isSameNameInfo
            )
            u11[a1] = v1

            return v1
        end

        local function getMessageEnvelopes(a1)
            -- Line: 73
            -- upvalues: u2 (val), Signals (upval), GetConversationMessageStore (upval), u66 (upval)
            -- upvalues: getReplyQuote (upval), u11 (val), resolveNameInfos (upval), isSameNameInfo (upval)
            -- upvalues: buildMessageEnvelopes (upval), getLocalUserId (upval), u10 (val), a2 (val)
            -- types: a1: string
            local v1 = u2[a1]

            if v1 ~= nil then
                return v1
            end

            v1 = Signals.createComputed(function(a1_2)
                -- Line: 78
                -- upvalues: GetConversationMessageStore (upval), a1 (val), u66 (upval), getReplyQuote (upval)
                -- upvalues: u11 (upval), Signals (upval), resolveNameInfos (upval), isSameNameInfo (upval)
                -- upvalues: buildMessageEnvelopes (upval), getLocalUserId (upval), u10 (upval), a2 (upval)
                local v1, v2
                local v3 = GetConversationMessageStore(a1_2)
                local v4 = v3.getMessage(a1, a1_2)

                if v4 == nil then
                    return u66
                end

                local v5 = {}

                if v4.sender_user_id ~= nil then
                    table.insert(v5, v4.sender_user_id)
                end

                local replies_to = v4.replies_to
                local v6 = nil

                if replies_to ~= nil then
                    if replies_to.sender_user_id ~= nil then
                        table.insert(v5, replies_to.sender_user_id)
                    end

                    v2 = if not replies_to.id then
                        nil
                    else
                        v3.getMessage(replies_to.id, a1_2)
                    v6 = getReplyQuote(replies_to, v2)
                end

                v2 = {}
                local v7 = nil
                local v8 = nil
                local v9 = a1_2

                for i, j in v5, v7, v8 do
                    v1 = u11[j]

                    if v1 == nil then
                        v1 = Signals.createComputed(
                            function(a1) -- Line: 66; upvalues: resolveNameInfos (upval), j (val)
                                return (resolveNameInfos(
                                    {j},
                                    a1
                                ))[j] or {}
                            end,
                            isSameNameInfo
                        )
                        u11[j] = v1
                    end

                    v2[j] = (v1(v9))
                end

                return buildMessageEnvelopes(
                    v4,
                    {
                        localUserId = getLocalUserId(),
                        namesByUserId = v2,
                        sentAtUnixMilliseconds = u10(a1, v9),
                        replyQuote = v6,
                        isGroup = a2.getIsGroup(v9),
                        localize = a2.localize,
                    }
                )
            end)
            u2[a1] = v1

            return v1
        end

        return {
            getEnvelopes = Signals.createComputed(function(a1_2)
                -- Line: 117
                -- upvalues: a1 (val), a2 (val), u2 (val), Signals (upval), GetConversationMessageStore (upval)
                -- upvalues: u66 (upval), getReplyQuote (upval), u11 (val), resolveNameInfos (upval)
                -- upvalues: isSameNameInfo (upval), buildMessageEnvelopes (upval), getLocalUserId (upval), u10 (val)
                local v1
                local v2 = {}
                local v3 = 0

                for i, j in a1(a1_2) do
                    if 0 < a2.maxMessages and a2.maxMessages <= v3 then
                        break
                    end

                    v1 = u2[j]

                    if v1 == nil then
                        v1 = Signals.createComputed(function(a1)
                            -- Line: 78
                            -- upvalues: GetConversationMessageStore (upval), j (val), u66 (upval)
                            -- upvalues: getReplyQuote (upval), u11 (upval), Signals (upval), resolveNameInfos (upval)
                            -- upvalues: isSameNameInfo (upval), buildMessageEnvelopes (upval), getLocalUserId (upval)
                            -- upvalues: u10 (upval), a2 (upval)
                            local v1, v2
                            local v3 = GetConversationMessageStore(a1)
                            local v4 = v3.getMessage(j, a1)

                            if v4 == nil then
                                return u66
                            end

                            local v5 = {}

                            if v4.sender_user_id ~= nil then
                                table.insert(v5, v4.sender_user_id)
                            end

                            local replies_to = v4.replies_to
                            local v6 = nil

                            if replies_to ~= nil then
                                if replies_to.sender_user_id ~= nil then
                                    table.insert(v5, replies_to.sender_user_id)
                                end

                                v2 = if not replies_to.id then
                                    nil
                                else
                                    v3.getMessage(replies_to.id, a1)
                                v6 = getReplyQuote(replies_to, v2)
                            end

                            v2 = {}
                            local v7 = nil
                            local v8 = nil
                            local v9 = a1

                            for i, j2 in v5, v7, v8 do
                                v1 = u11[j2]

                                if v1 == nil then
                                    v1 = Signals.createComputed(
                                        function(a1) -- Line: 66; upvalues: resolveNameInfos (upval), j2 (val)
                                            return (resolveNameInfos(
                                                {j2},
                                                a1
                                            ))[j2] or {}
                                        end,
                                        isSameNameInfo
                                    )
                                    u11[j2] = v1
                                end

                                v2[j2] = (v1(v9))
                            end

                            return buildMessageEnvelopes(
                                v4,
                                {
                                    localUserId = getLocalUserId(),
                                    namesByUserId = v2,
                                    sentAtUnixMilliseconds = u10(j, v9),
                                    replyQuote = v6,
                                    isGroup = a2.getIsGroup(v9),
                                    localize = a2.localize,
                                }
                            )
                        end)
                        u2[j] = v1
                    end

                    v1 = v1(v4)

                    if #v1 > 0 then
                        v3 = v3 + 1

                        for k, n in v1 do
                            table.insert(v2, n)
                        end
                    end
                end

                return v2
            end),
        }
    end,
}