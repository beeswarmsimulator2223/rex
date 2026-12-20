-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Events.PrefetchOnJoinRetriedCounter
-- Decompile time: 2.96 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FIntInExperienceShopTelemetryThrottleHundredthsPercent = require(InExperienceShop.Flags.FIntInExperienceShopTelemetryThrottleHundredthsPercent)

return {
    eventName = "InExperienceShop_PrefetchOnJoin_Retried",
    description = "Counter fired each time the join-time prefetch schedules a retry after a transient fetch error under `FFlagHideShopMenuOnFailure`. One increment per scheduled retry, logged at the decision site (so users who leave during backoff still count). Ratio against `_Fired_PrimaryPath`/`_Fired_FallbackPath` approximates retries per prefetch lifecycle.",
    links = "",
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 5, 17},
    throttlingPercentage = FIntInExperienceShopTelemetryThrottleHundredthsPercent,
}