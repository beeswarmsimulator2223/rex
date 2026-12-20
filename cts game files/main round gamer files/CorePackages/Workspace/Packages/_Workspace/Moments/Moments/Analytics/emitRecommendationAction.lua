-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.emitRecommendationAction
-- Decompile time: 9.22 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Constants = require(Moments.Constants)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions

require(script.Parent.RecommendationContentType)
require(Moments.Enums.MomentsFeedType)

local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsNotInterested = require(Moments.Flags.FFlagMomentsNotInterested)
local u31 = {
    eventName = "RecommendationActionEvent",
    throttlingPercentage = 10000,
    description = "Fires on user actions in the moments platform feed",
    backends = {"EventIngest"},
    lastUpdated = {26, 10, 29},
}

return function(a1)
    -- Line: 46
    -- upvalues: Constants (val), FFlagMomentsRecommendationFeedType (val), u31 (val), FFlagMomentsComments (val)
    -- upvalues: FFlagMomentsAvatarRecommendationActions (val), FFlagMomentsNotInterested (val)
    -- types: a1: table
    local TelemetryService = game:GetService("TelemetryService")
    local HttpService = game:GetService("HttpService")
    local v1 = nil

    if a1.actionType == Constants.RecommendationActionType.Play then
        v1 = HttpService:GenerateGUID(false)
    end

    local contentType = a1.contentType
    local feedType = if not FFlagMomentsRecommendationFeedType then nil else a1.feedType
    local v2 = {
        standardizedFields = {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
    }
    local v3 = {
        playsessionid = "",
        universeid = Constants.MOMENTS_UNIVERSE_ID,
        placeid = Constants.MOMENTS_PLACE_ID,
        client_event_timestamp_ms = DateTime.now().UnixTimestampMillis,
        item_id = a1.itemId,
        tracing_id = a1.tracingId,
    }
    v3.action_type = tostring(a1.actionType)
    v3.moments_session_id = a1.momentsSessionId
    v3.source_surface = Constants.SOURCE_SURFACE
    v3.reaction_type = a1.reactionType
    v3.destination_placeid = if not a1.destinationPlaceId then
        nil
    else
        tostring(a1.destinationPlaceId)
    v3.comment_text = a1.commentText
    v3.comment_section_open_duration_seconds = if not FFlagMomentsComments
        or a1.commentSectionOpenDurationSeconds == nil then
        nil
    else
        tostring(a1.commentSectionOpenDurationSeconds)
    v3.avatar_outfit_try_on_duration_seconds = if not FFlagMomentsAvatarRecommendationActions
        or a1.avatarOutfitTryOnDurationSeconds == nil then
        nil
    else
        tostring(a1.avatarOutfitTryOnDurationSeconds)
    v3.avatar_outfit_buy_screen_open_duration_seconds = if not FFlagMomentsAvatarRecommendationActions
        or a1.avatarOutfitBuyScreenOpenDurationSeconds == nil then
        nil
    else
        tostring(a1.avatarOutfitBuyScreenOpenDurationSeconds)
    v3.robux_spent = if not FFlagMomentsAvatarRecommendationActions or a1.robuxSpent == nil then
        nil
    else
        tostring(a1.robuxSpent)
    v3.not_interested_category = if not FFlagMomentsNotInterested then nil else a1.notInterestedCategory
    v3.not_interested_comment = if not FFlagMomentsNotInterested then nil else a1.notInterestedComment
    v3.action_weight = if not a1.actionWeight then nil else tostring(a1.actionWeight)
    v3.moments_play_intent_id = v1
    v3.content_type = contentType
    v3.feed_type = feedType
    v2.customFields = v3

    TelemetryService:LogEvent(u31, v2)

    return v1
end