-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.PerformanceStats
-- Decompile time: 1.86 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = (UserSettings()).GameSettings
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local LAYOUT_ORDER = (require(Settings.Integrations.Constants)).GAMESETTINGS.LAYOUT_ORDER

local function PerfStatsValue() -- Line: 23; upvalues: ValueChangedSignal (val), GameSettings (val)
    local u4 = ValueChangedSignal.new(GameSettings.PerformanceStatsVisible)
    u4:connect(function(a1) -- Line: 26; upvalues: GameSettings (upval)
        if GameSettings.PerformanceStatsVisible == a1 then
            return
        end

        GameSettings.PerformanceStatsVisible = a1
    end)

    GameSettings.PerformanceStatsVisibleChanged:Connect(function()
        -- Line: 36
        -- upvalues: u4 (val), GameSettings (upval)
        u4:set(GameSettings.PerformanceStatsVisible)
    end)

    return u4
end

local v1 = AvailabilitySignal.new(not CachedPolicyService:IsSubjectToChinaPolicies())

return {
    id = "perf-stats",
    alreadyLocalized = false,
    label = "CoreScripts.InGameMenu.GameSettings.ShowPerfStats",
    field_type = SettingEnum.Toggle,
    onChanged = PerfStatsValue(),
    availability = v1,
    layoutOrder = LAYOUT_ORDER.PerformanceStatsFrame,
}