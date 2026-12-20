-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.Analytics.AnalyticsSetup
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("SocialBlockingModal")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {Telemetry = require(script.Parent.TelemetryActionList)},
    analyticsImpl = {Telemetry = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.Telemetry},
})