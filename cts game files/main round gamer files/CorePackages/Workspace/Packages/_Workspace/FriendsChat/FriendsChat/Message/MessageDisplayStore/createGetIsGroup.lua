-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.createGetIsGroup
-- Decompile time: 1.06 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Signals = require(Parent.Signals)
local Conversation = require(Parent.AppChat.Conversation)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)

return function(a1)
    -- Line: 9
    -- upvalues: Signals (val), GetConversationStore (val), Conversation (val)
    -- types: a1: string?
    return Signals.createComputed(function(a1_2)
        -- Line: 10
        -- upvalues: a1 (val), GetConversationStore (upval), Conversation (upval)
        if a1 == nil then
            return false
        end

        local v1 = GetConversationStore(a1_2).getConversation(a1, a1_2)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
        end

        return v2
    end)
end