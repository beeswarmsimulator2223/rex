-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.CameraInverted
-- Decompile time: 2.95 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local LAYOUT_ORDER = (require(Settings.Integrations.Constants)).GAMESETTINGS.LAYOUT_ORDER

local function CameraInvertedValue() -- Line: 22; upvalues: ValueChangedSignal (val), GameSettings (val)
    local v1 = ValueChangedSignal.new(GameSettings.CameraYInverted)
    v1:connect(
        function(a1) -- Line: 25; upvalues: GameSettings (upval); types: a1: boolean
            if GameSettings.CameraYInverted == a1 then
                return
            end

            GameSettings.CameraYInverted = a1
        end,
        true
    )

    return v1
end

local function CameraInvertedAvailability() -- Line: 36; upvalues: AvailabilitySignal (val), GameSettings (val)
    local u4 = AvailabilitySignal.new(GameSettings.IsUsingCameraYInverted)
    GameSettings.Changed:Connect(function(a1) -- Line: 39; upvalues: u4 (val), GameSettings (upval)
        if a1 == "IsUsingCameraYInverted" then
            u4:set(GameSettings.IsUsingCameraYInverted)
        end
    end)

    return u4
end

local v1 = {
    id = "camera-inverted",
    label = "CoreScripts.InGameMenu.GameSettings.InvertedCamera",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
}
local v2 = ValueChangedSignal.new(GameSettings.CameraYInverted)

v2:connect(
    function(a1) -- Line: 25; upvalues: GameSettings (val); types: a1: boolean
        if GameSettings.CameraYInverted == a1 then
            return
        end

        GameSettings.CameraYInverted = a1
    end,
    true
)

v1.onChanged = v2
local u41 = AvailabilitySignal.new(GameSettings.IsUsingCameraYInverted)

GameSettings.Changed:Connect(function(a1) -- Line: 39; upvalues: u41 (val), GameSettings (val)
    if a1 == "IsUsingCameraYInverted" then
        u41:set(GameSettings.IsUsingCameraYInverted)
    end
end)

v1.availability = u41
v1.layoutOrder = LAYOUT_ORDER.CameraInvertedFrame

return v1