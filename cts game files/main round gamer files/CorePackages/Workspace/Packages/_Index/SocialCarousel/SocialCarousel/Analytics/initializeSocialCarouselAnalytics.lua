-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.initializeSocialCarouselAnalytics
-- Decompile time: 1.07 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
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