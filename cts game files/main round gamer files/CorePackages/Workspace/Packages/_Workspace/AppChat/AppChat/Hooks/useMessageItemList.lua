-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useMessageItemList
-- Decompile time: 90.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local DateTime = require(Parent.Time).DateTime
local filterForLinksWithPolicy = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local populateMessageWithState = require(AppChat.Conversations.populateMessageWithState)
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)

require(AppChat.MessageData.Types)

local Enums = require(AppChat.MessageData.Enums)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local FFlagAppChatIncrementalMessageItemList = require(AppChat.Flags.FFlagAppChatIncrementalMessageItemList)
local FFlagAppChatParseMessageTimestampsOnce = require(AppChat.Flags.FFlagAppChatParseMessageTimestampsOnce)
local FFlagAppChatFixMessageItemListStaleRefs = require(AppChat.Flags.FFlagAppChatFixMessageItemListStaleRefs)
local FFlagAppChatMessageItemListCurrentOnSwitch = require(AppChat.Flags.FFlagAppChatMessageItemListCurrentOnSwitch)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local MessageStatus = Enums.MessageStatus
local MessageType = Enums.MessageType

local function toLuaDateTime(a1) -- Line: 37; upvalues: DateTime (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local success, err = pcall(function() -- Line: 41; upvalues: DateTime (upval), a1 (val)
            return DateTime.fromIsoDate(a1)
        end)

        if success then
            return err
        end

        return nil
    end

    return nil
end

local function toLuaDateTimeFromMessage(a1) -- Line: 51; upvalues: DateTime (val)
    local createdAtUnixMillis = a1.createdAtUnixMillis

    if createdAtUnixMillis ~= nil then
        return DateTime.fromUnixTimestampMillis(createdAtUnixMillis)
    end

    local created_at = a1.created_at

    if created_at ~= nil and created_at ~= "" then
        local success, err = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at (val)
            return DateTime.fromIsoDate(created_at)
        end)

        if success then
            return err
        end

        return nil
    end

    return nil
end

local function buildLegacyRepliesTo(a1, a2)
    -- Line: 62
    -- upvalues: Cryo (val), FFlagAppChatParseMessageTimestampsOnce (val), DateTime (val), MessageType (val)
    -- types: a2: table
    local v1
    local replies_to = a1.replies_to

    if replies_to == nil then
        return nil
    end

    local v2 = a2[replies_to.id]

    if v2 ~= nil then
        local v3
        local join = Cryo.Dictionary.join
        local v4 = {senderTargetId = tostring(v2.sender_user_id)}

        if not FFlagAppChatParseMessageTimestampsOnce then
            local created_at_2 = v2.created_at

            if created_at_2 == nil then
                v3 = nil
            elseif created_at_2 ~= "" then
                local success_2, err_2 = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at_2 (val)
                    return DateTime.fromIsoDate(created_at_2)
                end)
                v3 = if not success_2 then nil else err_2
            else
                v3 = nil
            end
        else
            local createdAtUnixMillis = v2.createdAtUnixMillis

            if createdAtUnixMillis ~= nil then
                v3 = DateTime.fromUnixTimestampMillis(createdAtUnixMillis)
            else
                local created_at = v2.created_at

                if created_at == nil then
                    v3 = nil
                elseif created_at ~= "" then
                    local success, err = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at (val)
                        return DateTime.fromIsoDate(created_at)
                    end)
                    v3 = if not success then nil else err
                else
                    v3 = nil
                end
            end
        end

        v4.sent = v3
        v4.messageType = if v2.type ~= MessageType.System then "PlainText" else "System"

        return join(v2, v4)
    end

    local v5 = {id = replies_to.id, content = replies_to.content}
    v5.messageType = if replies_to.type ~= MessageType.System then "PlainText" else "System"
    v5.senderTargetId = tostring(replies_to.sender_user_id)

    if not FFlagAppChatParseMessageTimestampsOnce then
        local created_at_4 = replies_to.created_at

        if created_at_4 == nil then
            v1 = nil
        elseif created_at_4 ~= "" then
            local success_4, err_4 = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at_4 (val)
                return DateTime.fromIsoDate(created_at_4)
            end)
            v1 = if not success_4 then nil else err_4
        else
            v1 = nil
        end
    else
        local createdAtUnixMillis_2 = replies_to.createdAtUnixMillis

        if createdAtUnixMillis_2 ~= nil then
            v1 = DateTime.fromUnixTimestampMillis(createdAtUnixMillis_2)
        else
            local created_at_3 = replies_to.created_at

            if created_at_3 == nil then
                v1 = nil
            elseif created_at_3 ~= "" then
                local success_3, err_3 = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at_3 (val)
                    return DateTime.fromIsoDate(created_at_3)
                end)
                v1 = if not success_3 then nil else err_3
            else
                v1 = nil
            end
        end
    end

    v5.sent = v1

    return v5
