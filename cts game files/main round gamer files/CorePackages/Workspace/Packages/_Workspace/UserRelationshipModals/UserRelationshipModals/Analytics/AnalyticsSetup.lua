-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Analytics.AnalyticsSetup
-- Decompile time: 2.21 ms

local Parent = (script:FindFirstAncestor("UserRelationshipModals")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {Telemetry = require(script.Parent.TelemetryActionList)},
    analyticsImpl = {Telemetry = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.Telemetry},
})