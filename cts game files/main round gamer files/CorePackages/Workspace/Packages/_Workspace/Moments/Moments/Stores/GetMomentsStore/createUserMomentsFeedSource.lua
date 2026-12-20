-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.createUserMomentsFeedSource
-- Decompile time: 19.41 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsTypes = require(Parent.MomentsTypes)
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)

require(Moments.Components.Feed)

local Analytics = MomentsCommon.Analytics
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)

require(Parent.DataHydration.MomentsStoreTypes)

local createPendingFeedGetter = require(script.Parent.createPendingFeedGetter)
local fetchMomentsByIds = require(script.Parent.fetchMomentsByIds)
local deferAvatarMomentFeedItems = require(script.Parent.deferAvatarMomentFeedItems)
local hydrateAvatarMomentFeedItems = require(script.Parent.hydrateAvatarMomentFeedItems)
local shouldShowMomentInFeed = require(script.Parent.shouldShowMomentInFeed)
local reportUnavailableFeedItem = require(script.Parent.reportUnavailableFeedItem)
local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local GetDeletedMomentsStore = require(Moments.Stores.GetDeletedMomentsStore)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRemoveDeletedFromProfile = SharedFlags.FFlagMomentsRemoveDeletedFromProfile
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsStatsDeepLink = SharedFlags.FFlagMomentsStatsDeepLink
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType
local MomentsGetMomentsCommentsStore = if not FFlagMomentsComments then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsCommentsStore)

local function defaultFetchStatsMoment(a1)
    -- Line: 79
    -- upvalues: Promise (val), fetchMomentsByIds (val), ShareLinkTargetIdType (val)
    -- types: a1: string
    return (Promise.resolve()):andThen(function()
        -- Line: 80
        -- upvalues: fetchMomentsByIds (upval), a1 (val), ShareLinkTargetIdType (upval)
        return fetchMomentsByIds(
            {a1},
            ShareLinkTargetIdType.FeedItemId
        )
    end)
end

local function loadStatsMoment(a1, a2, a3)
    -- Line: 86
    -- upvalues: Promise (val)
    -- types: a1: function, a2: string, a3: number
    local v1, v2 = Promise.race({
        a1(a2):catch(function() -- Line: 91
            return nil
        end),
        (Promise.delay(a3):andThen(function() -- Line: 94
            return nil
        end)),
    }):await()

    if v1 and type(v2) == "table" then
        return v2
    end

    return nil
end

local function mergeCommentsByFeedItemId(a1, a2) -- Line: 104
    if a2 == nil then
        return a1
    end

    local v1 = a1 or {}

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local function findMomentForFeedItem(a1, a2) -- Line: 118; types: a1: table, a2: string
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
            continue
        end

        if j.moment.recommendationMetadata.feedItemId == a2 then
            return i, j.moment.momentId
        end
    end

    return nil, nil
end

