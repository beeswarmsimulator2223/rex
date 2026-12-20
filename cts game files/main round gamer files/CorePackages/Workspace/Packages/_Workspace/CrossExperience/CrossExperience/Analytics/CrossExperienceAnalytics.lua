-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Analytics.CrossExperienceAnalytics
-- Decompile time: 1.49 ms

local TelemetryService = game:GetService("TelemetryService")
local u10 = game:DefineFastInt("FIntCrossExperienceEventThrottleHunderedthsPercent", 10000)

function logEvent(a1, a2) -- Line: 7; upvalues: u10 (val), TelemetryService (val); types: a1: string, a2: table
    TelemetryService:LogEvent(
        {
            description = "Cross Experience Analytics Events",
            eventName = a1,
            backends = {"EventIngest"},
            throttlingPercentage = u10,
            lastUpdated = {2025, 6, 30},
        },
        {customFields = a2}
    )
end

return {logEvent = logEvent}