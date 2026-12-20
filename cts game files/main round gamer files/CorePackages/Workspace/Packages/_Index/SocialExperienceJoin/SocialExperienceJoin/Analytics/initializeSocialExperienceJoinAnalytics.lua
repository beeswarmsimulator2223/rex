-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("SocialExperienceJoin")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local getEventStreamActionList = require(script.Parent.getEventStreamActionList)
local TelemetryActionList = require(script.Parent.TelemetryActionList)

return function(a1)
    -- Line: 11
    -- upvalues: getEventStreamActionList (val), AnalyticsFactory (val), TelemetryActionList (val)
    -- upvalues: DefaultAnalyticsService (val)
    return AnalyticsFactory.setUpAnalyticsFactory({
        eventLists = {EventStream = getEventStreamActionList(a1), Telemetry = TelemetryActionList},
        analyticsImpl = {
            EventStream = DefaultAnalyticsService.EventStream,
            Telemetry = DefaultAnalyticsService.Telemetry,
        },
    })()
end