-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Analytics.initializeProfileAnalytics
-- Decompile time: 4.97 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

return AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {
        EventStream = require(script.Parent.EventStreamActionList),
        Telemetry = require(script.Parent.TelemetryActionList),
    },
    analyticsImpl = {
        EventStream = DefaultAnalyticsService.EventStream,
        Telemetry = DefaultAnalyticsService.Telemetry,
    },
})