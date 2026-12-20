-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sortDeeplinkFailureCounter
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

game:DefineFastInt("SortDeeplinkFailureEventThrottleHundrethsPercent", 10000)

return {
    eventName = "SortDeeplinkFailedCounter",
    description = "Tracks failures to resolve sort deeplinks",
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    throttlingPercentage = game:GetFastInt("SortDeeplinkFailureEventThrottleHundrethsPercent"),
    lastUpdated = {24, 10, 18},
}