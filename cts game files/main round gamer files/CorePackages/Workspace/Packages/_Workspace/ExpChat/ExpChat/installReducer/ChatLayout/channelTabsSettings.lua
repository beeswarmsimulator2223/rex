-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatLayout.channelTabsSettings
-- Decompile time: 1.65 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Config = require(ExpChat.Config)
local Actions = ExpChat.Actions
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local ChannelTabsSettingsChanged = require(Actions.ChannelTabsSettingsChanged)
local v1 = {
    BackgroundTransparency = Config.ChannelTabsSettings.BackgroundTransparency,
    BackgroundColor3 = Config.ChannelTabsSettings.BackgroundColor3,
    HoverBackgroundColor3 = Config.ChannelTabsSettings.HoverBackgroundColor3,
    FontFace = Config.ChannelTabsSettings.FontFace,
    TextSize = Config.ChannelTabsSettings.TextSize,
    TextColor3 = Config.ChannelTabsSettings.TextColor3,
    SelectedTabTextColor3 = Config.ChannelTabsSettings.SelectedTabTextColor3,
    TextStrokeColor3 = Config.ChannelTabsSettings.TextStrokeColor3,
    TextStrokeTransparency = Config.ChannelTabsSettings.TextStrokeTransparency,
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[ConfigurationObjectsLoaded.name] = function(a1, a2) -- Line: 25; upvalues: Dictionary (val)
    return Dictionary.join(a1, a2.channelTabsSettings)
end

v2[ChannelTabsSettingsChanged.name] = function(a1, a2) -- Line: 29; upvalues: Dictionary (val)
    if not a1[a2.property] then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    v1[a2.property] = a2.value

    return join(a1, v1)
end

return createReducer(v1, v2)