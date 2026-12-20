-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Events.LegacyBubbleCreated
-- Decompile time: 0.61 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)

return function(a1) -- Line: 5; upvalues: GetMessagesStore (val)
    GetMessagesStore(false).handleLegacyBubbleCreated(a1)
end