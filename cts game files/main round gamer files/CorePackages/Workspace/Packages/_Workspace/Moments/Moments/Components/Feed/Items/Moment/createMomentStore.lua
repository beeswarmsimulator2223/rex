-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.createMomentStore
-- Decompile time: 11.04 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsCommon)
require(Parent.DataHydration.MomentsStoreTypes)
require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsCommentsListCountRefresh = SharedFlags.FFlagMomentsCommentsListCountRefresh
local Signals = require(Parent.Signals)
local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)

require(Moments.Analytics.RecommendationContentType)
require(Moments.Stores.GetReactionsStore.createReactionsStore)
require(Moments.Stores.GetShareCountsStore.createShareCountsStore)

local ReactionAction = require(Moments.Enums.ReactionAction)
local FFlagMomentsReactToFeedItemV2 = require(Moments.Flags.FFlagMomentsReactToFeedItemV2)
local FFlagMomentsHideZeroCommentCount = require(Moments.Flags.FFlagMomentsHideZeroCommentCount)
local MomentsGetMomentsCommentsStore = if not SharedFlags.FFlagMomentsComments then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local createSignal = Signals.createSignal
local u71 = if not FFlagMomentsCommentsListCountRefresh then nil else createSignal(nil)
local createComputed = Signals.createComputed

