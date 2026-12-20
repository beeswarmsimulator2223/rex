-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatGenericChatFocus
-- Decompile time: 0.95 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("ExpChatGenericChatFocusRC1", false)
    and SharedFlags.FFlagFriendsChatConversationListFocusNav