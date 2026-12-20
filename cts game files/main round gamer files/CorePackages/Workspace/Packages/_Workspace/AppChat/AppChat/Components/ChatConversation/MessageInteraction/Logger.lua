-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageInteraction.Logger
-- Decompile time: 2.40 ms

local AppChat = script:FindFirstAncestor("AppChat")
local v1 = (require(AppChat.Logger)):new((script:GetFullName()) .. ":MessageInteraction")

v1:setContext({screen = "MessageContextMenuScreen"})

return v1