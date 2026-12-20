-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.analytics.analyticsService
-- Decompile time: 0.60 ms

local EventIngestService = game:GetService("EventIngestService")
local StreamNotifications = script:FindFirstAncestor("StreamNotifications")

return {
    EventStream = {
        sendEventDeferred = require(StreamNotifications.analytics.sendEventDeferred)(EventIngestService),
    },
}