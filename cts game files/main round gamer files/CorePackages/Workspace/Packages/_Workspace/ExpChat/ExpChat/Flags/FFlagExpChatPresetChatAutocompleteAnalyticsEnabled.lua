-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatPresetChatAutocompleteAnalyticsEnabled
-- Decompile time: 0.70 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatPresetChatAutocompleteEnabled_2 = require(ExpChat.Flags.FFlagExpChatPresetChatAutocompleteEnabled)

return game:DefineFastFlag("ExpChatPresetChatAutocompleteAnalyticsEnabled", false)
    and FFlagExpChatPresetChatAutocompleteEnabled_2