-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatGenericShareLinkCard
-- Decompile time: 1.08 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatShareLinkV2Fallbacks_2 = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)

return game:DefineFastFlag("AppChatGenericShareLinkCard", false) and FFlagAppChatShareLinkV2Fallbacks_2