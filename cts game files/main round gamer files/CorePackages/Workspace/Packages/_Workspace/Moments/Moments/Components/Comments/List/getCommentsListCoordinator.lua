-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.getCommentsListCoordinator
-- Decompile time: 3.34 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsComments = require(Parent.DataHydration.MomentsComments)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsReactionsStore = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local Signals = require(Parent.Signals)
local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local GetCommentSessionFiltersStore = require(Moments.Components.Comments.GetCommentSessionFiltersStore)
local GetCommentReactionsStore = require(Moments.Stores.GetCommentReactionsStore)
local createCommentsListCoordinator = require(script.Parent.createCommentsListCoordinator)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentDeepLinks = SharedFlags.FFlagMomentsCommentDeepLinks
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)

local function getCommentPostedCallback(a1, a2) -- Line: 18; types: a1: string, a2: number
    local v1 = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(a1, a2)

    if v1 ~= nil then
        return v1.logComment
    end

    return nil
end

local function getPinnedCommentId(a1, a2) -- Line: 24; types: a1: string, a2: number
    local v1 = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getTarget(a1, a2)

    if v1 ~= nil then
        return v1.commentId
    end

    return nil
end

local function getCommentDeletedCallback(a1, a2) -- Line: 30; types: a1: string, a2: number
    local v1 = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(a1, a2)

    if v1 ~= nil then
        return v1.logCommentDelete
    end

    return nil
end

local function getCommentActionLogger(a1, a2) -- Line: 36; types: a1: string, a2: number
    local v1 = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(a1, a2)

    if v1 ~= nil then
        return v1.logCommentAction
    end

    return nil
end

return Signals.createComputed(function(a1)
    -- Line: 45
    -- upvalues: MomentsGetMomentsCommentsStore (val), createCommentsListCoordinator (val)
    -- upvalues: GetCommentCollectionStore (val), FFlagMomentsComments (val), GetCommentReactionsStore (val)
    -- upvalues: MomentsGetMomentsReactionsStore (val), GetCommentSessionFiltersStore (val), MomentsComments (val)
    -- upvalues: getCommentPostedCallback (val), getCommentDeletedCallback (val), FFlagMomentsCommentDeepLinks (val)
    -- upvalues: getPinnedCommentId (val), FFlagMomentsCommentLevelEvents (val), getCommentActionLogger (val)
    return createCommentsListCoordinator({
        collectionStore = GetCommentCollectionStore(false),
        commentsStore = MomentsGetMomentsCommentsStore(false),
        reactionStore = if not FFlagMomentsComments then nil else GetCommentReactionsStore(false),
        catalogStore = if not FFlagMomentsComments then nil else MomentsGetMomentsReactionsStore(false),
        sessionFilters = GetCommentSessionFiltersStore(false),
        network = MomentsComments.resolveCommentsNetwork(nil),
        getCommentPostedCallback = if not FFlagMomentsComments then nil else getCommentPostedCallback,
        getAnalyticsSession = if not FFlagMomentsComments then
            nil
        else
            function(a1, a2) -- Line: 56
                return require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getAnalyticsSession(a1, a2)
            end,
        getCommentDeletedCallback = if not FFlagMomentsComments then nil else getCommentDeletedCallback,
        getPinnedCommentId = if not FFlagMomentsCommentDeepLinks then nil else getPinnedCommentId,
        getCommentActionLogger = if not FFlagMomentsCommentLevelEvents then nil else getCommentActionLogger,
    })
end)