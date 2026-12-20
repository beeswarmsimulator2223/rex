-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatWideAlwaysVisibleSearchBox
-- Decompile time: 0.55 ms

local AppChat = script:FindFirstAncestor("AppChat")
return game:DefineFastFlag("AppChatWideAlwaysVisibleSearchBoxV1", false)
    and require(AppChat.Flags.FFlagAppChatFoundationSearchInput)