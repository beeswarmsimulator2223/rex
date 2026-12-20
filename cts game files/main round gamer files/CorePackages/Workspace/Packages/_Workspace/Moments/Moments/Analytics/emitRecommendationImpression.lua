-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.emitRecommendationImpression
-- Decompile time: 3.30 ms

local Moments = script:FindFirstAncestor("Moments")
local Constants = require(Moments.Constants)

require(script.Parent.RecommendationContentType)
require(Moments.Enums.MomentsFeedType)

local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local u21 = {
    eventName = "RecommendationImpressionEvent",
    throttlingPercentage = 10000,
    description = "Fires when a moment becomes visible in the platform feed",
    backends = {"EventIngest"},
    lastUpdated = {26, 10, 29},
}

return function(a1)
    -- Line: 33
    -- upvalues: FFlagMomentsRecommendationFeedType (val), u21 (val), Constants (val)
    -- types: a1: table
    local TelemetryService = game:GetService("TelemetryService")
    local contentType = a1.contentType
    local feedType = if not FFlagMomentsRecommendationFeedType then nil else a1.feedType

    TelemetryService:LogEvent(
        u21,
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
                item_id = a1.itemId,
                tracing_id = a1.tracingId,
                item_position = tostring(a1.position),
                duration_seconds = tostring(a1.durationSeconds or 0),
                impression_type = tostring(a1.impressionType or 1),
                weight = tostring(a1.weight or 1),
                departure_intent = a1.departureIntent,
                moments_session_id = a1.momentsSessionId,
                source_surface = Constants.SOURCE_SURFACE,
                content_type = contentType,
                feed_type = feedType,
            },
        }
    )
end