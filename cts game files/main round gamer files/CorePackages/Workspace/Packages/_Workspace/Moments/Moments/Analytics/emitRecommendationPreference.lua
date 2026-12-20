-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.emitRecommendationPreference
-- Decompile time: 2.32 ms

local Moments = script:FindFirstAncestor("Moments")
local Constants = require(Moments.Constants)
local u8 = {
    eventName = "RecommendationPreferenceEvent",
    throttlingPercentage = 10000,
    description = "Fires when a user updates a recommendation relationship preference",
    backends = {"EventIngest"},
    lastUpdated = {26, 11, 23},
}

return function(a1) -- Line: 25; upvalues: u8 (val), Constants (val); types: a1: table
    (game:GetService("TelemetryService")):LogEvent(
        u8,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = {
                playsessionid = "",
                universeid = Constants.MOMENTS_UNIVERSE_ID,
                placeid = Constants.MOMENTS_PLACE_ID,
                client_event_timestamp_ms = DateTime.now().UnixTimestampMillis,
                target_type = tostring(a1.targetType),
                target_id = a1.targetId,
                preference_type = tostring(a1.preferenceType),
                tracing_id = a1.tracingId,
                item_id = a1.itemId,
            },
        }
    )
end