-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.emitFeedCommentImpression
-- Decompile time: 2.51 ms

local Moments = script:FindFirstAncestor("Moments")
require(Moments.Components.Feed.FeedTypes)
require(Moments.Enums.MomentsFeedType)

local u14 = {
    eventName = "FeedCommentImpressionEvent",
    throttlingPercentage = 10000,
    description = "Fires when a comment stops being visible in the Moments comments list",
    backends = {"EventIngest"},
    lastUpdated = {26, 12, 1},
}

return function(a1, a2) -- Line: 17; upvalues: u14 (val)
    (game:GetService("TelemetryService")):LogEvent(
        u14,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = {
                eventId = a1.eventId,
                commentId = a1.commentId,
                feedItemId = a1.feedItemId,
                commentPosition = if a1.commentPosition == nil then nil else tostring(a1.commentPosition),
                durationSeconds = if a1.durationSeconds == nil then nil else tostring(a1.durationSeconds),
                clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
                sourceSurface = a1.sourceSurface,
                tracingId = a1.tracingId,
                feedType = a2,
            },
        }
    )
end