-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Analytics.fireAnalyticsEvent
-- Decompile time: 2.74 ms

local Parent = (script:FindFirstAncestor("TrustedFriendCandidates")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService

return AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {Telemetry = require(script.Parent.TelemetryActionList)},
    analyticsImpl = {Telemetry = DefaultAnalyticsService.Telemetry},
})().fireAnalyticsEvent