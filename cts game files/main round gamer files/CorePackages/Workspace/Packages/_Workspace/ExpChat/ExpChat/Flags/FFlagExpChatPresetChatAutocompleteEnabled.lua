-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatPresetChatAutocompleteEnabled
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ExpChatShared = require(Parent.ExpChatShared)
local ExpChatPresetChatAutocompleteExperimentation = (require(Parent.SocialExperiments)).ExpChatPresetChatAutocompleteExperimentation
local FFlagExpChatPresetChatSendEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatSendEnabled

return game:DefineFastFlag("ExpChatPresetChatAutocompleteEnabled3", false)
    and ExpChatPresetChatAutocompleteExperimentation.isEnabled() and FFlagExpChatPresetChatSendEnabled