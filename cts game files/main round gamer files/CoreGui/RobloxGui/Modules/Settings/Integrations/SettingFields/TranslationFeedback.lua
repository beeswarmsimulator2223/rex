-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.SettingFields.TranslationFeedback
-- Decompile time: 4.23 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Settings = script:FindFirstAncestor("Settings")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local SafetyService = game:GetService("SafetyService")
local Constants = require(Settings.Integrations.Constants)
local SettingsService = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsService.ValueChangedSignal
local AvailabilitySignal = SettingsService.AvailabilitySignal
local SettingEnum = SettingsService.SettingEnum
local u52 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local LAYOUT_ORDER = Constants.GAMESETTINGS.LAYOUT_ORDER

local function TranslationFeedbackValue()
    -- Line: 24
    -- upvalues: ValueChangedSignal (val), ExperienceStateCaptureService (val), SafetyService (val)
    local v1 = ValueChangedSignal.new()
    v1:connect(function() -- Line: 27; upvalues: ExperienceStateCaptureService (upval), SafetyService (upval)
        if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
            and not ExperienceStateCaptureService:CanEnterCaptureMode() then
            return
        end

        local SettingsHub = require(script.Parent.Parent.Parent.SettingsHub)

        if SettingsHub then
            SettingsHub:SetVisibility(false)
        end

        if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
            SafetyService.IsCaptureModeForReport = false
        end

        if game:GetEngineFeature("CaptureModeEnabled") then
            ExperienceStateCaptureService:ToggleCaptureMode()
        end
    end)

    return v1
end

local function TranslationFeedbackAvailability()
    -- Line: 53
    -- upvalues: AvailabilitySignal (val), RunService (val), u52 (val)
    local v1 = AvailabilitySignal.new(true)

    if RunService:IsStudio() or game:GetEngineFeature("CaptureModeEnabled") == false or u52 then
        v1:set(false)
    end

    return v1
end

local v1 = ValueChangedSignal.new()

v1:connect(function() -- Line: 27; upvalues: ExperienceStateCaptureService (val), SafetyService (val)
    if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
        and not ExperienceStateCaptureService:CanEnterCaptureMode() then
        return
    end

    local SettingsHub = require(script.Parent.Parent.Parent.SettingsHub)

    if SettingsHub then
        SettingsHub:SetVisibility(false)
    end

    if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
        SafetyService.IsCaptureModeForReport = false
    end

    if game:GetEngineFeature("CaptureModeEnabled") then
        ExperienceStateCaptureService:ToggleCaptureMode()
    end
end)

local v2 = AvailabilitySignal.new(true)

if RunService:IsStudio() or game:GetEngineFeature("CaptureModeEnabled") == false or u52 then
    v2:set(false)
end

return {
    id = "translation-feedback",
    label = "CoreScripts.InGameMenu.GameSettings.GiveTranslationFeedback",
    text = "CoreScripts.InGameMenu.GameSettings.GiveFeedback",
    alreadyLocalized = false,
    field_type = SettingEnum.TextButton,
    onActivated = v1,
    layoutOrder = LAYOUT_ORDER.FeedbackModeButton,
    availability = v2,
}