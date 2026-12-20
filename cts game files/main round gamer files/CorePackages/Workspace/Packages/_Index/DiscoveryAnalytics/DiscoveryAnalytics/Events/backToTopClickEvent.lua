-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.backToTopClickEvent
-- Decompile time: 0.56 ms

local TelemetryService = game:GetService("TelemetryService")
local u11 = {
    eventName = "backToTopClick",
    description = "User clicked the back to top button at the end of a scrollable surface",
    backends = {"EventIngest", "Points"},
    throttlingPercentage = game:DefineFastInt("LuaAppBackToTopClickEventThrottlingHundredthsPercent", 10000),
}
u11.lastUpdated = {26, 7, 22}

return function(a1) -- Line: 14; upvalues: TelemetryService (val), u11 (val); types: a1: string?
    TelemetryService:LogEvent(
        u11,
        {
            eventContext = a1,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
        }
    )
end