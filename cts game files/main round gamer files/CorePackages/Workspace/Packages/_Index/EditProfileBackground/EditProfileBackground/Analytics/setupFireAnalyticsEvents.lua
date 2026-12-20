-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.setupFireAnalyticsEvents
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local AnalyticsFactory = require(Parent.SocialLuaAnalytics).Analytics.AnalyticsFactory
local DiagActionList = require(script.Parent.DiagActionList)
local EventStreamActionList = require(script.Parent.EventStreamActionList)
local TelemetryActionList = require(script.Parent.TelemetryActionList)

return function(a1)
    -- Line: 10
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