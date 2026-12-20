-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.ShiftLock
-- Decompile time: 4.48 ms

local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local Players = game:GetService("Players")
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local VisibilitySignal = SettingsService.VisibilitySignal
local SettingEnum = SettingsService.SettingEnum
local Constants = require(Settings.Integrations.Constants)
local LocalPlayer = Players.LocalPlayer
local LAYOUT_ORDER = Constants.GAMESETTINGS.LAYOUT_ORDER
local u39 = {[Enum.ControlMode.MouseLockSwitch] = true, [Enum.ControlMode.Classic] = false}

local function ShiftLockValue() -- Line: 31; upvalues: u39 (val), GameSettings (val), ValueChangedSignal (val)
    local v1 = ValueChangedSignal.new(u39[GameSettings.ControlMode])
    v1:connect(function(a1) -- Line: 34; upvalues: u39 (upval), GameSettings (upval); types: a1: boolean
        if u39[GameSettings.ControlMode] == a1 then
            return
        end

        GameSettings.ControlMode = if not a1 then
            Enum.ControlMode.Classic
        else
            Enum.ControlMode.MouseLockSwitch
    end)

    return v1
end

local function ShiftLockAvailability(a1, a2)
    -- Line: 45
    -- upvalues: LocalPlayer (val), UserInputService (val), AvailabilitySignal (val)
    local function available() -- Line: 46; upvalues: LocalPlayer (upval), UserInputService (upval)
        local DevEnableMouseLock = if not LocalPlayer then true else LocalPlayer.DevEnableMouseLock
        return UserInputService.MouseEnabled
            and UserInputService.KeyboardEnabled and DevEnableMouseLock
    end

    local new = AvailabilitySignal.new
    local DevEnableMouseLock = if not LocalPlayer then true else LocalPlayer.DevEnableMouseLock
    local u18 = new(UserInputService.MouseEnabled and UserInputService.KeyboardEnabled and DevEnableMouseLock)

    u18:connect(
        function(a1) -- Line: 52; upvalues: a2 (val); types: a1: boolean
            if a1 then
                a2:set(a1)
            end
        end,
        true
    )

    if LocalPlayer then
        LocalPlayer.Changed:Connect(function(a1)
            -- Line: 59
            -- upvalues: u18 (val), LocalPlayer (upval), UserInputService (upval)
            if a1 == "DevEnableMouseLock" then
                local DevEnableMouseLock = if not LocalPlayer then true else LocalPlayer.DevEnableMouseLock
                u18:set(UserInputService.MouseEnabled and UserInputService.KeyboardEnabled and DevEnableMouseLock)
            end
        end)
    end

    UserInputService.Changed:Connect(function(a1)
        -- Line: 66
        -- upvalues: u18 (val), LocalPlayer (upval), UserInputService (upval)
        if a1 == "MouseEnabled" or a1 == "KeyboardEnabled" then
            local DevEnableMouseLock = if not LocalPlayer then true else LocalPlayer.DevEnableMouseLock
            u18:set(UserInputService.MouseEnabled and UserInputService.KeyboardEnabled and DevEnableMouseLock)
        end
    end)

    return u18
end

local v1 = ValueChangedSignal.new(u39[GameSettings.ControlMode])

v1:connect(function(a1) -- Line: 34; upvalues: u39 (val), GameSettings (val); types: a1: boolean
    if u39[GameSettings.ControlMode] == a1 then
        return
    end

    GameSettings.ControlMode = if not a1 then
        Enum.ControlMode.Classic
    else
        Enum.ControlMode.MouseLockSwitch
end)

local v2 = VisibilitySignal.new(true)

return {
    id = "shift-lock",
    label = "CoreScripts.InGameMenu.GameSettings.ShiftLock",
    alreadyLocalized = false,
    field_type = SettingEnum.Toggle,
    onChanged = v1,
    availability = ShiftLockAvailability(v1, v2),
    visibility = v2,
    layoutOrder = LAYOUT_ORDER.ShiftLockFrame,
}