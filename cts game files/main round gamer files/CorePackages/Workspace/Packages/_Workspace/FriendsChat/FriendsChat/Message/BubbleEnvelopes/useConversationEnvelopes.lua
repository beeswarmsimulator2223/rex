-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.BubbleEnvelopes.useConversationEnvelopes
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local FIntFriendsChatBubbleMaxMessages = require(script.Parent.Parent.Parent.Flags.FIntFriendsChatBubbleMaxMessages)
local createGetIsGroup = require(script.Parent.Parent.MessageDisplayStore.createGetIsGroup)
local useLocalize = require(script.Parent.Parent.Parent.Utils.useLocalize)
local createConversationEnvelopes = require(script.Parent.createConversationEnvelopes)

return function(a1)
    -- Line: 26
    -- upvalues: useLocalize (val), React (val), GetConversationMessageListStore (val)
    -- upvalues: createConversationEnvelopes (val), FIntFriendsChatBubbleMaxMessages (val), createGetIsGroup (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local shouldReadMessages = a1.shouldReadMessages
    local u4 = useLocalize()

    return React.useMemo(
        function()
            -- Line: 31
            -- upvalues: shouldReadMessages (val), GetConversationMessageListStore (upval), conversationId (val)
            -- upvalues: createConversationEnvelopes (upval), u4 (val), FIntFriendsChatBubbleMaxMessages (upval)
            -- upvalues: createGetIsGroup (upval)
            return createConversationEnvelopes.create(
                function(a1)
                    -- Line: 32
                    -- upvalues: shouldReadMessages (upval), GetConversationMessageListStore (upval)
                    -- upvalues: conversationId (upval)
                    if not shouldReadMessages then
                        return {}
                    end

                    return GetConversationMessageListStore(a1).getOrderedIds(conversationId, a1)
                end,
                {
                    localize = u4,
                    maxMessages = FIntFriendsChatBubbleMaxMessages,
                    getIsGroup = createGetIsGroup(conversationId),
                }
            )
        end,
        {conversationId, shouldReadMessages, u4}
    )
end