-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.createRecommendationTelemetry
-- Decompile time: 8.22 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.Signals)

local Analytics = require(Parent.MomentsCommon).Analytics
local Constants = require(Moments.Constants)

require(Moments.Enums.MomentsFeedType)

local emitRecommendationImpression = require(Moments.Analytics.emitRecommendationImpression)
local emitRecommendationAction = require(Moments.Analytics.emitRecommendationAction)
local emitRecommendationPreference = require(Moments.Analytics.emitRecommendationPreference)

require(Moments.SignalTracker)
require(script.Parent.FeedTypes)

local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCreatorFollowPreference = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local FFlagMomentsNotInterested = require(Moments.Flags.FFlagMomentsNotInterested)
local emitFeedCommentImpression = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(Moments.Analytics.emitFeedCommentImpression)
local emitFeedCommentAction = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(Moments.Analytics.emitFeedCommentAction)
local u69 = {
    AddReaction = Constants.RecommendationActionType.AddReaction,
    RemoveReaction = Constants.RecommendationActionType.RemoveReaction,
    Share = Constants.RecommendationActionType.Share,
    Report = Constants.RecommendationActionType.Report,
    Join = Constants.RecommendationActionType.Play,
}
u69.Comment = if not FFlagMomentsComments then nil else Constants.RecommendationActionType.Comment
u69.CommentDelete = if not FFlagMomentsComments then
    nil
else
    Constants.RecommendationActionType.CommentDelete
u69.CommentSectionOpen = if not FFlagMomentsComments then
    nil
else
    Constants.RecommendationActionType.CommentSectionOpen
u69.AvatarOutfitTryOn = if not FFlagMomentsAvatarRecommendationActions then
    nil
else
    Constants.RecommendationActionType.AvatarOutfitTryOn
u69.AvatarOutfitBuyScreenOpen = if not FFlagMomentsAvatarRecommendationActions then
    nil
else
    Constants.RecommendationActionType.AvatarOutfitBuyScreenOpen
u69.Purchase = if not FFlagMomentsAvatarRecommendationActions then
    nil
else
    Constants.RecommendationActionType.Purchase
u69.NotInterested = if not FFlagMomentsNotInterested then
    nil
else
    Constants.RecommendationActionType.NotInterested
local u142 = {AddFollow = true, RemoveFollow = true}
local u143 = {
    AddFollow = Constants.RecommendationPreferenceType.AddFollow,
    RemoveFollow = Constants.RecommendationPreferenceType.RemoveFollow,
}
local u149 = {
    AddReaction = "reaction_add",
    RemoveReaction = "reaction_remove",
    Share = "share",
    Report = "report",
    Join = "join",
}

local function getSignalValue(a1, a2) -- Line: 108; types: a2: table
    if a1 ~= "AddReaction" and a1 ~= "RemoveReaction" then
        return ""
    end

    return a2.reactionType or ""
end