end

local function toLegacyMessage(a1, a2)
    -- Line: 93
    -- upvalues: MessageType (val), Cryo (val), FFlagAppChatParseMessageTimestampsOnce (val), DateTime (val)
    -- upvalues: MessageStatus (val), buildLegacyRepliesTo (val)
    -- types: a2: table
    local v1
    local v2 = if a1.type ~= MessageType.System then "PlainText" else "System"
    local join = Cryo.Dictionary.join
    local v3 = {
        senderTargetId = tostring(a1.sender_user_id),
        senderType = a1.type,
        messageType = a1.messageType or v2,
    }

    if not FFlagAppChatParseMessageTimestampsOnce then
        local created_at_2 = a1.created_at

        if created_at_2 == nil then
            v1 = nil
        elseif created_at_2 ~= "" then
            local success_2, err_2 = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at_2 (val)
                return DateTime.fromIsoDate(created_at_2)
            end)
            v1 = if not success_2 then nil else err_2
        else
            v1 = nil
        end
    else
        local createdAtUnixMillis = a1.createdAtUnixMillis

        if createdAtUnixMillis ~= nil then
            v1 = DateTime.fromUnixTimestampMillis(createdAtUnixMillis)
        else
            local created_at = a1.created_at

            if created_at == nil then
                v1 = nil
            elseif created_at ~= "" then
                local success, err = pcall(function() -- Line: 41; upvalues: DateTime (upval), created_at (val)
                    return DateTime.fromIsoDate(created_at)
                end)
                v1 = if not success then nil else err
            else
                v1 = nil
            end
        end
    end

    v3.sent = v1
    v3.moderationType = a1.moderation_type
    v3.moderated = a1.status == MessageStatus.Moderated
    v3.failed = a1.status == MessageStatus.Failed
    v3.isSending = a1.status == MessageStatus.Pending
    v3.filteredForReceivers = a1.filtered_for_receivers
    v3.contentToDisplay = a1.content_to_display
    v3.repliesTo = buildLegacyRepliesTo(a1, a2)

    return join(a1, v3)
end

local function applyGroupedVariant(a1, a2) -- Line: 113; upvalues: Enums (val); types: a2: string?
    if a2 == nil then
        return a1
    end

    local GroupedMessageVariant = Enums.GroupedMessageVariant

    if a2 == GroupedMessageVariant.Single then
        a1.isNewSender = true
        a1.isLastMessageInMessageGroup = true

        return a1
    end

    if a2 == GroupedMessageVariant.First then
        a1.isNewSender = true
        a1.isLastMessageInMessageGroup = false

        return a1
    end

    if a2 == GroupedMessageVariant.Middle then
        a1.isNewSender = false
        a1.isLastMessageInMessageGroup = false

        return a1
    end

    if a2 == GroupedMessageVariant.Last then
        a1.isNewSender = false
        a1.isLastMessageInMessageGroup = true
    end

    return a1
end