return function(a1, a2)
    -- Line: 200
    -- upvalues: createSignal (val), GetReactionsStore (val), GetShareCountsStore (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), MomentsGetMomentsCommentsStore (val), createComputed (val)
    -- upvalues: FFlagMomentsCommentsListCountRefresh (val), u71 (val), FFlagMomentsHideZeroCommentCount (val)
    -- upvalues: FFlagMomentsOptimisticProfilePending (val), FFlagMomentsReactToFeedItemV2 (val), ReactionAction (val)
    -- types: a2: table?
    local v1 = createSignal(a1)
    local momentId = a1.momentId
    local v2 = a2 or {}
    local reactionsStore = if v2.reactionsStore == nil then
        GetReactionsStore(false)
    else
        v2.reactionsStore
    local shareCountsStore = if v2.shareCountsStore == nil then
        GetShareCountsStore(false)
    else
        v2.shareCountsStore
    local v3 = true

    if a1.kind ~= "experience" then
        v3 = FFlagMomentsRenderAvatarPostsInFeed and a1.kind == "avatar"
    end

    local v4, v5 = createSignal(if a1.kind ~= "experience" then if not FFlagMomentsRenderAvatarPostsInFeed then nil else if a1.kind ~= "avatar" then nil else a1.commentCount else a1.commentCount)
    local v6 = nil
    local commentsStore = if v2.commentsStore == nil then
        if MomentsGetMomentsCommentsStore == nil then nil else MomentsGetMomentsCommentsStore(false)
    else
        v2.commentsStore
    local feedItemId = a1.feedItemId

    if commentsStore ~= nil and v3 and feedItemId ~= nil and feedItemId ~= "" then
        local u63 = v4
        local data = commentsStore.getCachedMomentComments(feedItemId).data
        v4 = createComputed(function(a1) -- Line: 233; upvalues: data (val), u63 (val)
            local v1 = data(a1)

            if v1 ~= nil and v1.count ~= nil then
                return v1.count
            end

            return u63(a1)
        end)

        if FFlagMomentsCommentsListCountRefresh then
            v6 = createComputed(function(a1) -- Line: 243; upvalues: data (val)
                local v1 = data(a1)

                if v1 ~= nil and v1.count ~= nil then
                    return v1.countIsCapped == true
                end

                return nil
            end)
        end
    end

    if FFlagMomentsCommentsListCountRefresh and v6 == nil then
        v6 = u71
    end

    if FFlagMomentsHideZeroCommentCount then
        local u84 = v4
        v4 = createComputed(function(a1) -- Line: 259; upvalues: u84 (val)
            local v1 = u84(a1)

            if v1 ~= nil and v1 > 0 then
                return v1
            end

            return nil
        end)
    end

    local v7, v8 = createSignal(a1.isModerated == true)
    local u123 = reactionsStore.getUserReactionForMoment(momentId)
    local v9 = createComputed(function(a1) -- Line: 272; upvalues: u123 (val)
        return u123(a1) ~= nil
    end)
    local u129 = reactionsStore.getTotalReactionCountForMoment(momentId)
    local v10 = createComputed(function(a1) -- Line: 276; upvalues: u129 (val)
        local v1 = u129(a1)

        if v1 > 0 then
            return v1
        end

        return nil
    end)
    local v11 = reactionsStore.getIndividualReactionCountsForMoment(momentId)
    local u147 = shareCountsStore.getShareInfo(momentId)
    local v12 = createComputed(function(a1) -- Line: 286; upvalues: u147 (val)
        local shareCount = u147(a1).shareCount

        if shareCount > 0 then
            return shareCount
        end

        return nil
    end)
    local u157, v13 = createSignal(nil)
    local v14 = createComputed(function(a1) -- Line: 345; upvalues: u157 (val)
        return u157(a1) ~= nil
    end)
    local v15, v16 = createSignal(false)

    return {
        getData = v1,
        getReactionCount = v10,
        getIndividualReactionCounts = v11,
        getCommentCount = v4,
        getCommentCountIsCapped = v6,
        setCommentCount = v5,
        getShareCount = v12,
        setShareCount = function(a1) -- Line: 290; upvalues: u147 (val), shareCountsStore (val), momentId (val); types: a1: number?
            shareCountsStore.setShareCount(momentId, a1 or 0, (u147(false)).hasShared)
        end,
        getSelectedReaction = u123,
        getIsReacted = v9,
        commitReaction = function(a1_2)
            -- Line: 297
            -- upvalues: FFlagMomentsOptimisticProfilePending (upval), a1 (val), reactionsStore (val), momentId (val)
            if FFlagMomentsOptimisticProfilePending and a1.isPending then
                return
            end

            local reactToFeedItem = reactionsStore.reactToFeedItem
            local v1 = {entityType = "userCreatedMoment"}
            local feedItemId = a1.feedItemId or momentId
            v1.feedItemId = feedItemId
            v1.entityId = momentId
            v1.reactionType = a1_2
            v1.feedSessionId = a1.feedSessionId
            local v2 = reactToFeedItem(v1)

            if type(v2) == "table" and v2.catch ~= nil then
                v2:catch(function() -- Line: 315
                end)
            end
        end,
        clearReaction = function()
            -- Line: 318
            -- upvalues: FFlagMomentsOptimisticProfilePending (upval), a1 (val), FFlagMomentsReactToFeedItemV2 (upval)
            -- upvalues: u123 (val), reactionsStore (val), momentId (val), ReactionAction (upval)
            if FFlagMomentsOptimisticProfilePending and a1.isPending then
                return
            end

            if FFlagMomentsReactToFeedItemV2 then
                local v1 = u123(false)

                if v1 ~= nil then
                    local removeFeedItemReaction = reactionsStore.removeFeedItemReaction
                    local v2 = {entityType = "userCreatedMoment"}
                    local feedItemId = a1.feedItemId or momentId
                    v2.feedItemId = feedItemId
                    v2.entityId = momentId
                    v2.reactionType = v1
                    v2.feedSessionId = a1.feedSessionId
                    local v3 = removeFeedItemReaction(v2)

                    if type(v3) == "table" and v3.catch ~= nil then
                        v3:catch(function() -- Line: 333
                        end)
                    end

                    return
                end
            end

            reactionsStore.updateReaction({action = ReactionAction.Unreact, momentId = momentId})
        end,
        getIsModerated = v7,
        setIsModerated = v8,
        getIsScrubbing = v14,
        getScrubPosition = u157,
        setScrubPosition = v13,
        getIsReactionPickerOpen = v15,
        setReactionPickerOpen = v16,
    }
end