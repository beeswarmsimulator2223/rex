-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.Haptics
-- Decompile time: 1.77 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = (UserSettings()).GameSettings
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local SettingEnum = SettingsService.SettingEnum
local LAYOUT_ORDER = (require(Settings.Integrations.Constants)).GAMESETTINGS.LAYOUT_ORDER
local u26 = {ON = true, OFF = false}
local u27 = {MAX = 1, MIN = 0}

return {
    id = "haptics",
    label = "CoreScripts.InGameMenu.GameSettings.Haptics",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
    layoutOrder = LAYOUT_ORDER.HapticsFrame,
    onChanged = (function() -- Line: 29; upvalues: GameSettings (val), ValueChangedSignal (val), u27 (val), u26 (val)
        local function v1() -- Line: 30; upvalues: GameSettings (upval)
            if GameSettings.HapticStrength == 0 then
                return false
            end

            return true
        end

        local v2 = ValueChangedSignal.new(if GameSettings.HapticStrength ~= u27.MIN then u26.ON else u26.OFF)

        v2:connect(function(a1)
            -- Line: 35
            -- upvalues: GameSettings (upval), u27 (upval), u26 (upval)
            -- types: a1: boolean
            local OFF = if GameSettings.HapticStrength ~= u27.MIN then
                u26.ON
            else
                u26.OFF

            if OFF == a1 then
                return
            end

            GameSettings.HapticStrength = if a1 ~= true then 0 else 1
        end)

        return v2
    end)(),
}