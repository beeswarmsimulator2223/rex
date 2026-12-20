-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.createMomentsFeedSource
-- Decompile time: 31.76 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.Signals)

local Promise = require(Parent.Promise)
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local SharedFlags = require(Parent.SharedFlags)

require(Moments.Components.Feed)

local Analytics = MomentsCommon.Analytics
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource

require(Moments.SignalTracker)

local MomentsGetMomentsTrendingStore = require(Parent.DataHydration.MomentsGetMomentsTrendingStore)
local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)

require(Parent.DataHydration.MomentsStoreTypes)

local createPendingFeedGetter = require(script.Parent.createPendingFeedGetter)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local fetchMomentsByIds = require(script.Parent.fetchMomentsByIds)
local deferAvatarMomentFeedItems = require(script.Parent.deferAvatarMomentFeedItems)
local hydrateAvatarMomentFeedItems = require(script.Parent.hydrateAvatarMomentFeedItems)
local shouldShowMomentInFeed = require(script.Parent.shouldShowMomentInFeed)
local reportUnavailableFeedItem = require(script.Parent.reportUnavailableFeedItem)
local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)

require(Moments.Stores.GetDeepLinkStore.createDeepLinkStore)

local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsModeratedMomentPage = require(Moments.Flags.FFlagMomentsModeratedMomentPage)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsCommentDeepLinks = SharedFlags.FFlagMomentsCommentDeepLinks
local MomentsGetMomentsCommentsStore = if not FFlagMomentsComments then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local MomentStatus = MomentsTypes.Enums.MomentStatus

local function withCommentsSeeding(a1, a2, a3, a4) -- Line: 58; types: a1: function?, a3: number?
    if a2 ~= nil and a3 ~= nil and a4 ~= nil then
        return function() -- Line: 70; upvalues: a1 (val), a2 (val), a4 (val), a3 (val)
            if a1 ~= nil then
                a1()
            end

            a2.upsertMomentComments(a4, a3)
        end
    end

    return a1
end

local function defaultFetchDeepLinkedMoments(a1, a2)
    -- Line: 100
    -- upvalues: Promise (val), fetchMomentsByIds (val)
    -- types: a1: string, a2: string?
    return (Promise.resolve()):andThen(function()
        -- Line: 101
        -- upvalues: fetchMomentsByIds (upval), a1 (val), a2 (val)
        return fetchMomentsByIds(
            {a1},
            a2
        )
    end)
end

local function mergeCommentsByFeedItemId(a1, a2) -- Line: 113
    if a2 == nil then
        return a1
    end

    local v1 = a1 or {}

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local function hasDeepLinkIdentity(a1, a2) -- Line: 127; types: a2: string
    if a1.momentId == a2 then
        return true
    end

    local recommendationMetadata = a1.recommendationMetadata
    local v1 = false

    if recommendationMetadata ~= nil then
        v1 = recommendationMetadata.feedItemId == a2
    end

    return v1
end

local function findDeepLinkTarget(a1, a2) -- Line: 135; types: a1: table, a2: string
    local recommendationMetadata, v1
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1, v2, v3 do
        if j.momentId ~= v4 then
            recommendationMetadata = j.recommendationMetadata
            v1 = false

            if recommendationMetadata ~= nil then
                v1 = recommendationMetadata.feedItemId == v4
            end
        else
            v1 = true
        end

        if v1 then
            return j
        end
    end

    return nil
end

