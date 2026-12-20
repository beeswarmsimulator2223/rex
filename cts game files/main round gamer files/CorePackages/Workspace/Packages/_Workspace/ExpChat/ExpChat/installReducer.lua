-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer
-- Decompile time: 5.06 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local ExpChatShared = require(Parent.ExpChatShared)
local getEnableChatInputBarConfigurationAutocompleteEnabled = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local getFFlagUnreduxLastInputTypeChanged = require(ExpChat.Flags.getFFlagUnreduxLastInputTypeChanged)
local FFlagEnableVerifiedBadgeStore = (require(Parent.SharedFlags)).FFlagEnableVerifiedBadgeStore
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local combineReducers = Rodux.combineReducers
local v1 = {
    ChatIntervention = require(script.ChatInterventionReducer),
    Messages = require(script.Messages),
    MutedUsers = ExpChatShared.Reducers.MutedUsers,
}
v1.VerifiedUsers = if not FFlagEnableVerifiedBadgeStore then require(script.VerifiedUsers) else nil
v1.Players = ExpChatShared.Reducers.Players
v1.LocalCharacter = ExpChatShared.Reducers.LocalCharacter
v1.TextChannels = ExpChatShared.Reducers.TextChannels
v1.ChatVisibility = require(script.ChatVisibility)
v1.CanLocalUserChat = require(script.CanLocalUserChat)
v1.LocalTeam = ExpChatShared.Reducers.LocalTeam
v1.isUsingTouch = if getFFlagUnreduxLastInputTypeChanged() then nil else require(script.isUsingTouch)
v1.isUsingGamepad = if getFFlagUnreduxLastInputTypeChanged() then
    nil
else
    require(script.isUsingGamepad)
v1.shouldFocusChatInputBar = require(script.shouldFocusChatInputBar)
v1.Voice = require(script.Voice)
v1.BubbleChatSettings = require(script.BubbleChat)
v1.LegacyBubbleChatSettings = require(script.BubbleChat.LegacyChatReducer)
v1.ChatLayout = require(script.ChatLayout)
v1.AutoCastCommands = ExpChatShared.Reducers.AutoCastCommands
v1.Adornees = require(script.Adornees)
v1.ClientSettings = require(script.ClientSettings)
v1.AutocompleteDropdown = getEnableChatInputBarConfigurationAutocompleteEnabled()
    and require(script.AutocompleteDropdown)
    or nil
v1.ChannelTabs = if not FFlagExpChatUseChannelTabsStore then require(script.ChannelTabs) else nil
v1.ReverseNudgeToxicUsers = require(script.ReverseNudgeToxicUsers)

return combineReducers(v1)