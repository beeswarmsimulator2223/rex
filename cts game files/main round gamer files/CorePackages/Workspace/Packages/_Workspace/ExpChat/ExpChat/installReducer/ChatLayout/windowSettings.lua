-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatLayout.windowSettings
-- Decompile time: 1.82 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Config = require(ExpChat.Config)
local Actions = ExpChat.Actions
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local ChatWindowSettingsChanged = require(Actions.ChatWindowSettingsChanged)
local v1 = {
    HeightScale = 1,
    WidthScale = 1,
    Font = Config.ChatWindowFont,
    TextColor3 = Config.ChatWindowTextColor3,
    TextSize = Config.ChatWindowTextSize,
    TextStrokeColor3 = Config.ChatWindowTextStrokeColor,
    TextStrokeTransparency = Config.ChatWindowTextStrokeTransparency,
    BackgroundColor3 = Config.ChatWindowBackgroundColor3,
    BackgroundTransparency = Config.ChatWindowBackgroundTransparency,
    SpatialPanelTextSize = Config.ChatWindowSpatialPanelTextSize,
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[ConfigurationObjectsLoaded.name] = function(a1, a2) -- Line: 26; upvalues: Dictionary (val)
    return Dictionary.join(a1, a2.chatWindowSettings)
end

v2[ChatWindowSettingsChanged.name] = function(a1, a2) -- Line: 30; upvalues: Dictionary (val)
    if not a1[a2.property] then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    v1[a2.property] = a2.value

    return join(a1, v1)
end

return createReducer(v1, v2)