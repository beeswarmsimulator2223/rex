-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.reloadAllMessages
-- Decompile time: 1.47 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)
local reloadMessagesForConversations = require(script.Parent.reloadMessagesForConversations)

return function() -- Line: 7; upvalues: reloadMessagesForConversations (val), Cryo (val)
    return function(a1) -- Line: 8; upvalues: reloadMessagesForConversations (upval), Cryo (upval)
        local Conversations = (a1:getState()).ChatAppReducer.Conversations
        return a1:dispatch((reloadMessagesForConversations((Cryo.Dictionary.keys(Conversations)))))
    end
end