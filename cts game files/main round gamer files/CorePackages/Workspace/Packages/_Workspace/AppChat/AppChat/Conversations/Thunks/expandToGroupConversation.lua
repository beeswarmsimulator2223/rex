-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.expandToGroupConversation
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local parseNewConversationResponse = require(script.Parent.Parent.parseNewConversationResponse)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: AppChatNetworking (val), parseNewConversationResponse (val)
    -- types: a1: string, a2: table
    return function(a1_2)
        -- Line: 8
        -- upvalues: AppChatNetworking (upval), a1 (val), a2 (val), parseNewConversationResponse (upval), a3 (val)
        return (a1_2:dispatch((AppChatNetworking.rodux.ExpandToGroupConversation.API(a1, a2)))):andThen(function(a1)
            -- Line: 11
            -- upvalues: parseNewConversationResponse (upval), a3 (upval)
            return parseNewConversationResponse(a1.responseBody.new_conversation, a3, "userExpandedToGroupConversation")
        end)
    end
end