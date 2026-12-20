-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks
-- Decompile time: 0.70 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatResolveShareLinkV2_2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)

return game:DefineFastFlag("AppChatShareLinkV2Fallbacks", false) and FFlagAppChatResolveShareLinkV2_2