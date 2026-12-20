-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.aiOverviewSentiment
-- Decompile time: 1.55 ms

local TelemetryService = game:GetService("TelemetryService")
local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local AiOverviewSentiment = require(DiscoveryAnalytics.Constants.AiOverviewSentiment)
local u27 = game:DefineFastInt("AiOverviewSentimentThrottleHundrethsPercent", 10000)
local u43 = t.strictInterface({
    sentiment = t.union(t.literal(AiOverviewSentiment.ThumbsUp), t.literal(AiOverviewSentiment.ThumbsDown)),
    searchSessionId = t.string,
    query = t.string,
    universeIds = t.optional(t.string),
})

return function(a1, a2)
    -- Line: 26
    -- upvalues: u43 (val), DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val)
    -- types: a1: table, a2: string
    local v1, v2 = u43(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("AiOverviewSentimentInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "aiOverviewSentiment",
            description = "User tapped thumbs up or down on AI Overview card",
            backends = {"EventIngest"},
            throttlingPercentage = u27,
            lastUpdated = {26, 6, 24},
        },
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end