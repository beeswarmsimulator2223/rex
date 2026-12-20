-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.analytics.analyticsService
-- Decompile time: 0.39 ms

local EventIngestService = game:GetService("EventIngestService")
return {
    EventStream = {
        sendEventDeferred = require(script.Parent.sendEventDeferred)(EventIngestService),
    },
}