local function buildPopulatedMessage(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 137
    -- upvalues: populateMessageWithState (val), Enums (val)
    -- types: a2: string?, a7: string, a8: number
    local v1 = populateMessageWithState(
        {Users = a6, LocalUserId = a7},
        a1,
        a1.id,
        a5,
        a3,
        a1.isSending == true,
        a4
    )

    if a2 ~= nil then
        local GroupedMessageVariant = Enums.GroupedMessageVariant

        if a2 == GroupedMessageVariant.Single then
            v1.isNewSender = true
            v1.isLastMessageInMessageGroup = true
        elseif a2 == GroupedMessageVariant.First then
            v1.isNewSender = true
            v1.isLastMessageInMessageGroup = false
        elseif a2 == GroupedMessageVariant.Middle then
            v1.isNewSender = false
            v1.isLastMessageInMessageGroup = false
        elseif a2 == GroupedMessageVariant.Last then
            v1.isNewSender = false
            v1.isLastMessageInMessageGroup = true
        end
    end

    v1.stable_key = ("%*_%*"):format(v1.stableKey or v1.messageId, a8)

    return v1
end

local function buildMessageRows(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 168
    -- upvalues: filterForLinksWithPolicy (val), buildPopulatedMessage (val)
    -- types: a4: string?, a7: string
    local v1, v2, v3
    local v4 = filterForLinksWithPolicy(a1)
    local v5 = table.create(#v4)
    local v6 = nil
    local v7 = nil
    local v8, v9, v10 = a2, a4, a3

    for i, j in v4, v6, v7 do
        v1 = v4[i + 1] or v8
        v2 = if #v4 ~= 1 then nil else v9
        v3 = buildPopulatedMessage(j, v2, v10, v1, v11, v12, v13, i)

        table.insert(v5, v3)

        v10 = v3
    end

    return v5
end

local function buildMessageItemList(a1, a2, a3, a4, a5, a6)
    -- Line: 208
    -- upvalues: Cryo (val), toLegacyMessage (val), buildMessageRows (val)
    -- types: a1: table, a2: table, a3: function, a6: string
    if #a1 ~= 0 and a4 ~= nil then
        local v1, v2
        local v3 = Cryo.List.filterMap(
            a1,
            function(a1) -- Line: 220; upvalues: a2 (val), toLegacyMessage (upval)
                local v1 = a2[a1]

                if v1 == nil then
                    return nil
                end

                return toLegacyMessage(v1, a2)
            end
        )
        local v4 = {}
        local v5 = nil

        for i = #v3, 1, -1 do
            v1 = v3[i]
            v2 = buildMessageRows(v1, if i <= 1 then nil else v3[i - 1], v5, v6(v1.id), v7, v8, v9)

            for j, k in v2 do
                table.insert(v4, k)
            end

            v5 = v2[#v2] or v5
        end

        return Cryo.List.reverse(v4)
    end

    return {}
end

local function createIncrementalMessageItemList()
    -- Line: 273
    -- upvalues: toLegacyMessage (val), buildMessageRows (val)
    local u0 = {}
    local u1 = {}
    local u2 = 0
    local u3 = nil
    local u4 = nil
    local u5 = nil

    return function(a1, a2, a3, a4, a5, a6)
        -- Line: 281
        -- upvalues: u0 (ref), u2 (ref), u1 (ref), u3 (ref), u4 (ref), u5 (ref), toLegacyMessage (upval)
        -- upvalues: buildMessageRows (upval)
        -- types: a1: table, a2: table, a3: function, a6: string
        local getLegacyMessage, getReplyTarget, legacyMessage, legacyMessage_2, replyTarget, replyTarget_2, rows,
            u422, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22,
            v23, v24
        local dispatch = 0

        while true do
            if dispatch < 8 then
                if dispatch < 4 then
                    if dispatch < 2 then
                        dispatch = if dispatch < 1 then
                            if #a1 == 0 then 2 else 1
                        else
                            if a4 ~= nil then 5 else 2
                    elseif dispatch < 3 then
                        u0 = {}
                        u2 = 0
                        dispatch = if not (#u1 > 0) then 4 else 3
                    else
                        u1 = {}
                        dispatch = 4
                    end
                elseif not (dispatch < 6) then
                    dispatch = if dispatch < 7 then
                        if a4.conversationType ~= u4 then 8 else 7
                    else
                        if a6 == u5 then 9 else 8
                elseif dispatch < 5 then
                    return u1
                else
                    dispatch = if a4.id ~= u3 then 8 else 6
                end
            elseif dispatch < 60 then
                if dispatch < 13 then
                    if dispatch < 9 then
                        u0 = {}
                        u3 = a4.id
                        u4 = a4.conversationType
                        u5 = a6
                        dispatch = 9
                    else
                        v21 = {}
                        v22 = a1
                        v23 = nil
                        v24 = nil
                        local dispatchExit = nil

                        for n, m in v22, v23, v24 do
                            local dispatch2 = 10

                            while true do
                                if not (dispatch2 < 11) then
                                    table.insert(v21, v3)
                                    break
                                end

                                v3 = a2[m]

                                if v3 == nil then
                                    break
                                else
                                    dispatch2 = 11
                                end
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 13
                    end
                elseif dispatch < 59 then
                    function getReplyTarget(a1) -- Line: 317; upvalues: a2 (val)
                        if a1.replies_to ~= nil then
                            return a2[a1.replies_to.id]
                        end

                        return nil
                    end

                    u422 = {}

                    function getLegacyMessage(a1)
                        -- Line: 322
                        -- upvalues: u422 (val), u0 (upval), a2 (val), toLegacyMessage (upval)
                        local legacyMessage
                        local v1 = u422[a1.id]

                        if v1 ~= nil then
                            return v1
                        end

                        local v2 = u0[a1.id]

                        if v2 == nil or v2.message ~= a1 then
                            legacyMessage = toLegacyMessage(a1, a2)
                        else
                            local replyTarget = v2.replyTarget
                            legacyMessage = if replyTarget
                                ~= (if a1.replies_to == nil then nil else a2[a1.replies_to.id]) then
                                toLegacyMessage(a1, a2)
                            else
                                v2.legacyMessage
                        end

                        u422[a1.id] = legacyMessage

                        return legacyMessage
                    end

                    v1 = {}
                    v2 = false
                    v3 = nil
                    v4 = 0
                    local dispatchExit2 = nil

                    for i5 = #v21, 1, -1 do
                        local dispatch3 = 14

                        while true do
                            if dispatch3 < 36 then
                                if dispatch3 < 25 then
                                    if dispatch3 < 19 then
                                        if dispatch3 < 16 then
                                            if dispatch3 < 15 then
                                                v8 = v21[i5]
                                                v9 = v21[i5 + 1]
                                                v10 = v21[i5 - 1]
                                                dispatch3 = if v8.replies_to == nil then 16 else 15
                                            else
                                                v11 = a2[v8.replies_to.id]
                                                dispatch3 = 17
                                            end
                                        elseif dispatch3 < 17 then
                                            v11 = nil
                                            dispatch3 = 17
                                        elseif dispatch3 < 18 then
                                            v12 = a3(v8.id)
                                            v13 = false
                                            dispatch3 = if a5 == nil then 21 else 18
                                        else
                                            dispatch3 = if a5[tostring(v8.sender_user_id)] ~= nil then
                                                20
                                            else
                                                19
                                        end
                                    elseif dispatch3 < 22 then
                                        if dispatch3 < 20 then
                                            v13 = false
                                            dispatch3 = 21
                                        elseif dispatch3 < 21 then
                                            v13 = true
                                            dispatch3 = 21
                                        else
                                            v14 = false
                                            dispatch3 = if v9 ~= nil then 25 else 22
                                        end
                                    elseif dispatch3 < 23 then
                                        dispatch3 = if a4.fetchedOldestMessage == true then 24 else 23
                                    else
                                        v14 = not (dispatch3 < 24)
                                        dispatch3 = 25
                                    end
                                elseif dispatch3 < 30 then
                                    if not (dispatch3 < 27) then
                                        dispatch3 = if dispatch3 < 28 then
                                            if v15.replyTarget ~= v11 then 33 else 28
                                        else
                                            if dispatch3 < 29 then
                                                if v15.olderMessage ~= v9 then 33 else 29
                                            else
                                                if v15.newerMessage ~= v10 then 33 else 30
                                    elseif dispatch3 < 26 then
                                        v15 = u0[v8.id]
                                        dispatch3 = if v15 == nil then 33 else 26
                                    else
                                        dispatch3 = if v15.message ~= v8 then 33 else 27
                                    end
                                elseif dispatch3 < 33 then
                                    if dispatch3 < 31 then
                                        dispatch3 = if v15.groupedVariant ~= v12 then 33 else 31
                                    elseif dispatch3 < 32 then
                                        dispatch3 = if v15.hasSender ~= v13 then 33 else 32
                                    elseif v15.showsOldestDateTime == v14 then
                                        break
                                    else
                                        dispatch3 = 33
                                    end
                                elseif dispatch3 < 34 then
                                    v2 = true
                                    legacyMessage = u422[v8.id]
                                    dispatch3 = if legacyMessage == nil then 35 else 34
                                elseif dispatch3 < 35 then
                                    dispatch3 = 44
                                else
                                    v17 = u0[v8.id]
                                    dispatch3 = if v17 == nil then 42 else 36
                                end
                            elseif dispatch3 < 47 then
                                if dispatch3 < 41 then
                                    if dispatch3 < 38 then
                                        if dispatch3 < 37 then
                                            dispatch3 = if v17.message ~= v8 then 42 else 37
                                        else
                                            replyTarget = v17.replyTarget
                                            dispatch3 = if v8.replies_to == nil then 39 else 38
                                        end
                                    elseif dispatch3 < 39 then
                                        v19 = a2[v8.replies_to.id]
                                        dispatch3 = 40
                                    elseif dispatch3 < 40 then
                                        v19 = nil
                                        dispatch3 = 40
                                    else
                                        dispatch3 = if replyTarget ~= v19 then 42 else 41
                                    end
                                elseif dispatch3 < 44 then
                                    if dispatch3 < 42 then
                                        legacyMessage = v17.legacyMessage
                                        dispatch3 = 43
                                    elseif dispatch3 < 43 then
                                        legacyMessage = toLegacyMessage(v8, a2)
                                        dispatch3 = 43
                                    else
                                        u422[v8.id] = legacyMessage
                                        dispatch3 = 44
                                    end
                                elseif dispatch3 < 45 then
                                    dispatch3 = if v10 == nil then 56 else 45
                                elseif dispatch3 < 46 then
                                    legacyMessage_2 = u422[v10.id]
                                    dispatch3 = if legacyMessage_2 == nil then 47 else 46
                                else
                                    dispatch3 = 57
                                end
                            elseif dispatch3 < 52 then
                                if dispatch3 < 49 then
                                    if dispatch3 < 48 then
                                        v18 = u0[v10.id]
                                        dispatch3 = if v18 == nil then 54 else 48
                                    else
                                        dispatch3 = if v18.message ~= v10 then 54 else 49
                                    end
                                elseif dispatch3 < 50 then
                                    replyTarget_2 = v18.replyTarget
                                    dispatch3 = if v10.replies_to == nil then 51 else 50
                                else
                                    v20 = if dispatch3 < 51 then a2[v10.replies_to.id] else nil
                                    dispatch3 = 52
                                end
                            elseif dispatch3 < 55 then
                                if dispatch3 < 53 then
                                    dispatch3 = if replyTarget_2 ~= v20 then 54 else 53
                                else
                                    legacyMessage_2 = if dispatch3 < 54 then
                                        v18.legacyMessage
                                    else
                                        toLegacyMessage(v10, a2)
                                    dispatch3 = 55
                                end
                            else
                                if dispatch3 < 56 then
                                    u422[v10.id] = legacyMessage_2
                                else
                                    if not (dispatch3 < 57) then
                                        v15 = {
                                            message = v8,
                                            replyTarget = v11,
                                            legacyMessage = legacyMessage,
                                            olderMessage = v9,
                                            newerMessage = v10,
                                            groupedVariant = v12,
                                            hasSender = v13,
                                            showsOldestDateTime = v14,
                                            rows = buildMessageRows(legacyMessage, legacyMessage_2, v3, v12, a4, a5, a6),
                                        }
                                        break
                                    end

                                    legacyMessage_2 = nil
                                end

                                dispatch3 = 57
                            end
                        end

                        if dispatchExit2 then
                            break
                        end

                        v16 = v15
                        v1[v8.id] = v16
                        v4 = v4 + #v16.rows
                        v3 = v16.rows[#v16.rows] or v3
                    end

                    if not dispatchExit2 then end

                    dispatch = 59
                else
                    u0 = v1
                    dispatch = if v2 then 62 else 60
                end
            elseif dispatch < 62 then
                if not (dispatch < 61) then
                    return u1
                end

                dispatch = if #v21 ~= u2 then 62 else 61
            else
                if not (dispatch < 66) then
                    u1 = v5
                    return v5
                end

                u2 = #v21
                v5 = table.create(v4)
                v6 = v21
                v7 = nil
                v8 = nil
                local dispatchExit3 = nil

                for i6, i7 in v6, v7, v8 do
                    local dispatch4 = 63

                    while true do
                        rows = v1[i7.id].rows
                        local dispatchExit4 = nil

                        for i8 = #rows, 1, -1 do
                            table.insert(v5, rows[i8])
                        end

                        if not dispatchExit4 then end

                        break
                    end

                    if dispatchExit3 then
                        break
                    end
                end

                dispatch = 66
            end
        end
    end
end

local function isSameItemListConversation(a1, a2) -- Line: 413
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.id == a2.id then
            v1 = false

            if a1.fetchedOldestMessage == a2.fetchedOldestMessage then
                v1 = a1.conversationType == a2.conversationType
            end
        end

        return v1
    end

    return a1 == a2
end

local function isSameUserIdSet(a1, a2) -- Line: 422; types: a1: table, a2: table
    for i in a1 do
        if not a2[i] then
            return false
        end
    end

    for j in a2 do
        if not a1[j] then
            return false
        end
    end

    return true
end

local function useItemListInputs(a1, a2, a3, a4)
    -- Line: 444
    -- upvalues: React (val), Signals (val), isSameItemListConversation (val), isSameUserIdSet (val)
    -- upvalues: SignalsExperimental (val)
    -- types: a1: string?
    local conversationMessageStore = a4.conversationMessageStore
    local conversationMessageListStore = a4.conversationMessageListStore
    local v1 = {a1, conversationMessageStore, conversationMessageListStore}
    local u13 = React.useMemo(
        function()
            -- Line: 455
            -- upvalues: Signals (upval), a2 (val), isSameItemListConversation (upval), a3 (val), a1 (val)
            -- upvalues: conversationMessageStore (val), conversationMessageListStore (val), isSameUserIdSet (upval)
            local v1, v2 = Signals.createSignal(a2, isSameItemListConversation)
            local u9, v3 = Signals.createSignal(a3)

            return {
                getConversation = v1,
                setConversation = v2,
                getUsers = u9,
                setUsers = v3,
                getKnownSenderIds = Signals.createComputed(
                    function(a1_2)
                        -- Line: 461
                        -- upvalues: u9 (val), a1 (upval), conversationMessageStore (upval)
                        -- upvalues: conversationMessageListStore (upval)
                        local v1 = {}
                        local v2 = u9(a1_2)

                        if a1 ~= nil and v2 ~= nil then
                            local v3, v4
                            local v5 = conversationMessageStore.messages(a1_2)

                            for i, j in conversationMessageListStore.getOrderedIds(a1, a1_2) do
                                v4 = v5[j]

                                if v4 ~= nil then
                                    v3 = tostring(v4.sender_user_id)

                                    if v2[v3] ~= nil then
                                        v1[v3] = true
                                    end
                                end
                            end

                            return v1
                        end

                        return v1
                    end,
                    isSameUserIdSet
                ),
            }
        end,
        v1
    )
    local v2 = {u13, a2, a3}

    React.useLayoutEffect(
        function() -- Line: 489; upvalues: SignalsExperimental (upval), u13 (val), a2 (val), a3 (val)
            SignalsExperimental.batch(function() -- Line: 490; upvalues: u13 (upval), a2 (upval), a3 (upval)
                u13.setConversation(a2)
                u13.setUsers(a3)
            end)
        end,
        v2
    )

    return u13
end

return {
    useMessageItemList = function(a1, a2, a3, a4)
        -- Line: 513
        -- upvalues: React (val), GetConversationMessageViewModelStore (val)
        -- upvalues: FFlagAppChatFixMessageItemListStaleRefs (val), useItemListInputs (val), Signals (val)
        -- upvalues: FFlagAppChatIncrementalMessageItemList (val), createIncrementalMessageItemList (val)
        -- upvalues: buildMessageItemList (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
        -- upvalues: AppChatPerfTracker (val), FFlagAppChatMessageItemListCurrentOnSwitch (val), useSignalState (val)
        -- types: a1: string?, a3: string?
        local u8 = React.useMemo(
            function() -- Line: 514; upvalues: GetConversationMessageViewModelStore (upval)
                return GetConversationMessageViewModelStore(false)
            end,
            {}
        )
        local conversationMessageStore = u8.conversationMessageStore
        local conversationMessageListStore = u8.conversationMessageListStore
        local u14 = React.useRef(a4)
        u14.current = a4
        local u18 = React.useRef(a2)
        u18.current = a2
        local u27 = nil

        if FFlagAppChatFixMessageItemListStaleRefs then
            u27 = useItemListInputs(a1, a4, a2, u8)
        end

        local v1 = {a1, a3, u8, conversationMessageStore, conversationMessageListStore, u27}
        local v2 = React.useMemo(
            function()
                -- Line: 532
                -- upvalues: a1 (val), Signals (upval), FFlagAppChatIncrementalMessageItemList (upval)
                -- upvalues: createIncrementalMessageItemList (upval), buildMessageItemList (upval)
                -- upvalues: conversationMessageListStore (val), conversationMessageStore (val), a3 (val), u14 (val)
                -- upvalues: u18 (val), FFlagAppChatFixMessageItemListStaleRefs (upval), u27 (ref)
                -- upvalues: FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval)
                -- upvalues: AppChatPerfTracker (upval), u8 (val)
                if a1 == nil then
                    return Signals.createComputed(function() -- Line: 534
                        return {}
                    end)
                end

                local u8_2 = if not FFlagAppChatIncrementalMessageItemList then
                    buildMessageItemList
                else
                    createIncrementalMessageItemList()

                return Signals.createComputed(function(a1_2)
                    -- Line: 543
                    -- upvalues: conversationMessageListStore (upval), a1 (upval), conversationMessageStore (upval)
                    -- upvalues: a3 (upval), u14 (upval), u18 (upval), FFlagAppChatFixMessageItemListStaleRefs (upval)
                    -- upvalues: u27 (upval), FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval)
                    -- upvalues: AppChatPerfTracker (upval), u8_2 (val), u8 (upval)
                    local v1, v2
                    local v3 = conversationMessageListStore.getOrderedIds(a1, a1_2)
                    local v4 = conversationMessageStore.messages(a1_2)
                    local v5 = tostring(a3 or "")
                    local current = u14.current
                    local current_2 = u18.current

                    if FFlagAppChatFixMessageItemListStaleRefs then
                        v1 = u27
                        current = v1.getConversation(a1_2)

                        v1.getKnownSenderIds(a1_2)

                        current_2 = v1.getUsers(false)
                    end

                    if current == nil then
                        return {}
                    end

                    v1 = FFlagAppChatPerfTracking
                        and FFlagAppChatMessageTTIMilestones
                            and AppChatPerfTracker.isActive(
                                AppChatPerfTracker.Events.ChatConversationTTI,
                                {conversationId = a1}
                            )

                    if v1 then
                        v2 = {conversationId = a1}
                        AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingStarted.Name, v2)
                        AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingStarted.Name, AppChatPerfTracker.Milestone.DataProcessingStarted.Subphase.DataUpdate, v2)
                    end

                    v2 = u8_2(
                        v3,
                        v4,
                        function(a1_3) -- Line: 581; upvalues: u8 (upval), a1 (upval), a1_2 (val)
                            return u8.getGroupedVariant(a1_3, a1)(a1_2)
                        end,
                        current,
                        current_2,
                        v5
                    )

                    if v1 then
                        local v6 = {conversationId = a1}
                        AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingCompleted.Name, v6)
                        AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingCompleted.Name, AppChatPerfTracker.Milestone.DataProcessingCompleted.Subphase.DataUpdate, v6)
                    end

                    return v2
                end)
            end,
            v1
        )

        if not FFlagAppChatMessageItemListCurrentOnSwitch then
            return (useSignalState(v2))
        end

        useSignalState(v2)

        return (v2(false))
    end,
    buildMessageItemList = buildMessageItemList,
    createIncrementalMessageItemList = createIncrementalMessageItemList,
}