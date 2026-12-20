-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Messages.Thunks.sendTextMessage
-- Decompile time: 0.79 ms

local AppChat = script:FindFirstAncestor("AppChat")
local SendTextMessage = require(AppChat.Conversations.Thunks.SendTextMessage)
local u17 = (require(AppChat.Logger)):new(script.Name)

return function(...) -- Line: 5; upvalues: u17 (val), SendTextMessage (val)
    u17:info("Sending text message")
    return SendTextMessage(...)
end