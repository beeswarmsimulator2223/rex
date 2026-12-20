-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.DeveloperConsole
-- Decompile time: 3.14 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Settings = script:FindFirstAncestor("Settings")
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local Constants = require(Settings.Integrations.Constants)
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local DevConsoleMaster = require(script.Parent.Parent.Parent.Parent.DevConsoleMaster)
local LAYOUT_ORDER = Constants.GAMESETTINGS.LAYOUT_ORDER

local function DeveloperConsoleValue() -- Line: 22; upvalues: ValueChangedSignal (val), DevConsoleMaster (val)
    local v1 = ValueChangedSignal.new()
    v1:connect(function() -- Line: 25; upvalues: DevConsoleMaster (upval)
        if DevConsoleMaster then
            DevConsoleMaster:SetVisibility(true)

            local SettingsHub = require(script.Parent.Parent.Parent.SettingsHub)

            if SettingsHub then
                SettingsHub:SetVisibility(false)
            end
        end
    end)

    return v1
end

local function DeveloperConsoleAvailability()
    -- Line: 40
    -- upvalues: AvailabilitySignal (val), RunService (val), PlayerPermissionsModule (val), Players (val)
    local u3 = AvailabilitySignal.new(false)

    if RunService:IsStudio() then
        u3:set(true)
        return u3
    end

    spawn(function() -- Line: 46; upvalues: PlayerPermissionsModule (upval), Players (upval), u3 (val)
        u3:set((PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer)))
    end)

    return u3
end

local v1 = ValueChangedSignal.new()

v1:connect(function() -- Line: 25; upvalues: DevConsoleMaster (val)
    if DevConsoleMaster then
        DevConsoleMaster:SetVisibility(true)

        local SettingsHub = require(script.Parent.Parent.Parent.SettingsHub)

        if SettingsHub then
            SettingsHub:SetVisibility(false)
        end
    end
end)

return {
    id = "developer-console",
    label = "CoreScripts.InGameMenu.GameSettings.DeveloperConsole",
    text = "CoreScripts.InGameMenu.GameSettings.Open",
    alreadyLocalized = false,
    field_type = SettingEnum.TextButton,
    onActivated = v1,
    layoutOrder = LAYOUT_ORDER.DeveloperConsoleButton,
    availability = DeveloperConsoleAvailability(),
}