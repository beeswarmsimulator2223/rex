-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.emitFeedCommentAction
-- Decompile time: 3.04 ms

local Moments = script:FindFirstAncestor("Moments")
require(Moments.Components.Feed.FeedTypes)
require(Moments.Enums.MomentsFeedType)

local u14 = {
    eventName = "FeedCommentActionEvent",
    throttlingPercentage = 10000,
    description = "Fires after a Moments comment reaction write succeeds",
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
                actionType = a1.actionType,
                reactionType = a1.reactionType,
                isOwnComment = tostring(a1.isOwnComment),
                clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
                sourceSurface = a1.sourceSurface,
                tracingId = a1.tracingId,
                feedType = a2,
            },
        }
    )
end