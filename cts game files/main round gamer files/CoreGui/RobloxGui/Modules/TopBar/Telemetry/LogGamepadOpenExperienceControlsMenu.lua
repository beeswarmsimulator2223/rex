-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Telemetry.LogGamepadOpenExperienceControlsMenu
-- Decompile time: 1.82 ms

local TelemetryService = game:GetService("TelemetryService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent_2 = script.Parent.Parent
local FFlagLoggingGamepadOpenExpControlsMenu = require(Parent_2.Flags.FFlagLoggingGamepadOpenExpControlsMenu)
local v1 = game:DefineFastInt("GamepadOpenExperienceControlsMenuThrottleHundrethsPercent", 0)
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u28 = {
    eventName = "coreui_gamepad_toggle_exp_controls",
    description = "Event fired from the client every time Experience Controls Menu is toggled open/closed",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/5750",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u28.lastUpdated = {25, 4, 25}

return function(a1)
    -- Line: 24
    -- upvalues: FFlagLoggingGamepadOpenExpControlsMenu (val), EngineFeature (val), RbxAnalyticsService (val)
    -- upvalues: TelemetryService (val), u28 (val)
    -- types: a1: boolean
    local v1, v2

    if not FFlagLoggingGamepadOpenExpControlsMenu then
        return
    end

    if not EngineFeature then
        v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        v2 = {
            is_toggle_open = tostring(a1),
            playsessionid = RbxAnalyticsService:GetPlaySessionId(),
        }
    else
        v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddPlaySessionId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        v2 = {is_toggle_open = tostring(a1)}
    end

    TelemetryService:LogEvent(
        u28,
        {standardizedFields = v1, customFields = v2}
    )
end