-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.Fullscreen
-- Decompile time: 2.32 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = (UserSettings()).GameSettings
local GuiService = game:GetService("GuiService")
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local Constants = require(Settings.Integrations.Constants)
local Utils = require(Settings.Integrations.Utils)
local LAYOUT_ORDER = Constants.GAMESETTINGS.LAYOUT_ORDER
local v1 = (function() -- Line: 24; upvalues: ValueChangedSignal (val), GameSettings (val), GuiService (val)
    local u6 = ValueChangedSignal.new(GameSettings:InFullScreen())
    u6:connect(
        function(a1) -- Line: 27; upvalues: GameSettings (upval), GuiService (upval)
            if a1 == GameSettings:InFullScreen() then
                return
            end

            GuiService:ToggleFullscreen()
        end,
        true
    )

    GameSettings.FullscreenChanged:Connect(function(a1) -- Line: 35; upvalues: u6 (val)
        u6:set(a1)
    end)

    return u6
end)()

local function initAvailability() -- Line: 45; upvalues: Utils (val)
    local v1 = true

    if Utils.getDeviceType() ~= Utils.DeviceTypes.Desktop then
        v1 = Utils.getDeviceType() == Utils.DeviceTypes.Unknown
    end

    return v1
end

local new = AvailabilitySignal.new
local v2 = true

if Utils.getDeviceType() ~= Utils.DeviceTypes.Desktop then
    v2 = Utils.getDeviceType() == Utils.DeviceTypes.Unknown
end

return {
    id = "fullscreen",
    label = "CoreScripts.InGameMenu.GameSettings.FullScreen",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
    layoutOrder = LAYOUT_ORDER.FullScreenFrame,
    onChanged = v1,
    availability = new(v2),
}