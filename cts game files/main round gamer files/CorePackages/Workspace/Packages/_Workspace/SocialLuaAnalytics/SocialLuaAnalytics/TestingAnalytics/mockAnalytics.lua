-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.TestingAnalytics.mockAnalytics
-- Decompile time: 0.53 ms

return function(a1) -- Line: 1
    return {
        Diag = {reportCounter = a1.fn(), reportStats = a1.fn()},
        EventStream = {setRBXEventStream = a1.fn(), sendEventDeferred = a1.fn()},
        Telemetry = {
            logRobloxTelemetryCounter = a1.fn(),
            logRobloxTelemetryEvent = a1.fn(),
            logRobloxTelemetryStat = a1.fn(),
            TelemetryBackends = {
                Points = "Points",
                Stats = "RobloxTelemetryStat",
                Counters = "RobloxTelemetryCounter",
                EventIngest = "EventIngest",
            },
        },
    }
end