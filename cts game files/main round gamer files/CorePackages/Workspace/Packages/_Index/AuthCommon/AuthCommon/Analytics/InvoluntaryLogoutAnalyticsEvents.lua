-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Analytics.InvoluntaryLogoutAnalyticsEvents
-- Decompile time: 1.62 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local u19 = (require(AuthCommon.dependencies)).Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))
local EventStreamConstants = require(Parent.AuthAnalytics).EventStreamConstants

return {
    sendImmediatelyPageLoadEvent = function(a1, a2) -- Line: 10; upvalues: EventStreamConstants (val), u19 (val); types: a1: string, a2: string?
        local v1 = {origin = a1, state = a2 or ""}
        v1[EventStreamConstants.EventTimingKeys.OsClock] = (tostring((os.clock())))
        v1[EventStreamConstants.EventTimingKeys.OsTime] = (tostring((os.time())))

        u19:sendEventImmediately(EventStreamConstants.Context.InvoluntaryLogout, EventStreamConstants.AuthEventName.AuthPageLoad, v1)
    end,
}