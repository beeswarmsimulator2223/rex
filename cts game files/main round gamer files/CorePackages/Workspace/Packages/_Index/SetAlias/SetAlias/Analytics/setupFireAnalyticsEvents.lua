-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.setupFireAnalyticsEvents
-- Decompile time: 1.14 ms

local Parent_2 = script.Parent.Parent
local SocialLuaAnalytics = (require(Parent_2.dependencies)).SocialLuaAnalytics
local TelemetryActionList = require(script.Parent.TelemetryActionList)
local DiagActionList = require(script.Parent.DiagActionList)
local EventStreamActionList = require(script.Parent.EventStreamActionList)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory

return function(a1)
    -- Line: 11
    -- upvalues: AnalyticsFactory (val), EventStreamActionList (val), DiagActionList (val), TelemetryActionList (val)
    -- types: a1: table
    return AnalyticsFactory.setUpAnalyticsFactory({
        eventLists = {
            EventStream = EventStreamActionList,
            Diag = DiagActionList,
            Telemetry = TelemetryActionList,
        },
        analyticsImpl = a1.analytics,
    })(a1).fireAnalyticsEvent
end