-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Analytics.initializeProfileShareLinksAnalytics
-- Decompile time: 0.88 ms

local EventIngestService = game:GetService("EventIngestService")
local Parent = (script:FindFirstAncestor("ProfileShareLinks")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {
        EventStream = require(script.Parent.EventStreamActionList),
        Telemetry = require(script.Parent.TelemetryActionList),
    },
    analyticsImpl = {
        EventStream = {
            sendEventDeferred = require(script.Parent.setupSendEventDeferred)(EventIngestService),
            setRBXEventStream = require(script.Parent.setupSetRbxEventStream)(EventIngestService),
        },
        Telemetry = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.Telemetry,
    },
})