return function(a1, a2)
    -- Line: 130
    -- upvalues: MomentsGetMomentsUserStore (val), FFlagMomentsComments (val), MomentsGetMomentsCommentsStore (val)
    -- upvalues: FFlagProfileRenderAvatarMoments (val), MomentsGetPostAssetStore (val), FFlagMomentsStatsDeepLink (val)
    -- upvalues: loadStatsMoment (val), defaultFetchStatsMoment (val), FFlagMomentsRemoveDeletedFromProfile (val)
    -- upvalues: FFlagMomentsOptimisticProfilePending (val), GetDeletedMomentsStore (val), shouldShowMomentInFeed (val)
    -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), deferAvatarMomentFeedItems (val)
    -- upvalues: hydrateAvatarMomentFeedItems (val), GetReactionsStore (val), GetShareCountsStore (val)
    -- upvalues: createPendingFeedGetter (val), RecommendationSource (val), Analytics (val)
    -- upvalues: reportUnavailableFeedItem (val), findMomentForFeedItem (val)
    -- types: a1: number, a2: table?
    local postAssetStore
    local u3 = a2

    if not u3 then
        u3 = {}
    end

    local userStore = if u3.userStore == nil then
        MomentsGetMomentsUserStore(false)
    else
        u3.userStore
    local commentsStore = nil

    if FFlagMomentsComments then
        commentsStore = u3.commentsStore

        if commentsStore == nil and MomentsGetMomentsCommentsStore ~= nil then
            commentsStore = MomentsGetMomentsCommentsStore(false)
        end
    end

    if not FFlagProfileRenderAvatarMoments then
        postAssetStore = nil
    else
        postAssetStore = u3.postAssetStore

        if not postAssetStore then
            postAssetStore = MomentsGetPostAssetStore(false)
        end
    end

    local initialIndex = u3.initialIndex
    local statsFeedItemId = if not FFlagMomentsStatsDeepLink then nil else u3.statsFeedItemId
    local u31 = nil

    local function loadStatsFeedItem(a1_2)
        -- Line: 150
        -- upvalues: loadStatsMoment (upval), u3 (val), defaultFetchStatsMoment (upval)
        -- upvalues: FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval)
        -- upvalues: GetDeletedMomentsStore (upval), a1 (val), shouldShowMomentInFeed (upval)
        -- upvalues: FFlagProfileRenderAvatarMoments (upval), postAssetStore (val)
        -- upvalues: FFlagMomentsDeferAvatarPostsHydration (upval), deferAvatarMomentFeedItems (upval)
        -- upvalues: hydrateAvatarMomentFeedItems (upval), GetReactionsStore (upval), GetShareCountsStore (upval)
        -- types: a1_2: string
        local v1 = loadStatsMoment(u3.fetchStatsMoment or defaultFetchStatsMoment, a1_2, u3.statsMomentFetchTimeoutSeconds or 20)

        if v1 == nil then
            return nil, nil
        end

        local v2 = if FFlagMomentsRemoveDeletedFromProfile then
            GetDeletedMomentsStore(false).getDeletedIds(false)
        else
            if not FFlagMomentsOptimisticProfilePending then
                nil
            else
                GetDeletedMomentsStore(false).getDeletedIds(false)
        local v3 = {}

        for i, j in v1.moments do
            if j.recommendationMetadata.feedItemId == a1_2
                and j.creatorId == a1
                and shouldShowMomentInFeed(j) then
                if v2 ~= nil and table.find(v2, j.momentId) ~= nil then
                    continue
                end

                table.insert(
                    v3,
                    {kind = "moment", moment = j}
                )
                break
            end
        end

        if FFlagProfileRenderAvatarMoments and postAssetStore ~= nil then
            if not FFlagMomentsDeferAvatarPostsHydration then
                v3 = hydrateAvatarMomentFeedItems(v3, postAssetStore)
            else
                deferAvatarMomentFeedItems(v3, postAssetStore)
            end
        end

        local v4 = v3[1]

        if v4 == nil then
            return nil, nil
        end

        GetReactionsStore(false).setBatchReactionCounts(
            v1.reactionsByMomentId or {}
        )

        GetShareCountsStore(false).setBatchShareCounts(
            v1.shareInfoByMomentId or {}
        )

        return v4, v1.commentsByFeedItemId
    end

    return {
        id = ("profile:%*"):format(a1),
        initialMomentId = if not FFlagMomentsOptimisticProfilePending then nil else u3.initialMomentId,
        getPendingItems = if not FFlagMomentsOptimisticProfilePending then nil else createPendingFeedGetter(a1, userStore),
        recommendationSource = RecommendationSource.Profile,
        fetchAsync = function(a1_2)
            -- Line: 199
            -- upvalues: commentsStore (ref), FFlagMomentsStatsDeepLink (upval), statsFeedItemId (ref), u31 (ref)
            -- upvalues: userStore (val), a1 (val), FFlagProfileRenderAvatarMoments (upval), GetReactionsStore (upval)
            -- upvalues: GetShareCountsStore (upval), FFlagMomentsRemoveDeletedFromProfile (upval)
            -- upvalues: FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStore (upval), Analytics (upval)
            -- upvalues: RecommendationSource (upval), shouldShowMomentInFeed (upval), reportUnavailableFeedItem (upval)
            -- upvalues: FFlagMomentsDeferAvatarPostsHydration (upval), postAssetStore (val)
            -- upvalues: deferAvatarMomentFeedItems (upval), hydrateAvatarMomentFeedItems (upval), initialIndex (val)
            -- upvalues: findMomentForFeedItem (upval), loadStatsFeedItem (val), FFlagMomentsComments (upval), u3 (val)
            local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
            local u353 = if commentsStore == nil then nil else commentsStore.getOwnerGeneration(false)
            local v11 = nil
            local v12 = {}
            local nextCursor = a1_2
            local v13 = a1_2 == nil
            local v14 = if not FFlagMomentsStatsDeepLink then
                nil
            else
                if not v13 then nil else statsFeedItemId
            local v15 = nil

            if FFlagMomentsStatsDeepLink and v13 then
                u31 = nil
            end

            repeat
                v9, v10 = userStore.getUserMoments(a1, nextCursor):await()

                if not v9 then
                    error(v10)
                end

                v1 = if not FFlagProfileRenderAvatarMoments then nil else {}

                if v10.commentsByFeedItemId ~= nil then
                    v11 = v11 or {}

                    for i, j in v10.commentsByFeedItemId do
                        v11[i] = j
                    end
                end

                GetReactionsStore(false).setBatchReactionCounts(
                    v10.reactionsByMomentId or {}
                )

                GetShareCountsStore(false).setBatchShareCounts(
                    v10.shareInfoByMomentId or {}
                )

                v2 = if FFlagMomentsRemoveDeletedFromProfile then
                    GetDeletedMomentsStore(false).getDeletedIds(false)
                else
                    if not FFlagMomentsOptimisticProfilePending then
                        nil
                    else
                        GetDeletedMomentsStore(false).getDeletedIds(false)
                v4 = nil
                v5 = nil

                for k, n in v10.moments, v4, v5 do
                    Analytics.reportMomentsFeedItemsReceived(RecommendationSource.Profile)

                    if not FFlagMomentsStatsDeepLink or u31 == nil or n.momentId ~= u31 then
                        v6 = false

                        if v2 ~= nil then
                            v6 = table.find(v2, n.momentId) ~= nil
                        end

                        v7 = shouldShowMomentInFeed(n)

                        if v6 then
                            if not v6 then
                                reportUnavailableFeedItem(n, RecommendationSource.Profile)
                            else
                                Analytics.reportMomentsFeedItemFiltered("deleted", RecommendationSource.Profile)
                            end
                        elseif v7 then
                            v8 = {kind = "moment", moment = n}
                            table.insert(if v1 == nil then v12 else v1, v8)
                        elseif not v6 then
                            reportUnavailableFeedItem(n, RecommendationSource.Profile)
                        else
                            Analytics.reportMomentsFeedItemFiltered("deleted", RecommendationSource.Profile)
                        end
                    end
                end

                if FFlagProfileRenderAvatarMoments and v1 ~= nil then
                    if not FFlagMomentsDeferAvatarPostsHydration then
                        if postAssetStore ~= nil then
                            v1 = hydrateAvatarMomentFeedItems(v1, postAssetStore)
                        end
                    elseif postAssetStore ~= nil then
                        deferAvatarMomentFeedItems(v1, postAssetStore)
                    end

                    for m, i5 in v1 do
                        table.insert(v12, i5)
                    end
                end

                v3 = v13

                if v3 then
                    v3 = false

                    if initialIndex ~= nil then
                        v3 = false

                        if #v12 < initialIndex then
                            v3 = v10.nextCursor ~= nil
                        end
                    end
                end
            until not v3

            if FFlagMomentsStatsDeepLink and v14 ~= nil then
                v10, v1 = findMomentForFeedItem(v12, v14)
                v9 = v10
                v15 = v1

                if v9 == nil then
                    v2, v3 = loadStatsFeedItem(v14)
                    v10 = v2
                    v1 = v3

                    if v10 ~= nil then
                        v3, v4 = findMomentForFeedItem(
                            {v10},
                            v14
                        )
                        v15 = v4
                        v3 = v11

                        if v1 ~= nil then
                            v5 = v3 or {}

                            for i6, i7 in v1 do
                                v5[i6] = i7
                            end

                            v11 = v5
                        else
                            v11 = v3
                        end
                    end
                else
                    v10 = table.remove(v12, v9)
                end

                if v10 ~= nil and v15 ~= nil then
                    table.insert(v12, 1, v10)

                    u31 = v15
                end

                statsFeedItemId = nil
            end

            v9 = nil

            if FFlagMomentsComments and commentsStore ~= nil and u353 ~= nil and v11 ~= nil then
                local u252 = commentsStore
                local u253 = v11

                function v9() -- Line: 325; upvalues: u252 (val), u253 (val), u353 (val)
                    u252.upsertMomentComments(u253, u353)
                end
            end

            if FFlagMomentsStatsDeepLink and v14 ~= nil and v15 == nil then
                local onStatsTargetUnavailable = u3.onStatsTargetUnavailable
                local u273 = v9

                function v9() -- Line: 333; upvalues: u273 (val), onStatsTargetUnavailable (val)
                    if u273 ~= nil then
                        u273()
                    end

                    if onStatsTargetUnavailable ~= nil then
                        onStatsTargetUnavailable()
                    end
                end
            end

            return {items = v12, initialMomentId = v15, nextCursor = nextCursor, onAccepted = v9}
        end,
    }
end