-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.SendAnalytics
-- Decompile time: 3.69 ms

local UserInputService = game:GetService("UserInputService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Resources.Constants)
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local InputTypeMap = Constants.InputTypeMap

return function(a1, a2, a3, a4, a5)
    -- Line: 11
    -- upvalues: RbxAnalyticsService (val), UserInputService (val), Constants (val), InputTypeMap (val)
    -- upvalues: EngineFeature (val)
    local AnalyticsInGameMenuName, AnalyticsSettingsChangeName, v1

    if a5 == nil then
        a5 = RbxAnalyticsService
    end

    local function reportSettingsForAnalytics() -- Line: 17; upvalues: UserInputService (upval)
        local GameSettings = UserSettings().GameSettings
        local v1 = {}

        if not UserInputService.TouchEnabled then
            v1.camera_mode_desktop = tostring(GameSettings.ComputerCameraMovementMode)
        else
            v1.camera_mode_touch = tostring(GameSettings.TouchCameraMovementMode)
        end

        if not UserInputService.TouchEnabled then
            v1.movement_mode_desktop = tostring(GameSettings.ComputerMovementMode)
        else
            v1.movement_mode_touch = tostring(GameSettings.TouchMovementMode)
        end

        if UserInputService.MouseEnabled then
            v1.shift_lock_enabled = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
        end

        if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
            v1.camera_sensitivity_gamepad = string.format("%.2f", GameSettings.GamepadCameraSensitivity)
        end

        if UserInputService.MouseEnabled then
            v1.camera_sensitivity_mouse = string.format("%.2f", GameSettings.MouseSensitivityFirstPerson.X)
        end

        v1.camera_y_inverted = tostring(GameSettings.CameraYInverted)
        v1.show_performance_stats = tostring(GameSettings.PerformanceStatsVisible)
        v1.volume = tostring((math.floor(GameSettings.MasterVolume * 10 + 0.5)))
        v1.gfx_quality_level = tostring((settings()).Rendering.QualityLevel)
        v1.fullscreen_enabled = tostring((GameSettings:InFullScreen()))
        v1.microprofiler_enabled = tostring(GameSettings.OnScreenProfilerEnabled)
        v1.microprofiler_webserver_enabled = tostring(GameSettings.MicroProfilerWebServerEnabled)

        return v1
    end

    if a4 ~= true then
        v1, AnalyticsInGameMenuName, AnalyticsSettingsChangeName = a3, a1, a2
    else
        v1 = reportSettingsForAnalytics()
        AnalyticsSettingsChangeName = Constants.AnalyticsSettingsChangeName
        AnalyticsInGameMenuName = Constants.AnalyticsInGameMenuName
    end

    if not v1 then
        v1 = {}
    end

    v1.universeid = tostring(game.GameId)
    v1.inputDevice = tostring(InputTypeMap[UserInputService:GetLastInputType()] or UserInputService:GetLastInputType())

    if v1.playsessionid == nil and EngineFeature then
        v1.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    a5:SetRBXEventStream(Constants.AnalyticsTargetName, AnalyticsInGameMenuName, AnalyticsSettingsChangeName, v1)
end