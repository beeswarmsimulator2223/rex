-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment
-- Decompile time: 7.62 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Moments.Components.Feed.FeedTypes)

local MomentItem = require(script.MomentItem)
local MomentItemSkeleton = require(script.MomentItemSkeleton)

require(script.createMomentStore)

local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsHideOfficialContentLabel = SharedFlags.FFlagMomentsHideOfficialContentLabel
local FStringMomentsOfficialContentCreatorIds = require(Moments.Flags.FStringMomentsOfficialContentCreatorIds)
local parseUserAllowList = require(Moments.Utils.parseUserAllowList)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)
local toMediaItem = require(Moments.Components.Feed.Media.toMediaItem)
local Comments = require(Moments.Components.Comments)
local MomentMediaView = MomentsCommon.Media.MomentMediaView

local function momentAttribution(a1) -- Line: 55; upvalues: makeRecommendationAttribution (val)
    if a1 == nil then
        return nil
    end

    return makeRecommendationAttribution(a1.recommendationMetadata, a1)
end

local function createMediaSurface(a1)
    -- Line: 64
    -- upvalues: toMediaItem (val), React (val), MomentMediaView (val), GetMomentsPreferencesStore (val)
    local v1 = toMediaItem({kind = "moment", moment = a1})

    if v1 == nil then
        return nil
    end

    return React.createElement(
        MomentMediaView,
        {
            suppressTapToToggle = true,
            momentId = v1.momentId,
            posterContent = v1.posterContent,
            showLoadingSkeleton = v1.captureType == Enum.CaptureType.Video,
            getScaleType = GetMomentsPreferencesStore(false).getMediaScaleType,
        }
    )
end

return {
    {
        kind = "moment",
        getKey = function(a1) -- Line: 90
            local moment = a1.moment
            local recommendationMetadata = moment.recommendationMetadata

            if recommendationMetadata
                and recommendationMetadata.feedItemId
                and recommendationMetadata.feedItemId ~= "" then
                return recommendationMetadata.feedItemId
            end

            return moment.momentId
        end,
        getAttribution = function(a1) -- Line: 106; upvalues: momentAttribution (val)
            return momentAttribution(a1.moment)
        end,
        render = function(a1, a2)
            -- Line: 110
            -- upvalues: GetFFlagMomentsRenderPostAssets (val), toMediaItem (val), React (val), MomentMediaView (val)
            -- upvalues: GetMomentsPreferencesStore (val), makeRecommendationAttribution (val)
            -- upvalues: FFlagMomentsAvatarLookTryOn (val), FFlagMomentsHideOfficialContentLabel (val)
            -- upvalues: parseUserAllowList (val), FStringMomentsOfficialContentCreatorIds (val)
            -- upvalues: FFlagMomentsOptimisticProfilePending (val), MomentsTypes (val), SharedFlags (val)
            -- upvalues: Comments (val), MomentItem (val), createMediaSurface (val), FFlagMomentsServeEDPVideos (val)
            -- upvalues: MomentItemSkeleton (val)
            -- types: a2: number
            local v1
            local moment = a1.moment

            if moment == nil then
                return nil
            end

            local v2 = nil

            if not GetFFlagMomentsRenderPostAssets() then
                local v3 = toMediaItem(a1)

                if v3 ~= nil then
                    v2 = React.createElement(
                        MomentMediaView,
                        {
                            suppressTapToToggle = true,
                            momentId = v3.momentId,
                            posterContent = v3.posterContent,
                            showLoadingSkeleton = v3.captureType == Enum.CaptureType.Video,
                            getScaleType = GetMomentsPreferencesStore(false).getMediaScaleType,
                        }
                    )
                end
            end

            local recommendationMetadata = moment.recommendationMetadata
            local v4 = if moment ~= nil then
                makeRecommendationAttribution(moment.recommendationMetadata, moment)
            else
                nil
            local v5 = moment.metadata.partnerUploadType == "influencer"
            local v6 = {
                kind = "experience",
                momentId = moment.momentId,
                creatorId = moment.creatorId,
                placeId = moment.metadata.placeId or 0,
                universeId = moment.metadata.universeId or 0,
                outfitId = if not FFlagMomentsAvatarLookTryOn then nil else moment.metadata.outfitId,
                isSponsored = v5,
            }

            if not FFlagMomentsHideOfficialContentLabel then
                v1 = nil
            else
                v1 = false

                if moment.creatorId ~= nil then
                    v1 = parseUserAllowList(FStringMomentsOfficialContentCreatorIds, moment.creatorId)
                end
            end

            v6.isOfficialContent = v1
            v6.description = moment.metadata.description
            v6.isModerated = moment.isModerated == true
            v6.isPending = FFlagMomentsOptimisticProfilePending
                and moment.status == MomentsTypes.Enums.MomentStatus.Pending
            v6.commentCount = if not SharedFlags.FFlagMomentsComments then
                nil
            else
                Comments.getSeededCommentCount(moment.comments)
            v6.feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId
            v6.feedSessionId = if recommendationMetadata == nil then
                nil
            else
                recommendationMetadata.tracingId
            v6.contentType = if v4 == nil then nil else v4.contentType
            v1 = React.createElement(
                MomentItem,
                {
                    data = v6,
                    mediaSurface = v2,
                    renderMediaSurface = if not GetFFlagMomentsRenderPostAssets() then nil else createMediaSurface,
                    moment = moment,
                }
            )

            if FFlagMomentsServeEDPVideos and moment.entityType == "edpVideo" then
                return React.createElement(
                    require(script.EdpVideoEligibility.EdpVideoEligibilityContainer),
                    {
                        momentId = moment.momentId,
                        universeId = moment.metadata.universeId,
                        content = v1,
                        loadingContent = React.createElement(MomentItemSkeleton),
                    }
                )
            end

            return v1
        end,
    },
    {
        kind = "skeleton",
        getKey = function(a1) -- Line: 207
            return "__feed_skeleton__"
        end,
        getAttribution = function(a1) -- Line: 212
            return nil
        end,
        render = function(a1, a2) -- Line: 216; upvalues: React (val), MomentItemSkeleton (val); types: a2: number
            return React.createElement(MomentItemSkeleton)
        end,
    },
}