local function makeUnavailableMomentItem(a1, a2, a3)
    -- Line: 146
    -- upvalues: MomentStatus (val)
    -- types: a1: string, a2: table, a3: table
    local recommendationMetadata, recommendationMetadata_2, v1, v2
    local v3 = a2
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a3

    for i, j in v3, v4, v5 do
        if j.momentId ~= v6 then
            recommendationMetadata = j.recommendationMetadata
            v2 = false

            if recommendationMetadata ~= nil then
                v2 = recommendationMetadata.feedItemId == v6
            end
        else
            v2 = true
        end

        if v2 then
            v1 = j

            if not v1 then
                v3 = v7
                v4 = nil
                v5 = nil

                for k, n in v3, v4, v5 do
                    if n.momentId ~= v6 then
                        recommendationMetadata_2 = n.recommendationMetadata
                        v2 = false

                        if recommendationMetadata_2 ~= nil then
                            v2 = recommendationMetadata_2.feedItemId == v6
                        end
                    else
                        v2 = true
                    end

                    if v2 then
                        v1 = n
                        v3 = false

                        if v1 ~= nil then
                            v3 = false

                            if v1.status ~= MomentStatus.Deleted then
                                v3 = v1.isModerated == true
                            end
                        end

                        return {kind = "unavailableMoment", targetId = v6, isModerated = v3}
                    end
                end

                v1 = nil
            end

            v3 = false

            if v1 ~= nil then
                v3 = false

                if v1.status ~= MomentStatus.Deleted then
                    v3 = v1.isModerated == true
                end
            end

            return {kind = "unavailableMoment", targetId = v6, isModerated = v3}
        end
    end

    v1 = nil

    if not v1 then
        v3 = v7
        v4 = nil
        v5 = nil

        for m, i5 in v3, v4, v5 do
            if i5.momentId ~= v6 then
                recommendationMetadata_2 = i5.recommendationMetadata
                v2 = false

                if recommendationMetadata_2 ~= nil then
                    v2 = recommendationMetadata_2.feedItemId == v6
                end
            else
                v2 = true
            end

            if v2 then
                v1 = i5
                v3 = false

                if v1 ~= nil then
                    v3 = false

                    if v1.status ~= MomentStatus.Deleted then
                        v3 = v1.isModerated == true
                    end
                end

                return {kind = "unavailableMoment", targetId = v6, isModerated = v3}
            end
        end

        v1 = nil
    end

    v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.status ~= MomentStatus.Deleted then
            v3 = v1.isModerated == true
        end
    end

    return {kind = "unavailableMoment", targetId = v6, isModerated = v3}
end

local function loadDeepLinkedMomentsForUnavailableDialog(a1, a2, a3, a4)
    -- Line: 158
    -- upvalues: Promise (val)
    -- types: a1: function, a2: string, a3: string?, a4: number
    local v1, v2 = Promise.race({
        a1(a2, a3):catch(function() -- Line: 165
            return nil
        end),
        (Promise.delay(a4):andThen(function() -- Line: 168
            return nil
        end)),
    }):await()

    if v1 and type(v2) == "table" then
        return v2
    end

    return nil
end

