-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Telemetry.LogTopBarToggled
-- Decompile time: 1.70 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("TopBarToggledThrottleHundredthsPercent", 0)
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u21 = {
    eventName = "topbar_toggled",
    description = "Event fired every time TopBar is toggled open/close in UI-less mode",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/6270",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u21.lastUpdated = {25, 6, 10}

return function(a1)
    -- Line: 22
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val), u21 (val)
    -- types: a1: boolean
    local v1, v2

    if not EngineFeature then
        v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        v2 = {is_toggled_on = tostring(a1), playsessionid = RbxAnalyticsService:GetPlaySessionId()}
    else
        v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddPlaySessionId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        v2 = {is_toggled_on = tostring(a1)}
    end

    TelemetryService:LogEvent(
        u21,
        {standardizedFields = v1, customFields = v2}
    )
end