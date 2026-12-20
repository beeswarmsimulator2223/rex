-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Logger
-- Decompile time: 1.05 ms

local AppChat = script:FindFirstAncestor("AppChat")
local v1 = require(AppChat.Logger):new("RoactChat.ChatConversation")

v1:setContext({screen = "ChatConversation"})

return v1