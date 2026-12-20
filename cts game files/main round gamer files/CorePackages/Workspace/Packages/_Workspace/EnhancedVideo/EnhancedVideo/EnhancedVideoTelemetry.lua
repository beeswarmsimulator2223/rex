-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.EnhancedVideoTelemetry
-- Decompile time: 1.20 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u10 = {
    eventName = "ServeEnhancedVideoError",
    description = "        This is fired when there is an error calling /serve-enhanced-video.\n    ",
    backends = {"Points"},
}
u10.throttlingPercentage = game:DefineFastInt("ServeEnhancedVideoErrorTelemetryThrottleHundredthsPercent", 0)
u10.lastUpdated = {26, 3, 20}

return {
    logServeEnhancedVideoError = function(a1) -- Line: 24; upvalues: TelemetryService (val), u10 (val), u5 (val); types: a1: string
        TelemetryService:LogEvent(
            u10,
            {standardizedFields = u5, customFields = {error = a1}}
        )
    end,
}