return function(a1)
    -- Line: 115
    -- upvalues: emitRecommendationImpression (val), u69 (val), u142 (val), u149 (val), Analytics (val)
    -- upvalues: emitRecommendationAction (val), FFlagMomentsComments (val)
    -- upvalues: FFlagMomentsAvatarRecommendationActions (val), FFlagMomentsNotInterested (val)
    -- upvalues: FFlagMomentsCreatorFollowPreference (val), emitRecommendationPreference (val), Constants (val)
    -- upvalues: u143 (val), FFlagMomentsCommentLevelEvents (val), emitFeedCommentImpression (val)
    -- upvalues: emitFeedCommentAction (val)
    -- types: a1: table
    local getMomentsSessionId = a1.getMomentsSessionId
    local signalTracker = a1.signalTracker
    local feedType = a1.feedType

    return {
        logView = function(a1, a2)
            -- Line: 121
            -- upvalues: emitRecommendationImpression (upval), getMomentsSessionId (val), feedType (val)
            -- upvalues: signalTracker (val)
            emitRecommendationImpression({
                itemId = a1.itemId,
                tracingId = a1.tracingId or "",
                momentsSessionId = getMomentsSessionId(false),
                position = a2.itemPosition,
                durationSeconds = a2.durationSeconds,
                contentType = a1.contentType,
                feedType = feedType,
            })

            if signalTracker then
                signalTracker:recordSignal(a1.itemId, "View", (string.format("%.1f", a2.durationSeconds)))
            end
        end,
        logAction = function(a1, a2, a3)
            -- Line: 137
            -- upvalues: u69 (upval), signalTracker (val), u142 (upval), u149 (upval), Analytics (upval)
            -- upvalues: emitRecommendationAction (upval), FFlagMomentsComments (upval), getMomentsSessionId (val)
            -- upvalues: FFlagMomentsAvatarRecommendationActions (upval), FFlagMomentsNotInterested (upval)
            -- upvalues: feedType (val)
            -- types: a3: table
            local v1 = u69[a1]

            if v1 == nil then
                if signalTracker and u142[a1] then
                    signalTracker:recordSignal(a2.itemId, a1, if a1 == "AddReaction" then a3.reactionType or "" else not (a1 ~= "RemoveReaction") and a3.reactionType or "")
                end

                return nil
            end

            local v2 = u149[a1]

            if v2 ~= nil then
                Analytics.reportMomentsEngagement(v2)
            end

            local v3 = emitRecommendationAction
            local v4 = {itemId = a2.itemId, tracingId = a2.tracingId or ""}
            local momentsSessionId = if not FFlagMomentsComments then
                getMomentsSessionId(false)
            else
                if a3.momentsSessionId == nil then
                    getMomentsSessionId(false)
                else
                    a3.momentsSessionId
            v4.momentsSessionId = momentsSessionId
            v4.actionType = v1
            v4.reactionType = a3.reactionType
            v4.destinationPlaceId = a3.destinationPlaceId
            v4.commentText = a3.commentText
            v4.actionWeight = a3.actionWeight
            v4.contentType = a2.contentType
            v4.commentSectionOpenDurationSeconds = if not FFlagMomentsComments then
                nil
            else
                a3.commentSectionOpenDurationSeconds
            v4.avatarOutfitTryOnDurationSeconds = if not FFlagMomentsAvatarRecommendationActions then
                nil
            else
                a3.avatarOutfitTryOnDurationSeconds
            v4.avatarOutfitBuyScreenOpenDurationSeconds = if not FFlagMomentsAvatarRecommendationActions then
                nil
            else
                a3.avatarOutfitBuyScreenOpenDurationSeconds
            v4.robuxSpent = if not FFlagMomentsAvatarRecommendationActions then nil else a3.robuxSpent
            v4.notInterestedCategory = if not FFlagMomentsNotInterested then
                nil
            else
                a3.notInterestedCategory
            v4.notInterestedComment = if not FFlagMomentsNotInterested then nil else a3.notInterestedComment
            v4.feedType = feedType
            v3 = v3(v4)

            if signalTracker then
                signalTracker:recordSignal(a2.itemId, a1, if a1 == "AddReaction" then a3.reactionType or "" else not (a1 ~= "RemoveReaction") and a3.reactionType or "")
            end

            return v3
        end,
        logPreference = if not FFlagMomentsCreatorFollowPreference then
            nil
        else
            function(a1, a2)
                -- Line: 186
                -- upvalues: emitRecommendationPreference (upval), Constants (upval), u143 (upval), signalTracker (val)
                emitRecommendationPreference({
                    targetType = Constants.RecommendationPreferenceTargetType.User,
                    targetId = a2.targetId,
                    preferenceType = u143[a1],
                    tracingId = a2.tracingId or "",
                    itemId = a2.itemId,
                })

                if signalTracker and a2.itemId ~= nil and a2.itemId ~= "" then
                    signalTracker:recordSignal(a2.itemId, a1)
                end
            end,
        logCommentImpression = if not FFlagMomentsCommentLevelEvents then
            nil
        else
            function(a1) -- Line: 200; upvalues: emitFeedCommentImpression (upval), feedType (val)
                emitFeedCommentImpression(a1, feedType)
            end,
        logCommentAction = if not FFlagMomentsCommentLevelEvents then
            nil
        else
            function(a1) -- Line: 205; upvalues: emitFeedCommentAction (upval), feedType (val)
                emitFeedCommentAction(a1, feedType)
            end,
    }
end