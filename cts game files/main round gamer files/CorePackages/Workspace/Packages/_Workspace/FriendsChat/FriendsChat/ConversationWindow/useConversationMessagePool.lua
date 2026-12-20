-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useConversationMessagePool
-- Decompile time: 6.42 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local useMessagePool = (require(Parent.ChatUIPrimitives)).useMessagePool
local useMessageDisplayStore = require(script.Parent.Parent.Message.MessageDisplayStore.useMessageDisplayStore)
local FriendsChatTextMessage = require(script.Parent.Parent.Message.FriendsChatTextMessage)
local FriendsChatOsaSystemMessage = require(script.Parent.FriendsChatOsaSystemMessage)
local getOsaParticipantUserId = require(script.Parent.getOsaParticipantUserId)
local useLocalize = require(script.Parent.Parent.Utils.useLocalize)
local u60 = React.createElement(
    "UIListLayout",
    {SortOrder = Enum.SortOrder.LayoutOrder}
)

return function(a1)
    -- Line: 47
    -- upvalues: React (val), GetConversationMessageListStore (val), useLocalize (val), useMessageDisplayStore (val)
    -- upvalues: FriendsChatTextMessage (val), useMessagePool (val), Signals (val), u60 (val)
    -- upvalues: GetConversationStore (val), getOsaParticipantUserId (val), FriendsChatOsaSystemMessage (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local shouldReadMessages = a1.shouldReadMessages
    local v1 = {conversationId, shouldReadMessages}
    local v2 = React.useMemo(
        function()
            -- Line: 56
            -- upvalues: shouldReadMessages (val), GetConversationMessageListStore (upval), conversationId (val)
            if not shouldReadMessages then
                return function() -- Line: 58
                    return {}
                end
            end

            return function(a1) -- Line: 62; upvalues: GetConversationMessageListStore (upval), conversationId (upval)
                return GetConversationMessageListStore(a1).getOrderedIds(conversationId, a1)
            end
        end,
        v1
    )
    local u11 = useLocalize()
    local u15 = useMessageDisplayStore(v2, conversationId)
    local useCallback = React.useCallback
    local v3 = {
        u15,
        a1.chatWindowSettings,
        a1.textTransparency,
        a1.isSpatialUIEnabled,
        u11,
    }
    local u29 = useMessagePool({
        maxSlots = 50,
        messageIdsSignal = u15.getDisplayIds,
        createSlotElement = useCallback(
            function(a1_2)
                -- Line: 78
                -- upvalues: React (upval), FriendsChatTextMessage (upval), u15 (val), a1 (val), u11 (val)
                return React.createElement(
                    FriendsChatTextMessage,
                    {
                        getDisplayId = a1_2.getMessageId,
                        getDisplayFromId = u15.getDisplayFromId,
                        getMessageIdFromDisplayId = u15.getMessageIdFromDisplayId,
                        getLayoutOrder = a1_2.getLayoutOrder,
                        chatWindowSettings = a1.chatWindowSettings,
                        textTransparency = a1.textTransparency,
                        isSpatialUIEnabled = a1.isSpatialUIEnabled,
                        localize = u11,
                    }
                )
            end,
            v3
        ),
    })

    return (React.useMemo(
        function()
            -- Line: 108
            -- upvalues: Signals (upval), u29 (val), u60 (upval), GetConversationStore (upval), conversationId (val)
            -- upvalues: getOsaParticipantUserId (upval), React (upval), FriendsChatOsaSystemMessage (upval), a1 (val)
            -- upvalues: u11 (val)
            return Signals.createComputed(function(a1_2)
                -- Line: 109
                -- upvalues: u29 (upval), u60 (upval), GetConversationStore (upval), conversationId (upval)
                -- upvalues: getOsaParticipantUserId (upval), React (upval), FriendsChatOsaSystemMessage (upval)
                -- upvalues: a1 (upval), u11 (upval)
                local v1 = table.clone(u29(a1_2))
                v1["$layout"] = u60
                local v2 = GetConversationStore(a1_2).getConversation(conversationId, a1_2)
                local v3 = getOsaParticipantUserId(v2)

                if v3 then
                    local v4 = ("osa-system-message-%*"):format(conversationId)
                    v1[v4] = (React.createElement(
                        FriendsChatOsaSystemMessage,
                        {
                            conversationId = conversationId,
                            userId = v3,
                            chatWindowSettings = a1.chatWindowSettings,
                            textTransparency = a1.textTransparency,
                            isSpatialUIEnabled = a1.isSpatialUIEnabled,
                            localize = u11,
                        }
                    ))
                end

                return v1
            end)
        end,
        {
            u29,
            conversationId,
            a1.chatWindowSettings,
            a1.textTransparency,
            a1.isSpatialUIEnabled,
            u11,
        }
    ))
end