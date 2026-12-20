-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.createMomentSearchProvider
-- Decompile time: 9.23 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local SharedFlags = require(Parent.SharedFlags)

require(Parent.MomentsTypes)

local DataHydrationUtils = require(Parent.DataHydration.DataHydrationUtils)
local GetModeratedItemsStore = require(Moments.Stores.GetModeratedItemsStore)
local GetDeletedMomentsStore = require(Moments.Stores.GetDeletedMomentsStore)
local GetMomentsStore = require(Moments.Stores.GetMomentsStore)
local MomentsGetMomentsCommentsStore = if not SharedFlags.FFlagMomentsComments then
    nil
else
    require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local MomentsCreateSearchStore = require(Parent.DataHydration.MomentsCreateSearchStore)
local MomentsGetMomentsTrendingStore = require(Parent.DataHydration.MomentsGetMomentsTrendingStore)

require(Parent.DataHydration.MomentsStoreTypes)
require(script.Parent.MomentSearchProvider)

local GetReactionsStore = require(Moments.Stores.GetReactionsStore)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

return function(a1)
    -- Line: 31
    -- upvalues: MomentsCreateSearchStore (val), MomentsGetMomentsTrendingStore (val), GetMomentsStore (val)
    -- upvalues: MomentsGetMomentsCommentsStore (val), DataHydrationUtils (val), shouldShowMomentInFeed (val)
    -- upvalues: GetModeratedItemsStore (val), GetDeletedMomentsStore (val), GetReactionsStore (val)
    -- upvalues: GetShareCountsStore (val), Players (val), SharedFlags (val)
    local v1
    local store = (if typeof(a1) ~= "table" then {} else if typeof(a1.searchAsync) ~= "function" then a1 else {store = a1}).store

    if not store then
        store = MomentsCreateSearchStore()
    end

    local trendingStore = v1.trendingStore

    if not trendingStore then
        trendingStore = MomentsGetMomentsTrendingStore(false)
    end

    local getSessionId = v1.getSessionId

    if not getSessionId then
        function getSessionId() -- Line: 46; upvalues: GetMomentsStore (upval)
            return GetMomentsStore().getMomentsSessionId(false)
        end
    end

    local u28 = if not MomentsGetMomentsCommentsStore then nil else MomentsGetMomentsCommentsStore(false)
    local u29 = {}
    local u30 = 0
    local u31 = false

    local function clearRecommendations() -- Line: 55; upvalues: u29 (ref), u30 (ref)
        u29 = {}
        u30 = u30 + 1
    end

    local u36 = DataHydrationUtils.observeLocalPlayerUserId(function() -- Line: 60; upvalues: u29 (ref), u30 (ref)
        u29 = {}
        u30 = u30 + 1
    end)

    local function isEligible(a1)
        -- Line: 64
        -- upvalues: shouldShowMomentInFeed (upval), GetModeratedItemsStore (upval), GetDeletedMomentsStore (upval)
        local v1 = shouldShowMomentInFeed(a1)

        if v1 then
            v1 = not GetModeratedItemsStore(false).getIsModerated(a1.momentId)(false)

            if v1 then
                v1 = false

                if table.find(GetDeletedMomentsStore(false).getDeletedIds(false), a1.momentId)
                    == nil then
                    local v2 = false

                    if a1.postAsset ~= nil then
                        v2 = a1.postAsset.isAvatar == true
                    end

                    v1 = not v2
                end
            end
        end

        return v1
    end

    return {
        searchAsync = function(a1, a2)
            -- Line: 73
            -- upvalues: u28 (val), store (val), GetReactionsStore (upval), GetShareCountsStore (upval)
            -- upvalues: isEligible (val)
            -- types: a1: string, a2: string?
            local v1 = if not u28 then nil else u28.getOwnerGeneration(false)
            local v2 = store.searchAsync(a1, a2)

            if u28 and v1 ~= nil and v2.commentsByFeedItemId then
                u28.upsertMomentComments(v2.commentsByFeedItemId, v1)
            end

            GetReactionsStore(false).setBatchReactionCounts(
                v2.reactionsByMomentId or {}
            )

            GetShareCountsStore(false).setBatchShareCounts(
                v2.shareInfoByMomentId or {}
            )

            local v3 = {}

            for i, j in v2.moments do
                if isEligible(j) then
                    table.insert(v3, j.momentId)
                end
            end

            return {momentIds = v3, nextCursor = v2.nextCursor, reset = v2.reset}
        end,
        fetchRecommendationsAsync = function()
            -- Line: 89
            -- upvalues: u30 (ref), Players (upval), SharedFlags (upval), u28 (val), trendingStore (val)
            -- upvalues: getSessionId (val), u31 (ref), GetReactionsStore (upval), GetShareCountsStore (upval)
            -- upvalues: isEligible (val), u29 (ref)
            u30 = u30 + 1
            local v1 = u30
            local UserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId
            local v2 = if not SharedFlags.FFlagMomentsComments then
                nil
            else
                if not u28 then nil else u28.getOwnerGeneration(false)
            local v3, v4 = trendingStore.getTrending(getSessionId(), nil):await()

            if u31 or v1 ~= u30 then
                error("recommendations request superseded")
            end

            if UserId ~= (if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId) then
                error("recommendations request owner changed")
            end

            if not v3 then
                error(v4)
            end

            GetReactionsStore(false).setBatchReactionCounts(
                v4.reactionsByMomentId or {}
            )

            GetShareCountsStore(false).setBatchShareCounts(
                v4.shareInfoByMomentId or {}
            )

            if SharedFlags.FFlagMomentsComments and u28 and v2 ~= nil and v4.commentsByFeedItemId then
                u28.upsertMomentComments(v4.commentsByFeedItemId, v2)
            end

            local v5 = {}
            local v6 = {}

            for i, j in v4.moments do
                if isEligible(j) then
                    v6[j.momentId] = j
                    table.insert(v5, j.momentId)
                end
            end

            u29 = v6

            return {momentIds = v5}
        end,
        getMoment = function(a1) -- Line: 131; upvalues: store (val), u29 (ref), isEligible (val); types: a1: string
            local v1 = store.getMoment(a1) or u29[a1]

            if v1 ~= nil and isEligible(v1) then
                return v1
            end

            return nil
        end,
        getReactionCount = function(a1) -- Line: 135; upvalues: GetReactionsStore (upval); types: a1: string
            return GetReactionsStore(false).getTotalReactionCountForMoment(a1)(false)
        end,
        dispose = function() -- Line: 138; upvalues: u31 (ref), u29 (ref), u30 (ref), u36 (val), store (val)
            if u31 then
                return
            end

            u31 = true
            u29 = {}
            u30 = u30 + 1

            u36()
            store.dispose()
        end,
    }
end