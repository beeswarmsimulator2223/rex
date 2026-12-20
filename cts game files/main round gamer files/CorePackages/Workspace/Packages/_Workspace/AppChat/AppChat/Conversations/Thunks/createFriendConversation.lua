-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.createFriendConversation
-- Decompile time: 2.40 ms

local AppChat = script:FindFirstAncestor("AppChat")
local u12 = (require(AppChat.Logger)):new(script.Name)
local createConversation = require(script.Parent.createConversation)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)

require(AppChat.Models.ConversationChannels)

local FriendConversationCreated = require(AppChat.Conversations.Actions.FriendConversationCreated)

return function(a1, a2)
    -- Line: 9
    -- upvalues: u12 (val), getOtherParticipants (val), createConversation (val), FriendConversationCreated (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 10
        -- upvalues: a1 (val), u12 (upval), getOtherParticipants (upval), createConversation (upval), a2 (val)
        -- upvalues: FriendConversationCreated (upval)
        local v1 = a1_2:getState()
        local v2 = v1.ChatAppReducer.Conversations[a1]

        if not v2 then
            u12:error("Could not find friendConversationId {} in store state. Unable to create converstation.", a1)
            return
        end

        local v3 = getOtherParticipants(v2, v1.LocalUserId)

        if #v3 > 1 then
            u12:error("friendConversationId {} has more than 2 participants. Unable to create one-to-one conversation.", a1)
            return
        end

        local v4 = tostring(v3[1])

        return (a1_2:dispatch(
            (createConversation(
                "one_to_one",
                {v4},
                a2,
                "userSentMessageToFriendPlaceholder"
            ))
        )):tap(function(a1_3) -- Line: 41; upvalues: a1_2 (val), FriendConversationCreated (upval), a1 (upval)
            a1_2:dispatch(
                (FriendConversationCreated({newConversationId = a1_3.id, oldFriendConversationId = a1}))
            )
        end)
    end
end