-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatGenericShareLinkPreview
-- Decompile time: 0.70 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatGenericShareLinkCard_2 = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

return game:DefineFastFlag("AppChatGenericShareLinkPreview", false) and FFlagAppChatGenericShareLinkCard_2