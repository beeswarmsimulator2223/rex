-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatMomentShareCard
-- Decompile time: 1.01 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatResolveShareLinkV2_2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)

return game:DefineFastFlag("AppChatMomentShareCard", false) and FFlagAppChatResolveShareLinkV2_2