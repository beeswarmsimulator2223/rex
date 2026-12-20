-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Analytics.sendBoundaryErrorTelemetry
-- Decompile time: 1.93 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local sendAnalyticsEvent = analyticsService.sendAnalyticsEvent
local TelemetryEventType = analyticsService.TelemetryEventType

return function(a1, a2)
    -- Line: 20
    -- upvalues: Dash (val), sendAnalyticsEvent (val), TelemetryEventType (val)
    -- types: a2: table
    local v1 = Dash.pretty(
        a1,
        {depth = 10, multiline = true}
    )
    sendAnalyticsEvent(
        {
            run_id = "err",
            total_duration = 0,
            abuse_vector = a2.abuse_vector,
            target_id = a2.target_id,
            path = {},
        },
        {
            sub_event_type = TelemetryEventType.Error,
            error_detail = {error_message = ("Render error: %*"):format(v1)},
        }
    )
end