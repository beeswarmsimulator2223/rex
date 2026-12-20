-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Analytics.FollowAttribution
-- Decompile time: 0.53 ms

local createFollowAttributionReporter = require(script.Parent.createFollowAttributionReporter)
local TelemetryService = game:GetService("TelemetryService")

return {
    Surface = {Profile = "Profile", Moments = "Moments"},
    Source = {MomentsFeed = "MomentsFeed"},
    reportFollowSuccess = createFollowAttributionReporter(function(a1, a2) -- Line: 6; upvalues: TelemetryService (val)
        TelemetryService:LogEvent(a1, a2)
    end),
}