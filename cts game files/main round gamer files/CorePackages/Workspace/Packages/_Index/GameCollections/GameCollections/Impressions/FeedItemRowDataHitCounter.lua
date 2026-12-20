-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.FeedItemRowDataHitCounter
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("GameCollections")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FIntFeedItemRowDataCounterThrottle = require(script.Parent.FIntFeedItemRowDataCounterThrottle)

return {
    eventName = "feedItemRowDataHitCounter",
    description = "Count the number of times feed item row data is accessible when game impression is sent",
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    throttlingPercentage = FIntFeedItemRowDataCounterThrottle,
    lastUpdated = {24, 5, 29},
}