-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.reloadMessagesForConversations
-- Decompile time: 2.49 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)

require(AppChat.Models.ConversationChannels)

local ReloadedMessagesForConversations = require(AppChat.Conversations.Actions.ReloadedMessagesForConversations)
local multiGetConversationDetails = require(AppChat.Conversations.Thunks.multiGetConversationDetails)

return function(a1)
    -- Line: 10
    -- upvalues: Cryo (val), Promise (val), ReloadedMessagesForConversations (val), multiGetConversationDetails (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 11
        -- upvalues: Cryo (upval), a1 (val), Promise (upval), ReloadedMessagesForConversations (upval)
        -- upvalues: multiGetConversationDetails (upval)
        local Conversations = (a1_2:getState()).ChatAppReducer.Conversations
        local v1 = Cryo.List.filter(
            a1,
            function(a1) -- Line: 15; upvalues: Conversations (val)
                local v1 = Conversations[a1]

                if v1 and v1.source == "channels" then
                    return true
                end

                return false
            end
        )

        if #v1 == 0 then
            return Promise.resolve()
        end

        a1_2:dispatch((ReloadedMessagesForConversations(v1)))

        return a1_2:dispatch((multiGetConversationDetails(v1)))
    end
end