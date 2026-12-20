-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatLayout.inputBarSettings
-- Decompile time: 5.02 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Config = require(ExpChat.Config)
local None = require(Parent.llama).None
local Actions = ExpChat.Actions
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local ChatInputBarSettingsChanged = require(Actions.ChatInputBarSettingsChanged)
local v1 = {
    BackgroundTransparency = Config.ChatInputBarBackgroundTransparency,
    BackgroundColor3 = Config.ChatInputBarBackgroundColor,
    TextSize = Config.ChatInputBarTextSize,
    TextColor3 = Config.ChatInputBarTextColor3,
    SpatialPanelTextSize = Config.ChatInputBarSpatialPanelTextSize,
    TextStrokeColor3 = Config.ChatInputBarTextStrokeColor,
    TextStrokeTransparency = Config.ChatInputBarTextStrokeTransparency,
    FontFace = Config.ChatInputBarFontFace,
    PlaceholderColor3 = Config.ChatInputBarPlaceholderColor,
    KeyboardKeyCode = Config.ChatInputBarDefaultFocusKeyCode,
    AutocompleteEnabled = Config.ChatInputBarDefaultAutocompleteEnabled,
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[ConfigurationObjectsLoaded.name] = function(a1, a2) -- Line: 28; upvalues: Dictionary (val)
    return Dictionary.join(a1, a2.chatInputBarSettings)
end

v2[ChatInputBarSettingsChanged.name] = function(a1, a2) -- Line: 32; upvalues: None (val), Dictionary (val)
    local value = a2.value

    if a1[a2.property] == nil and a2.property ~= "TextBox" then
        return a1
    end

    return Dictionary.join(
        a1,
        {
            [a2.property] = if a2.property ~= "TextBox" then
                a2.value
            else
                if a2.value ~= nil then a2.value else None,
        }
    )
end

return createReducer(v1, v2)