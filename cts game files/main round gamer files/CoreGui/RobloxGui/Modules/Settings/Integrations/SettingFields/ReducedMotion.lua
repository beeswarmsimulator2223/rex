-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.ReducedMotion
-- Decompile time: 2.13 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local SettingEnum = SettingsService.SettingEnum
local LAYOUT_ORDER = (require(Settings.Integrations.Constants)).GAMESETTINGS.LAYOUT_ORDER

local function ReducedMotionValue() -- Line: 21; upvalues: GameSettings (val), ValueChangedSignal (val)
    local v1 = ValueChangedSignal.new(GameSettings.ReducedMotion)
    v1:connect(function(a1) -- Line: 25; upvalues: GameSettings (upval); types: a1: boolean
        if GameSettings.ReducedMotion == a1 then
            return
        end

        GameSettings.ReducedMotion = a1
    end)

    return v1
end

local v1 = {
    id = "reduced-motion",
    label = "CoreScripts.InGameMenu.GameSettings.ReduceMotionLabel",
    description = "CoreScripts.InGameMenu.GameSettings.ReduceMotionDescription",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
}
local v2 = ValueChangedSignal.new(GameSettings.ReducedMotion)

v2:connect(function(a1) -- Line: 25; upvalues: GameSettings (val); types: a1: boolean
    if GameSettings.ReducedMotion == a1 then
        return
    end

    GameSettings.ReducedMotion = a1
end)

v1.onChanged = v2
v1.layoutOrder = LAYOUT_ORDER.ReducedMotionFrame

return v1