-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.BeduiAnalytics
-- Decompile time: 3.15 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local LocalPlayer = (game:GetService("Players")).LocalPlayer
local TelemetryService = game:GetService("TelemetryService")
local ArgCheck = require(Parent.ArgCheck)
local Dash = require(Parent.Dash)
local AbuseEntrypoint = require(GenericAbuseReporting.Enums.AbuseEntrypoint)

require(GenericAbuseReporting.Enums.AbuseVector)

local u32 = {
    eventName = "DynamicAbuseReportEvent",
    description = "Event to track dynamic abuse report",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/6068",
    lastUpdated = {2024, 6, 18},
    backends = {"EventIngest", "Points"},
}
u32.throttlingPercentage = game:DefineFastInt("DynamicAbuseReportThrottleHundredthsPercent", 0)

local function buildCustomFields(a1)
    -- Line: 60
    -- upvalues: Dash (val), LocalPlayer (val), AbuseEntrypoint (val)
    -- types: a1: table
    local v1 = nil

    if a1.meta then
        v1 = Dash.pretty(
            a1.meta,
            {depth = 10, multiline = false}
        )
    end

    return {
        abuse_vector = a1.context.abuseVector,
        user_id = if not LocalPlayer then 0 else LocalPlayer.UserId,
        event_type = a1.eventType,
        entry_point = AbuseEntrypoint.APP,
        meta = v1,
    }
end

return {
    sendAnalyticsEvent = function(a1)
        -- Line: 76
        -- upvalues: ArgCheck (val), TelemetryService (val), u32 (val), buildCustomFields (val)
        -- types: a1: table
        ArgCheck.assert(a1.context, "customFields must be provided")
        ArgCheck.assert(a1.context.abuseVector, "customFields.abuse_vector must be provided")

        TelemetryService:LogEvent(
            u32,
            {customFields = buildCustomFields(a1)}
        )
    end,
    TelemetryEventType = {
        Abandoned = "EVENT_ABANDONED",
        Error = "EVENT_ERROR",
        Rendered = "EVENT_RENDERED",
        Submitted = "EVENT_SUBMITTED",
    },
}