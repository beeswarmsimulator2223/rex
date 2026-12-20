-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Analytics.AnalyticsService
-- Decompile time: 0.84 ms

local EventIngestService = game:GetService("EventIngestService")
return {
    EventStream = {
        sendEventDeferred = require(script.Parent.sendEventDeferred)(EventIngestService),
    },
}