-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Analytics.AnalyticsSetup
-- Decompile time: 2.59 ms

local Parent = (script:FindFirstAncestor("TrustedContacts")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

return SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
    eventLists = {Telemetry = require(script.Parent.TelemetryActionList)},
    analyticsImpl = {Telemetry = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.Telemetry},
})