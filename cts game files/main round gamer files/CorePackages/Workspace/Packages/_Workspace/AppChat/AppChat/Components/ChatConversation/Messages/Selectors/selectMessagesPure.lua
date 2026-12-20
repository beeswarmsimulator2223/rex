-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.Selectors.selectMessagesPure
-- Decompile time: 5.04 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local getDeepValue = require(AppChat.Utils.getDeepValue)
local Cryo = require(Parent.Cryo)
local messageSortPredicate = require(AppChat.Components.ChatConversation.Utils.messageSortPredicate)
local filterForLinksWithPolicy = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local populateMessageWithState = require(AppChat.Conversations.populateMessageWithState)

require(Parent.AppChatNetworking)

return function(a1, a2)
    -- Line: 83
    -- upvalues: getDeepValue (val), Cryo (val), messageSortPredicate (val), filterForLinksWithPolicy (val)
    -- upvalues: populateMessageWithState (val)
    -- types: a2: table
    local id, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local conversation = a1.conversation

    if not conversation then
        return {
            itemList = {},
            previousMessagesState = a2.previousMessagesState,
            previousSendingMessagesState = a2.previousSendingMessagesState,
            previousMessagesResult = a2.previousMessagesResult,
        }
    end

    local messages = conversation.messages
    local sendingMessages = conversation.sendingMessages
    local conversationId = a1.conversationId
    local v10 = a2.previousMessagesState[conversationId]
    local v11 = a2.previousSendingMessagesState[conversationId]
    local v12 = a2.previousMessagesResult[conversationId]

    if not messages then
        return {
            itemList = v12 or {},
            previousMessagesState = a2.previousMessagesState,
            previousSendingMessagesState = a2.previousSendingMessagesState,
            previousMessagesResult = a2.previousMessagesResult,
        }
    end

    if messages == v10 and sendingMessages == v11 then
        return {
            itemList = v12 or {},
            previousMessagesState = a2.previousMessagesState,
            previousSendingMessagesState = a2.previousSendingMessagesState,
            previousMessagesResult = a2.previousMessagesResult,
        }
    end

    local v13 = Cryo.List.sort(
        Cryo.Dictionary.values(
            (Cryo.Dictionary.join(
                getDeepValue(messages, "values"),
                if not sendingMessages then {} else getDeepValue(sendingMessages, "values")
            ))
        ),
        messageSortPredicate
    )
    local v14 = {}
    local v15 = nil
    local v16 = nil
    local v17, v18 = a2, a1

    for i, j in v13, v15, v16 do
        v2 = not not v1[j.id]
        v3 = filterForLinksWithPolicy(j)
        v4 = nil
        v5 = nil

        for k, n in v3, v4, v5 do
            v6 = v3[k + 1] or v13[i + 1]
            v7 = {Users = v18.Users, LocalUserId = v18.localUserId}
            id = j.id
            v9 = v14[#v14]
            v8 = populateMessageWithState(v7, n, id, conversation, v9, v2, v6)
            v8.stable_key = ("%*_%*"):format(v8.stableKey or v8.messageId, k)

            table.insert(v14, v8)
        end
    end

    local v19 = table.clone(v17.previousMessagesState)
    v15 = table.clone(v17.previousSendingMessagesState)
    v16 = table.clone(v17.previousMessagesResult)
    v19[conversationId] = messages
    v15[conversationId] = sendingMessages
    v16[conversationId] = (Cryo.List.reverse(v14))

    return {
        itemList = v16[conversationId],
        previousMessagesState = v19,
        previousSendingMessagesState = v15,
        previousMessagesResult = v16,
    }
end