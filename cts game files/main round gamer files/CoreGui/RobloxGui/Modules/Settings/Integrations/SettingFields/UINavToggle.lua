-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.UINavToggle
-- Decompile time: 3.04 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local LAYOUT_ORDER = (require(Settings.Integrations.Constants)).GAMESETTINGS.LAYOUT_ORDER

local function UINavValue() -- Line: 23; upvalues: ValueChangedSignal (val), GameSettings (val)
    local v1 = ValueChangedSignal.new(GameSettings.UiNavigationKeyBindEnabled)
    v1:connect(function(a1) -- Line: 26; upvalues: GameSettings (upval)
        if GameSettings.UiNavigationKeyBindEnabled == a1 then
            return
        end

        GameSettings.UiNavigationKeyBindEnabled = a1
    end)

    return v1
end

local function UINavAvailability() -- Line: 39; upvalues: AvailabilitySignal (val), UserInputService (val)
    local u4 = AvailabilitySignal.new(UserInputService.KeyboardEnabled)
    ;(UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(function()
        -- Line: 42
        -- upvalues: u4 (val), UserInputService (upval)
        u4:set(UserInputService.KeyboardEnabled)
    end)

    return u4
end

local v1 = {
    id = "ui-nav-toggle",
    label = "CoreScripts.InGameMenu.GameSettings.UINavToggle",
    description = "CoreScripts.InGameMenu.GameSettings.UINavToggleDescription",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
}
local v2 = ValueChangedSignal.new(GameSettings.UiNavigationKeyBindEnabled)

v2:connect(function(a1) -- Line: 26; upvalues: GameSettings (val)
    if GameSettings.UiNavigationKeyBindEnabled == a1 then
        return
    end

    GameSettings.UiNavigationKeyBindEnabled = a1
end)

v1.onChanged = v2
local u45 = AvailabilitySignal.new(UserInputService.KeyboardEnabled)

;(UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(function()
    -- Line: 42
    -- upvalues: u45 (val), UserInputService (val)
    u45:set(UserInputService.KeyboardEnabled)
end)

v1.availability = u45
v1.layoutOrder = LAYOUT_ORDER.UiNavigationKeyBindEnabledFrame

return v1