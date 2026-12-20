-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.createConversation
-- Decompile time: 1.48 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)

require(AppChat.Models.ConversationChannels)

local parseNewConversationResponse = require(script.Parent.Parent.parseNewConversationResponse)

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: AppChatNetworking (val), parseNewConversationResponse (val)
    -- types: a2: table, a4: string?
    return function(a1_2)
        -- Line: 22
        -- upvalues: AppChatNetworking (upval), a1 (val), a2 (val), parseNewConversationResponse (upval), a3 (val)
        -- upvalues: a4 (val)
        return (a1_2:dispatch((AppChatNetworking.rodux.CreateConversation.API(a1, a2)))):andThen(function(a1)
            -- Line: 25
            -- upvalues: parseNewConversationResponse (upval), a3 (upval), a4 (upval)
            return parseNewConversationResponse(a1.responseBody.conversations and a1.responseBody.conversations[1], a3, a4)
        end)
    end
end