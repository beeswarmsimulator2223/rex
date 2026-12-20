-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.createFollowingFeedSource
-- Decompile time: 7.40 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
require(Moments.Components.Feed)

local Analytics = MomentsCommon.Analytics
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local MomentsGetMomentsFollowingStore = require(Parent.DataHydration.MomentsGetMomentsFollowingStore)
local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)

require(Parent.DataHydration.MomentsStoreTypes)

local deferAvatarMomentFeedItems = require(script.Parent.deferAvatarMomentFeedItems)
local hydrateAvatarMomentFeedItems = require(script.Parent.hydrateAvatarMomentFeedItems)
local shouldShowMomentInFeed = require(script.Parent.shouldShowMomentInFeed)
local reportUnavailableFeedItem = require(script.Parent.reportUnavailableFeedItem)
local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration
local MomentsGetMomentsCommentsStore = if not FFlagMomentsComments then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsCommentsStore)

return function(a1)
    -- Line: 46
    -- upvalues: MomentsGetMomentsFollowingStore (val), FFlagMomentsComments (val), MomentsGetMomentsCommentsStore (val)
    -- upvalues: RecommendationSource (val), GetReactionsStore (val), GetShareCountsStore (val), Analytics (val)
    -- upvalues: shouldShowMomentInFeed (val), reportUnavailableFeedItem (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), FFlagMomentsDeferAvatarPostsHydration (val)
    -- upvalues: deferAvatarMomentFeedItems (val), MomentsGetPostAssetStore (val), hydrateAvatarMomentFeedItems (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local followingStore = if u2.followingStore == nil then
        MomentsGetMomentsFollowingStore(false)
    else
        u2.followingStore
    local commentsStore = nil

    if FFlagMomentsComments then
        commentsStore = u2.commentsStore

        if commentsStore == nil and MomentsGetMomentsCommentsStore ~= nil then
            commentsStore = MomentsGetMomentsCommentsStore(false)
        end
    end

    return {
        id = "following",
        endsWithCaughtUp = true,
        recommendationSource = RecommendationSource.Following,
        fetchAsync = function(a1)
            -- Line: 64
            -- upvalues: commentsStore (ref), followingStore (val), GetReactionsStore (upval)
            -- upvalues: GetShareCountsStore (upval), Analytics (upval), RecommendationSource (upval)
            -- upvalues: shouldShowMomentInFeed (upval), reportUnavailableFeedItem (upval)
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval)
            -- upvalues: deferAvatarMomentFeedItems (upval), u2 (val), MomentsGetPostAssetStore (upval)
            -- upvalues: hydrateAvatarMomentFeedItems (upval), FFlagMomentsComments (upval)
            local u6 = if commentsStore == nil then nil else commentsStore.getOwnerGeneration(false)
            local v1, v2 = followingStore.getFollowing(a1):await()

            if not v1 then
                error(v2)
            end

            GetReactionsStore(false).setBatchReactionCounts(
                v2.reactionsByMomentId or {}
            )

            GetShareCountsStore(false).setBatchShareCounts(
                v2.shareInfoByMomentId or {}
            )

            local v3 = {}

            for i, j in v2.moments do
                Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Following)

                if not shouldShowMomentInFeed(j) then
                    reportUnavailableFeedItem(j, RecommendationSource.Following)
                else
                    table.insert(
                        v3,
                        {kind = "moment", moment = j}
                    )
                end
            end

            if FFlagMomentsRenderAvatarPostsInFeed then
                if not FFlagMomentsDeferAvatarPostsHydration then
                    v3 = hydrateAvatarMomentFeedItems(v3, u2.postAssetStore or MomentsGetPostAssetStore(false))
                else
                    deferAvatarMomentFeedItems(v3, u2.postAssetStore or MomentsGetPostAssetStore(false))
                end
            end

            local v4 = nil
            local commentsByFeedItemId = v2.commentsByFeedItemId

            if FFlagMomentsComments
                and commentsStore ~= nil
                and u6 ~= nil
                and commentsByFeedItemId ~= nil then
                local u89 = commentsStore

                function v4() -- Line: 108; upvalues: u89 (val), commentsByFeedItemId (val), u6 (val)
                    u89.upsertMomentComments(commentsByFeedItemId, u6)
                end
            end

            return {items = v3, nextCursor = v2.nextCursor, onAccepted = v4}
        end,
    }
end