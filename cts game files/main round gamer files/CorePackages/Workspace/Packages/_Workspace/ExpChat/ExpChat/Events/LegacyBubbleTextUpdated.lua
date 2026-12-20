-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Events.LegacyBubbleTextUpdated
-- Decompile time: 0.56 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)

return function(a1, a2) -- Line: 5; upvalues: GetMessagesStore (val); types: a1: string, a2: string
    GetMessagesStore(false).handleLegacyBubbleTextUpdated(a1, a2)
end