return function(a1, a2)
    -- Line: 179
    -- upvalues: MomentsGetMomentsTrendingStore (val), FFlagMomentsComments (val), MomentsGetMomentsCommentsStore (val)
    -- upvalues: GetDeepLinkStore (val), defaultFetchDeepLinkedMoments (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: getLocalUserId (val), createPendingFeedGetter (val), MomentsGetMomentsUserStore (val)
    -- upvalues: RecommendationSource (val), GetReactionsStore (val), GetShareCountsStore (val)
    -- upvalues: shouldShowMomentInFeed (val), FFlagMomentsCommentDeepLinks (val)
    -- upvalues: loadDeepLinkedMomentsForUnavailableDialog (val), FFlagMomentsModeratedMomentPage (val)
    -- upvalues: makeUnavailableMomentItem (val), Analytics (val), reportUnavailableFeedItem (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), FFlagMomentsDeferAvatarPostsHydration (val)
    -- upvalues: deferAvatarMomentFeedItems (val), MomentsGetPostAssetStore (val), hydrateAvatarMomentFeedItems (val)
    -- types: a2: table?
    local u3 = a2

    if not u3 then
        u3 = {}
    end

    local trendingStore = if u3.trendingStore == nil then
        MomentsGetMomentsTrendingStore(false)
    else
        u3.trendingStore
    local commentsStore = nil

    if FFlagMomentsComments then
        commentsStore = u3.commentsStore

        if commentsStore == nil and MomentsGetMomentsCommentsStore ~= nil then
            commentsStore = MomentsGetMomentsCommentsStore(false)
        end
    end

    local deepLinkStore = u3.deepLinkStore

    if not deepLinkStore then
        deepLinkStore = GetDeepLinkStore()
    end

    local fetchDeepLinkedMoments = u3.fetchDeepLinkedMoments

    if not fetchDeepLinkedMoments then
        fetchDeepLinkedMoments = defaultFetchDeepLinkedMoments
    end

    local u28 = u3.deepLinkFetchTimeoutSeconds or 20
    local u29 = nil
    local v1 = nil

    if FFlagMomentsOptimisticProfilePending then
        local localUserId = u3.localUserId or getLocalUserId()

        if localUserId ~= nil then
            v1 = createPendingFeedGetter(localUserId, u3.userStore or MomentsGetMomentsUserStore(false))
        end
    end

    return {
        id = "trending",
        getPendingItems = v1,
        recommendationSource = RecommendationSource.Trending,
        fetchAsync = function(a1_2)
            -- Line: 212
            -- upvalues: commentsStore (ref), u29 (ref), u3 (val), trendingStore (val), a1 (val)
            -- upvalues: GetReactionsStore (upval), GetShareCountsStore (upval), deepLinkStore (val)
            -- upvalues: shouldShowMomentInFeed (upval), FFlagMomentsCommentDeepLinks (upval)
            -- upvalues: loadDeepLinkedMomentsForUnavailableDialog (upval), fetchDeepLinkedMoments (val), u28 (val)
            -- upvalues: FFlagMomentsModeratedMomentPage (upval), makeUnavailableMomentItem (upval)
            -- upvalues: FFlagMomentsComments (upval), FFlagMomentsOptimisticProfilePending (upval), Analytics (upval)
            -- upvalues: RecommendationSource (upval), reportUnavailableFeedItem (upval)
            -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval)
            -- upvalues: deferAvatarMomentFeedItems (upval), MomentsGetPostAssetStore (upval)
            -- upvalues: hydrateAvatarMomentFeedItems (upval)
            local u366, v1, v2, v3, v4, v5
            local u357 = if commentsStore == nil then nil else commentsStore.getOwnerGeneration(false)
            local signalTracker = u3.signalTracker
            local v6 = if not signalTracker then nil else signalTracker:getSignalsPayload()
            local v7, v8 = trendingStore.getTrending(a1(false), a1_2 or u29, v6):await()

            if not v7 then
                error(v8)
            end

            local commentsByFeedItemId = v8.commentsByFeedItemId

            if commentsByFeedItemId ~= nil then
                v5 = {}

                for i, j in commentsByFeedItemId do
                    v5[i] = j
                end

                u366 = v5
            else
                u366 = nil
            end

            u29 = v8.nextCursor or u29

            if a1_2 == nil then
                GetReactionsStore(false).clear()
                GetShareCountsStore(false).clear()
            end

            GetReactionsStore(false).setBatchReactionCounts(
                v8.reactionsByMomentId or {}
            )

            GetShareCountsStore(false).setBatchShareCounts(
                v8.shareInfoByMomentId or {}
            )

            local v9 = {}
            v5 = nil
            local momentId = nil
            local momentId_2 = nil

            if a1_2 ~= nil then
                v1 = a1_2
            else
                local u263 = deepLinkStore.getDeepLinkedMomentId(false)
                local v10 = deepLinkStore.getDeepLinkedMomentTargetIdType(false)

                if u263 == nil then
                    v1 = a1_2
                else
                    local recommendationMetadata_2, v11
                    v2 = {}
                    v3 = nil
                    local v12 = nil
                    v4 = nil
                    v1 = a1_2

                    for k, n in v8.moments, v12, v4 do
                        v2[n.momentId] = true

                        if v3 == nil then
                            if n.momentId ~= u263 then
                                recommendationMetadata_2 = n.recommendationMetadata
                                v11 = false

                                if recommendationMetadata_2 ~= nil then
                                    v11 = recommendationMetadata_2.feedItemId == u263
                                end
                            else
                                v11 = true
                            end

                            if v11 then
                                v3 = n
                            end
                        end
                    end

                    local v13 = false
                    v12 = false
                    local feedItemId = nil
                    local v14 = false

                    if v3 ~= nil then
                        v14 = shouldShowMomentInFeed(v3)
                    end

                    if not v14 then
                        local v15 = loadDeepLinkedMomentsForUnavailableDialog(fetchDeepLinkedMoments, u263, v10, u28)

                        if v15 ~= nil then
                            local recommendationMetadata, v16, v17
                            v11 = u366
                            local commentsByFeedItemId_2 = v15.commentsByFeedItemId

                            if commentsByFeedItemId_2 ~= nil then
                                v16 = v11 or {}

                                for m, i5 in commentsByFeedItemId_2 do
                                    v16[m] = i5
                                end

                                u366 = v16
                            else
                                u366 = v11
                            end

                            if v15.reactionsByMomentId then
                                GetReactionsStore(false).setBatchReactionCounts(v15.reactionsByMomentId)
                            end

                            if v15.shareInfoByMomentId then
                                GetShareCountsStore(false).setBatchShareCounts(v15.shareInfoByMomentId)
                            end

                            local v18 = nil
                            v16 = nil

                            for i6, i7 in v15.moments, v18, v16 do
                                if i7.momentId ~= u263 then
                                    recommendationMetadata = i7.recommendationMetadata
                                    v17 = false

                                    if recommendationMetadata ~= nil then
                                        v17 = recommendationMetadata.feedItemId == u263
                                    end
                                else
                                    v17 = true
                                end

                                if shouldShowMomentInFeed(i7) and v17 then
                                    table.insert(
                                        v9,
                                        {kind = "moment", moment = i7}
                                    )

                                    v13 = true

                                    if FFlagMomentsCommentDeepLinks then
                                        feedItemId = i7.recommendationMetadata.feedItemId
                                    end
                                end
                            end

                            if FFlagMomentsModeratedMomentPage and not v13 then
                                table.insert(v9, (makeUnavailableMomentItem(u263, v15.moments, v8.moments)))
                            end
                        end
                    else
                        table.insert(
                            v9,
                            {kind = "moment", moment = v3}
                        )

                        momentId = v3.momentId
                        v13 = true

                        if FFlagMomentsCommentDeepLinks then
                            feedItemId = v3.recommendationMetadata.feedItemId
                        end
                    end

                    if v13 or v12 then
                        local u273 = v12

                        if u273 then
                            u273 = not FFlagMomentsModeratedMomentPage
                        end

                        local u285 = feedItemId

                        function v5()
                            -- Line: 332
                            -- upvalues: deepLinkStore (upval), u263 (val), FFlagMomentsCommentDeepLinks (upval)
                            -- upvalues: u285 (val), u273 (val), u3 (upval)
                            if (deepLinkStore.getDeepLinkedMomentId(false)) == u263 then
                                deepLinkStore.setDeepLinkedMomentId(nil)

                                if FFlagMomentsCommentDeepLinks then
                                    deepLinkStore.resolvePendingCommentsTarget(u263, u285)
                                end

                                if u273 and u3.onDeepLinkedMomentUnavailable ~= nil then
                                    u3.onDeepLinkedMomentUnavailable()
                                end
                            end
                        end
                    end
                end
            end

            if FFlagMomentsComments then
                local u332 = v5
                local u333 = commentsStore
                v5 = if u333 == nil then
                    u332
                else
                    if u357 == nil then
                        u332
                    else
                        if u366 ~= nil then
                            function() -- Line: 70; upvalues: u332 (val), u333 (val), u366 (val), u357 (val)
                                if u332 ~= nil then
                                    u332()
                                end

                                u333.upsertMomentComments(u366, u357)
                            end
                        else
                            u332
            end

            local v19 = v9[1]

            if FFlagMomentsOptimisticProfilePending and v1 == nil and v19 ~= nil then
                if v19.kind == "moment" then
                    momentId_2 = v19.moment.momentId
                elseif v19.kind == "unavailableMoment" then
                    momentId_2 = v19.targetId
                end
            end

            v2 = nil
            v3 = nil

            for i8, i9 in v8.moments, v2, v3 do
                Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Trending)

                v4 = false

                if momentId ~= nil then
                    v4 = i9.momentId == momentId
                end

                if not v4 then
                    if not shouldShowMomentInFeed(i9) then
                        reportUnavailableFeedItem(i9, RecommendationSource.Trending)
                    else
                        table.insert(
                            v9,
                            {kind = "moment", moment = i9}
                        )
                    end
                end
            end

            if FFlagMomentsRenderAvatarPostsInFeed then
                if not FFlagMomentsDeferAvatarPostsHydration then
                    v9 = hydrateAvatarMomentFeedItems(v9, u3.postAssetStore or MomentsGetPostAssetStore(false))
                else
                    deferAvatarMomentFeedItems(v9, u3.postAssetStore or MomentsGetPostAssetStore(false))
                end
            end

            return {
                items = v9,
                initialMomentId = momentId_2,
                nextCursor = v8.nextCursor,
                onAccepted = v5,
            }
        end,
    }
end