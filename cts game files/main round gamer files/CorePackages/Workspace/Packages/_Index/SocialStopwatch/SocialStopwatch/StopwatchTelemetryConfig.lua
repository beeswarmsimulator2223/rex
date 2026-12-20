-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialStopwatch.SocialStopwatch.StopwatchTelemetryConfig
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("SocialStopwatch")).Parent
local default = (require(Parent.LoggingProtocol)).default
local v1 = game:DefineFastInt("SocialStopwatchTelementyThrottleHundrethsPercent", 10000)

return {
    eventName = "SocialStopwatchTelementy",
    description = "Report errors with using the Social Time Stopwatch Library.",
    links = "",
    backends = {default.TelemetryBackends.Points},
    throttlingPercentage = v1,
    lastUpdated = {24, 5, 6},
}