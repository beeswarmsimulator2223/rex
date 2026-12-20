-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.createCommentsListCoordinator
-- Decompile time: 165.98 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.HttpClient)

local EventNames = require(Parent.MomentsCommon).Analytics.EventNames
require(Moments.Components.Comments.createCommentsAnalyticsSession)
require(Moments.Components.Comments.createCommentsRecommendationSession)

local getCommentsFailureReason = require(Moments.Analytics.getCommentsFailureReason)
local MomentsComments = require(Parent.DataHydration.MomentsComments)

require(Parent.DataHydration.MomentsStoreTypes)
require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)

require(Moments.Components.Comments.GetCommentCollectionStore.createCommentCollectionStore)
require(Moments.Components.Comments.GetCommentSessionFiltersStore.createCommentSessionFiltersStore)

local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentActionsRealtime = require(Moments.Flags.FFlagMomentsCommentActionsRealtime)
local FFlagMomentsCommentsCountAnalytics = require(Moments.Flags.FFlagMomentsCommentsCountAnalytics)
local FFlagMomentsCommentsListCountRefresh = SharedFlags.FFlagMomentsCommentsListCountRefresh
local FFlagMomentsCommentDeepLinks = SharedFlags.FFlagMomentsCommentDeepLinks
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local MomentsResolveEmoteId = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(Parent.DataHydration.MomentsResolveEmoteId)
local CommentCollectionTypes = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)

require(Moments.Stores.GetCommentReactionsStore.createCommentReactionsStore)

local LoadStatus = CommentCollectionTypes.LoadStatus
local u93 = {250, 500}
local u96 = {AuthenticationRequired = true, CommentsEndpointDisabled = true, ViewerNotEligibleToReact = true}
local u97 = {CommentsDisabledByCreator = true, MomentUnavailable = true, ViewerNotEligibleToRead = true}
local u98 = {
    CommentsDisabledByCreator = true,
    MomentNotFound = true,
    MomentNotVisible = true,
    ViewerNotEligibleToRead = true,
    ViewerNotEligibleToWrite = true,
}
local u99 = {
    Jan = 1,
    Feb = 2,
    Mar = 3,
    Apr = 4,
    May = 5,
    Jun = 6,
    Jul = 7,
    Aug = 8,
    Sep = 9,
    Oct = 10,
    Nov = 11,
    Dec = 12,
}

local function cursorKey(a1) -- Line: 236; types: a1: string?
    return a1 or "<initial>"
end

local function defaultSchedule(a1, a2) -- Line: 240; types: a1: number, a2: function
    local u5 = task.delay(a1 / 1000, a2)
    return function() -- Line: 242; upvalues: u5 (val)
        pcall(task.cancel, u5)
    end
end

local function defaultReadStatusCode(a1, a2) -- Line: 247; types: a2: number?
    if a2 ~= nil then
        return a2
    end

    if a1.response ~= nil then
        return a1.response.statusCode
    end

    return a1.errorCode
end

local function defaultReadRetryAfter(a1) -- Line: 257
    if a1.headers == nil then
        return nil
    end

    return a1.headers["retry-after"] or a1.headers["Retry-After"]
end

local function parseHttpDateMs(a1) -- Line: 264; upvalues: u99 (val); types: a1: string
    local v1, v2, v3, v4, v5, v6 = string.match(a1, "^%a%a%a, (%d%d) (%a%a%a) (%d%d%d%d) (%d%d):(%d%d):(%d%d) GMT$")
    local v7 = if v2 == nil then nil else u99[v2]

    if v1 ~= nil and v7 ~= nil and v3 ~= nil and v4 ~= nil and v5 ~= nil and v6 ~= nil then
        local success, err = pcall(DateTime.fromUniversalTime, tonumber(v3), v7, tonumber(v1), tonumber(v4), tonumber(v5), (tonumber(v6)))

        if success then
            return err.UnixTimestampMillis
        end

        return nil
    end

    return nil
end

local function retryAfterDelayMs(a1, a2)
    -- Line: 283
    -- upvalues: parseHttpDateMs (val)
    -- types: a1: string?, a2: number
    if a1 == nil then
        return 5000
    end

    local v1 = tonumber(a1)
    local v2 = if v1 == nil then nil else v1 * 1000

    if v2 == nil then
        local v3 = parseHttpDateMs(a1)
        v2 = if v3 == nil then nil else math.max(0, v3 - a2)
    end

    if v2 ~= nil and not (v2 < 0) and not (v2 > 60000) then
        return v2
    end

    return 5000
end

local function definitePostRejectionCode(a1, a2) -- Line: 305; types: a1: number?, a2: string?
    if a2 == "CommentsUnavailable" then
        return nil
    end

    if a2 ~= nil then
        return a2
    end

    if a1 ~= nil and a1 ~= 408 and not (a1 < 400) and not (a1 >= 500) then
        if a1 == 429 then
            return "RateLimited"
        end

        if a1 == 401 then
            return "AuthenticationRequired"
        end

        return "PostRejected"
    end

    return nil
end

local function selectedEmoteId(a1) -- Line: 324
    if a1 ~= nil and a1.userReaction ~= nil then
        return a1.userReaction.emoteId
    end

    return nil
end

local function isUncertainStatus(a1) -- Line: 328; types: a1: number?
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= 408 then
            v1 = false

            if a1 ~= nil then
                v1 = false

                if a1 >= 500 then
                    v1 = a1 <= 599
                end
            end
        end
    end

    return v1
end

local function errorCodeFrom(a1) -- Line: 332; upvalues: MomentsComments (val)
    local v1 = MomentsComments.parseCommentsError(a1.error)

    if v1 ~= nil then
        return v1.errorCode
    end

    return "CommentsUnavailable"
end

local function observeRequest(a1, a2) -- Line: 337; upvalues: Signals (val); types: a2: function
    local u2 = false
    local u3 = nil

    local function stop() -- Line: 341; upvalues: u2 (ref), u3 (ref), a1 (val)
        if u2 then
            return
        end

        u2 = true

        if u3 ~= nil then
            u3()

            u3 = nil
        end

        a1.dispose()
    end

    local function settle(a1_2) -- Line: 353; upvalues: u2 (ref), u3 (ref), a1 (val), a2 (val)
        if not u2 and a1_2.status ~= "pending" then
            u2 = true

            if u3 ~= nil then
                u3()

                u3 = nil
            end

            a1.dispose()
            a2(a1_2)
        end
    end

    local v1 = a1.state(false)

    if v1.status == "pending" then
        u3 = Signals.createEffect(function(a1_2) -- Line: 372; upvalues: a1 (val), u2 (ref), u3 (ref), a2 (val)
            local v1 = a1.state(a1_2)

            if not u2 then
                if v1.status == "pending" then
                    return
                end

                u2 = true

                if u3 ~= nil then
                    u3()

                    u3 = nil
                end

                a1.dispose()
                a2(v1)
            end
        end)

        if u2 and u3 ~= nil then
            u3()

            u3 = nil
        end

        return stop
    end

    if not u2 and v1.status ~= "pending" then
        u2 = true

        if u3 ~= nil then
            u3()

            u3 = nil
        end

        a1.dispose()
        a2(v1)
    end

    return stop
end

local function rejectReactionMutation(a1, a2, a3, a4) -- Line: 383; types: a1: string, a2: string, a3: string
    return false
end

local function noOp() -- Line: 392
end

return function(a1)
    -- Line: 396
    -- upvalues: MomentsComments (val), defaultSchedule (val), defaultReadStatusCode (val), defaultReadRetryAfter (val)
    -- upvalues: Signals (val), parseHttpDateMs (val), LoadStatus (val), MomentsResolveEmoteId (val)
    -- upvalues: SignalsExperimental (val), u96 (val), u98 (val), FFlagMomentsCommentActionsRealtime (val)
    -- upvalues: observeRequest (val), FFlagMomentsCommentLevelEvents (val), getCommentsFailureReason (val), u93 (val)
    -- upvalues: FFlagMomentsComments (val), EventNames (val), FFlagMomentsCommentsCountAnalytics (val)
    -- upvalues: FFlagMomentsCommentsListCountRefresh (val), FFlagMomentsCommentDeepLinks (val), u97 (val)
    -- upvalues: rejectReactionMutation (val), noOp (val)
    -- types: a1: table
    local u133
    local collectionStore = a1.collectionStore
    local commentsStore = a1.commentsStore
    local reactionStore = a1.reactionStore
    local catalogStore = a1.catalogStore
    local fetchPage = a1.fetchPage

    if not fetchPage then
        fetchPage = MomentsComments.fetchMomentComments
    end

    local fetchComment = a1.fetchComment

    if not fetchComment then
        fetchComment = MomentsComments.fetchMomentComment
    end

    local postComment = a1.postComment

    if not postComment then
        postComment = MomentsComments.postMomentComment
    end

    local putReaction = a1.putReaction

    if not putReaction then
        putReaction = MomentsComments.putMomentCommentReaction
    end

    local deleteReaction = a1.deleteReaction

    if not deleteReaction then
        deleteReaction = MomentsComments.deleteMomentCommentReaction
    end

    local deleteComment = a1.deleteComment

    if not deleteComment then
        deleteComment = MomentsComments.deleteMomentComment
    end

    local sessionFilters = a1.sessionFilters
    local nowMs = a1.nowMs

    if not nowMs then
        function nowMs() -- Line: 409
            return DateTime.now().UnixTimestampMillis
        end
    end

    local schedule = a1.schedule

    if not schedule then
        schedule = defaultSchedule
    end

    local readStatusCode = a1.readStatusCode

    if not readStatusCode then
        readStatusCode = defaultReadStatusCode
    end

    local readRetryAfter = a1.readRetryAfter

    if not readRetryAfter then
        readRetryAfter = defaultReadRetryAfter
    end

    local u43 = a1.reactionDebounceMs or 500
    local u44 = nil
    local u45 = nil
    local u46 = {}
    local u47 = {}
    local u48 = {}
    local u49 = {}
    local u50 = nil
    local u54, u55 = Signals.createSignal(0)
    local u56 = nil
    local u69 = commentsStore.getOwnerGeneration(false)
    local u70 = false
    local u71 = nil
    local u72 = nil

    local function cancelActivePage(a1) -- Line: 430; types: a1: table
        local activePageRequest = a1.activePageRequest
        a1.activePageRequest = nil

        if activePageRequest ~= nil then
            activePageRequest.cancel()
        end

        local activePinnedRequest = a1.activePinnedRequest
        a1.activePinnedRequest = nil

        if activePinnedRequest ~= nil then
            a1.hasRequestedPinnedComment = false
            activePinnedRequest.cancel()
        end
    end

    local function getSession(a1, a2)
        -- Line: 445
        -- upvalues: u44 (ref), u70 (ref), commentsStore (val)
        -- types: a1: string, a2: number
        local v1 = u44

        if not u70
            and v1 ~= nil
            and v1.feedItemId == a1
            and v1.sessionId == a2
            and v1.ownerGeneration == commentsStore.getOwnerGeneration(false)
            and v1.refCount ~= 0 then
            return v1
        end

        return nil
    end

    local function isCurrentRequestSession(a1, a2, a3, a4)
        -- Line: 460
        -- upvalues: u70 (ref), u44 (ref), commentsStore (val)
        -- types: a1: table, a2: string, a3: number, a4: number
        local v1 = not u70

        if v1 then
            v1 = false

            if u44 == a1 then
                v1 = false

                if a1.feedItemId == a2 then
                    v1 = false

                    if a1.sessionId == a3 then
                        v1 = false

                        if a1.ownerGeneration == a4 then
                            v1 = commentsStore.getOwnerGeneration(false) == a4
                        end
                    end
                end
            end
        end

        return v1
    end

    local function cancelIntentExpiry(a1) -- Line: 474; upvalues: u48 (val); types: a1: string
        local v1 = u48[a1]
        u48[a1] = nil

        if v1 ~= nil then
            v1()
        end
    end

    local function scheduleIntentExpiry(a1, a2)
        -- Line: 482
        -- upvalues: u48 (val), schedule (val), reactionStore (val), u49 (val)
        -- types: a1: string, a2: number
        local v1 = u48[a1]
        u48[a1] = nil

        if v1 ~= nil then
            v1()
        end

        u48[a1] = (schedule(
            10000,
            function() -- Line: 484; upvalues: u48 (upval), a1 (val), reactionStore (upval), a2 (val), u49 (upval)
                u48[a1] = nil

                if reactionStore.expireIntent(a1, a2) then
                    u49[a1] = nil
                end
            end
        ))
    end

    local function cancelReactionRequest(a1) -- Line: 492; upvalues: u46 (val); types: a1: string
        local v1 = u46[a1]
        u46[a1] = nil

        if v1 == nil then
            return
        end

        if v1.cancelRequest ~= nil then
            v1.cancelRequest()

            v1.cancelRequest = nil
        end

        if v1.cancelRetry ~= nil then
            v1.cancelRetry()

            v1.cancelRetry = nil
        end

        if v1.cancelDebounce ~= nil then
            v1.cancelDebounce()

            v1.cancelDebounce = nil
        end
    end

    local function hardResetReaction(a1, a2, a3, a4)
        -- Line: 512
        -- upvalues: cancelReactionRequest (val), u48 (val), u49 (val), reactionStore (val)
        -- types: a1: string, a2: string, a3: string?, a4: number
        cancelReactionRequest(a2)

        local v1 = u48[a2]
        u48[a2] = nil

        if v1 ~= nil then
            v1()
        end

        u49[a2] = nil
        reactionStore.clearComment(a2)

        if a3 ~= nil then
            reactionStore.setCommentRestriction(a1, a2, a3, a4)
        end
    end

    local function clearReactionState()
        -- Line: 522
        -- upvalues: u46 (val), cancelReactionRequest (val), u48 (val), u50 (ref), u49 (val), reactionStore (val)
        local v1
        local v2 = {}

        for i in u46 do
            table.insert(v2, i)
        end

        for j, k in v2 do
            cancelReactionRequest(k)
        end

        local v3 = {}

        for n in u48 do
            table.insert(v3, n)
        end

        for m, i5 in v3 do
            v1 = u48[i5]
            u48[i5] = nil

            if v1 ~= nil then
                v1()
            end
        end

        if u50 ~= nil then
            u50()

            u50 = nil
        end

        table.clear(u49)
        reactionStore.clear()
    end

    local function clearReactionsForFeed(a1, a2)
        -- Line: 545
        -- upvalues: u49 (val), cancelReactionRequest (val), u48 (val), reactionStore (val)
        -- types: a1: string, a2: string?
        local v1
        local v2 = {}

        for i, j in u49 do
            if j == a1 then
                table.insert(v2, i)
            end
        end

        local v3 = nil
        local v4 = nil
        local v5, v6 = a1, a2

        for k, n in v2, v3, v4 do
            cancelReactionRequest(n)

            v1 = u48[n]
            u48[n] = nil

            if v1 ~= nil then
                v1()
            end

            u49[n] = nil
        end

        reactionStore.clearFeed(v5)
        reactionStore.setFeedRestriction(v5, v6)
    end

    local function setReactionCooldown(a1)
        -- Line: 561
        -- upvalues: nowMs (val), reactionStore (val), parseHttpDateMs (upval), u50 (ref), schedule (val)
        -- types: a1: string?
        local v1
        local v2 = nowMs()
        local v3 = reactionStore.getCooldownUntilMs(false)

        if a1 ~= nil then
            local v4 = tonumber(a1)
            local v5 = if v4 == nil then nil else v4 * 1000

            if v5 == nil then
                local v6 = parseHttpDateMs(a1)
                v5 = if v6 == nil then nil else math.max(0, v6 - v2)
            end

            v1 = if v5 == nil then
                5000
            else
                if v5 < 0 then 5000 else if not (v5 > 60000) then v5 else 5000
        else
            v1 = 5000
        end

        local u40 = math.max(v3, v2 + v1)
        reactionStore.setCooldownUntilMs(u40)

        if u50 ~= nil then
            u50()
        end

        u50 = schedule(
            math.max(0, u40 - v2),
            function() -- Line: 571; upvalues: u50 (upval), reactionStore (upval), u40 (val)
                u50 = nil

                if (reactionStore.getCooldownUntilMs(false)) == u40 then
                    reactionStore.setCooldownUntilMs(0)
                end
            end
        )
    end

    local function clearPostCooldown() -- Line: 579; upvalues: u56 (ref), u55 (val)
        if u56 ~= nil then
            u56()

            u56 = nil
        end

        u55(0)
    end

    local function setPostCooldown(a1)
        -- Line: 587
        -- upvalues: nowMs (val), u54 (val), parseHttpDateMs (upval), u55 (val), u56 (ref), schedule (val)
        -- types: a1: string?
        local v1
        local v2 = nowMs()
        local v3 = u54(false)

        if a1 ~= nil then
            local v4 = tonumber(a1)
            local v5 = if v4 == nil then nil else v4 * 1000

            if v5 == nil then
                local v6 = parseHttpDateMs(a1)
                v5 = if v6 == nil then nil else math.max(0, v6 - v2)
            end

            v1 = if v5 == nil then
                5000
            else
                if v5 < 0 then 5000 else if not (v5 > 60000) then v5 else 5000
        else
            v1 = 5000
        end

        local u39 = math.max(v3, v2 + v1)
        u55(u39)

        if u56 ~= nil then
            u56()
        end

        u56 = schedule(
            math.max(0, u39 - v2),
            function() -- Line: 595; upvalues: u56 (upval), u54 (upval), u39 (val), u55 (upval)
                u56 = nil

                if (u54(false)) == u39 then
                    u55(0)
                end
            end
        )
    end

    local function isPostCoolingDown() -- Line: 603; upvalues: u54 (val), nowMs (val), u56 (ref), u55 (val)
        local v1 = u54(false)

        if v1 == 0 then
            return false
        end

        if nowMs() < v1 then
            return true
        end

        if u56 ~= nil then
            u56()

            u56 = nil
        end

        u55(0)

        return false
    end

    local function markFeedUnavailable(a1, a2)
        -- Line: 615
        -- upvalues: u44 (ref), commentsStore (val), collectionStore (val), LoadStatus (upval)
        -- types: a1: string, a2: string
        local v1 = u44

        if v1 ~= nil
            and v1.feedItemId == a1
            and v1.ownerGeneration == commentsStore.getOwnerGeneration(false) then
            local activePageRequest = v1.activePageRequest
            v1.activePageRequest = nil

            if activePageRequest ~= nil then
                activePageRequest.cancel()
            end

            local activePinnedRequest = v1.activePinnedRequest
            v1.activePinnedRequest = nil

            if activePinnedRequest ~= nil then
                v1.hasRequestedPinnedComment = false
                activePinnedRequest.cancel()
            end

            collectionStore.failLoad(a1, if collectionStore.getState(a1)(false).initialLoadStatus ~= LoadStatus.Success then "initial" else "more", a2)
        end
    end

    local function getOpenAnalyticsSession(a1_2) -- Line: 631; upvalues: u44 (ref), a1 (val); types: a1_2: string
        local v1 = u44

        if a1.getAnalyticsSession ~= nil and v1 ~= nil and v1.feedItemId == a1_2 then
            return a1.getAnalyticsSession(a1_2, v1.sessionId)
        end

        return nil
    end

    local function getOpenCommentActionLogger(a1_2) -- Line: 639; upvalues: u44 (ref), a1 (val); types: a1_2: string
        local v1 = u44

        if a1.getCommentActionLogger ~= nil and v1 ~= nil and v1.feedItemId == a1_2 then
            return a1.getCommentActionLogger(a1_2, v1.sessionId)
        end

        return nil
    end

    local function logConfirmedReaction(a1, a2, a3)
        -- Line: 647
        -- upvalues: catalogStore (val), MomentsResolveEmoteId (upval), commentsStore (val)
        -- types: a1: table, a2: string
        local v1

        if a3 == nil then
            return
        end

        local v2 = nil
        local getCachedEmojiCatalog = if catalogStore == nil then
            nil
        else
            catalogStore.getCachedEmojiCatalog

        if getCachedEmojiCatalog ~= nil then
            v1 = getCachedEmojiCatalog(false)

            if v1.source == "cache" and v1.status == "Ready" then
                v2 = MomentsResolveEmoteId.reactionTypeForEmoteId(v1.emojis, a1.emoteId)
            end
        end

        v1 = commentsStore.getCachedComment(a1.commentId).data(false)
        local commentId = a1.commentId
        local isAuthoredByViewer = false

        if v1 ~= nil then
            isAuthoredByViewer = v1.isAuthoredByViewer
        end

        a3(commentId, if a2 ~= "PUT" then "REACTION_REMOVE" else "REACTION_ADD", v2, isAuthoredByViewer)
    end

    local function logReactionRequest(a1, a2, a3, a4)
        -- Line: 672
        -- types: a1: table, a2: string, a3: string, a4: string?
        local analyticsSession = a1.analyticsSession

        if analyticsSession == nil then
            return
        end

        local v1 = {status = a3, action = if a2 ~= "PUT" then "remove" else "add"}

        if a4 ~= nil then
            v1.failureReason = a4
        end

        analyticsSession.logRealtimeEvent("MomentsCommentReaction", v1)
    end

    local function commitProjectedReaction(a1)
        -- Line: 692
        -- upvalues: reactionStore (val), commentsStore (val), SignalsExperimental (upval)
        -- types: a1: table
        local v1 = reactionStore.getIntent(a1.commentId, false)

        if v1 ~= nil and v1.generation == a1.generation then
            local v2 = commentsStore.getCachedComment(a1.commentId).data(false)

            if v2 == nil then
                return reactionStore.markLocallyConfirmed(a1.commentId, a1.generation)
            end

            local reactions = reactionStore.getProjection(a1.feedItemId, a1.commentId, v2.reactions, false).reactions

            if reactions == nil then
                return reactionStore.markLocallyConfirmed(a1.commentId, a1.generation)
            end

            local u35 = table.clone(v2)
            u35.reactions = reactions
            local u36 = false

            SignalsExperimental.batch(function()
                -- Line: 709
                -- upvalues: commentsStore (upval), u35 (val), a1 (val), u36 (ref), reactionStore (upval)
                -- upvalues: reactions (val)
                commentsStore.upsertComments(
                    {u35},
                    a1.ownerGeneration
                )

                u36 = reactionStore.confirmAndRebase(a1.commentId, a1.generation, reactions)
            end)

            return u36
        end

        return false
    end

    local function retainUncertainUntilExpiry(a1)
        -- Line: 716
        -- upvalues: u46 (val), reactionStore (val), u48 (val), schedule (val), u49 (val)
        -- types: a1: table
        u46[a1.commentId] = nil
        a1.cancelRetry = nil

        reactionStore.markUncertain(a1.commentId, a1.generation)

        local commentId = a1.commentId
        local generation = a1.generation
        local v1 = u48[commentId]
        u48[commentId] = nil

        if v1 ~= nil then
            v1()
        end

        u48[commentId] = (schedule(
            10000,
            function()
                -- Line: 484
                -- upvalues: u48 (upval), commentId (val), reactionStore (upval), generation (val), u49 (upval)
                u48[commentId] = nil

                if reactionStore.expireIntent(commentId, generation) then
                    u49[commentId] = nil
                end
            end
        ))
    end

    local function rollbackReaction(a1, a2)
        -- Line: 723
        -- upvalues: u48 (val), reactionStore (val), u49 (val), schedule (val)
        -- types: a1: table, a2: string?
        local commentId_2 = a1.commentId
        local v1 = u48[commentId_2]
        u48[commentId_2] = nil

        if v1 ~= nil then
            v1()
        end

        if not reactionStore.rollback(a1.commentId, a1.generation, a2) then
            return
        end

        local v2 = reactionStore.getIntent(a1.commentId, false)

        if v2 ~= nil and v2.status == "LocallyConfirmed" then
            u49[a1.commentId] = a1.feedItemId
            local commentId = a1.commentId
            local generation = v2.generation
            local v3 = u48[commentId]
            u48[commentId] = nil

            if v3 ~= nil then
                v3()
            end

            u48[commentId] = (schedule(
                10000,
                function()
                    -- Line: 484
                    -- upvalues: u48 (upval), commentId (val), reactionStore (upval), generation (val), u49 (upval)
                    u48[commentId] = nil

                    if reactionStore.expireIntent(commentId, generation) then
                        u49[commentId] = nil
                    end
                end
            ))

            return
        end

        u49[a1.commentId] = nil
    end

    local function applyTerminalFailure(a1, a2, a3)
        -- Line: 737
        -- upvalues: clearReactionsForFeed (val), markFeedUnavailable (val), u96 (upval), clearReactionState (val)
        -- upvalues: reactionStore (val), u98 (upval), cancelReactionRequest (val), u48 (val), u49 (val)
        -- upvalues: rollbackReaction (val)
        -- types: a1: table, a2: number?, a3: string
        if a3 == "MomentUnavailable" then
            clearReactionsForFeed(a1.feedItemId, a3)
            markFeedUnavailable(a1.feedItemId, a3)

            return
        end

        if u96[a3] then
            clearReactionState()
            reactionStore.setGlobalRestriction(a3)

            return
        end

        if u98[a3] then
            clearReactionsForFeed(a1.feedItemId, a3)
            return
        end

        if a3 ~= "CommentNotFound" and a2 ~= 404 then
            rollbackReaction(a1, a3)
            return
        end

        local feedItemId = a1.feedItemId
        local commentId = a1.commentId
        local generation = a1.generation

        cancelReactionRequest(commentId)

        local v1 = u48[commentId]
        u48[commentId] = nil

        if v1 ~= nil then
            v1()
        end

        u49[commentId] = nil
        reactionStore.clearComment(commentId)

        if a3 == nil then
            return
        end

        reactionStore.setCommentRestriction(feedItemId, commentId, a3, generation)
    end

    function u133(a1_2)
        -- Line: 755
        -- upvalues: u70 (ref), u46 (val), commentsStore (val), reactionStore (val), rollbackReaction (val), nowMs (val)
        -- upvalues: schedule (val), u133 (ref), u48 (val), u49 (val), readRetryAfter (val), putReaction (val)
        -- upvalues: deleteReaction (val), a1 (val), FFlagMomentsCommentActionsRealtime (upval), observeRequest (upval)
        -- upvalues: FFlagMomentsCommentLevelEvents (upval), logConfirmedReaction (val), commitProjectedReaction (val)
        -- upvalues: readStatusCode (val), MomentsComments (upval), getCommentsFailureReason (upval)
        -- upvalues: setReactionCooldown (val), u93 (upval), applyTerminalFailure (val)
        -- types: a1_2: table
        if not u70 and u46[a1_2.commentId] == a1_2 then
            local v1 = commentsStore.getOwnerGeneration(false)

            if v1 == a1_2.ownerGeneration
                and reactionStore.getIntent(a1_2.commentId, false) ~= nil then
                if not a1_2.syncIsUncertain and a1_2.desiredEmoteId == a1_2.syncedEmoteId then
                    u46[a1_2.commentId] = nil
                    rollbackReaction(a1_2, nil)

                    return
                end

                v1 = nowMs()
                local v2 = reactionStore.getCooldownUntilMs(false)

                if v1 < v2 then
                    reactionStore.markUncertain(a1_2.commentId, a1_2.generation)

                    local v3 = v2 - v1

                    if v1 - a1_2.startedAtMs + v3 <= 2000 then
                        a1_2.cancelRetry = schedule(
                            v3,
                            function() -- Line: 777; upvalues: a1_2 (val), u133 (upval)
                                a1_2.cancelRetry = nil
                                u133(a1_2)
                            end
                        )
                        return
                    end

                    u46[a1_2.commentId] = nil
                    a1_2.cancelRetry = nil

                    reactionStore.markUncertain(a1_2.commentId, a1_2.generation)

                    local commentId = a1_2.commentId
                    local generation = a1_2.generation
                    local v4 = u48[commentId]
                    u48[commentId] = nil

                    if v4 ~= nil then
                        v4()
                    end

                    u48[commentId] = (schedule(
                        10000,
                        function()
                            -- Line: 484
                            -- upvalues: u48 (upval), commentId (val), reactionStore (upval), generation (val)
                            -- upvalues: u49 (upval)
                            u48[commentId] = nil

                            if reactionStore.expireIntent(commentId, generation) then
                                u49[commentId] = nil
                            end
                        end
                    ))

                    return
                end

                if v2 > 0 then
                    reactionStore.setCooldownUntilMs(0)
                end

                if a1_2.attemptGeneration ~= a1_2.generation then
                    a1_2.attemptGeneration = a1_2.generation
                    a1_2.attempt = 0
                    a1_2.startedAtMs = v1
                end

                if 0 < a1_2.attempt and 2000 < v1 - a1_2.startedAtMs then
                    u46[a1_2.commentId] = nil
                    a1_2.cancelRetry = nil

                    reactionStore.markUncertain(a1_2.commentId, a1_2.generation)

                    local commentId_2 = a1_2.commentId
                    local generation_2 = a1_2.generation
                    local v5 = u48[commentId_2]
                    u48[commentId_2] = nil

                    if v5 ~= nil then
                        v5()
                    end

                    u48[commentId_2] = (schedule(
                        10000,
                        function()
                            -- Line: 484
                            -- upvalues: u48 (upval), commentId_2 (val), reactionStore (upval), generation_2 (val)
                            -- upvalues: u49 (upval)
                            u48[commentId_2] = nil

                            if reactionStore.expireIntent(commentId_2, generation_2) then
                                u49[commentId_2] = nil
                            end
                        end
                    ))

                    return
                end

                a1_2.attempt = a1_2.attempt + 1

                if not reactionStore.markPending(a1_2.commentId, a1_2.generation) then
                    u46[a1_2.commentId] = nil
                    return
                end

                a1_2.readyToCommit = false
                local generation_3 = a1_2.generation
                local desiredEmoteId = a1_2.desiredEmoteId
                local verb = a1_2.verb
                local logCommentAction = a1_2.logCommentAction
                local u128 = nil
                local u129 = nil
                local v6 = {
                    [429] = {
                        function(a1) -- Line: 813; upvalues: u128 (ref), u129 (ref), readRetryAfter (upval)
                            u128 = a1.statusCode
                            u129 = readRetryAfter(a1)
                        end,
                    },
                }
                local v7 = (if verb ~= "PUT" then deleteReaction else putReaction)(a1_2.feedItemId, a1_2.commentId, a1_2.emoteId, a1.network, v6)

                if FFlagMomentsCommentActionsRealtime then
                    local analyticsSession = a1_2.analyticsSession

                    if analyticsSession ~= nil then
                        analyticsSession.logRealtimeEvent(
                            "MomentsCommentReaction",
                            {
                                status = "attempted",
                                action = if verb ~= "PUT" then "remove" else "add",
                            }
                        )
                    end
                end

                a1_2.cancelRequest = observeRequest(
                    v7,
                    function(a1)
                        -- Line: 824
                        -- upvalues: u70 (upval), u46 (upval), a1_2 (val), commentsStore (upval)
                        -- upvalues: FFlagMomentsCommentActionsRealtime (upval), verb (val)
                        -- upvalues: FFlagMomentsCommentLevelEvents (upval), logConfirmedReaction (upval)
                        -- upvalues: logCommentAction (val), desiredEmoteId (val), generation_3 (val)
                        -- upvalues: commitProjectedReaction (upval), u48 (upval), schedule (upval)
                        -- upvalues: reactionStore (upval), u49 (upval), u133 (upval), readStatusCode (upval)
                        -- upvalues: u128 (ref), MomentsComments (upval), getCommentsFailureReason (upval)
                        -- upvalues: rollbackReaction (upval), setReactionCooldown (upval), u129 (ref), u93 (upval)
                        -- upvalues: nowMs (upval), applyTerminalFailure (upval)
                        if not u70 then
                            local v1 = u46[a1_2.commentId]

                            if v1 == a1_2 then
                                v1 = commentsStore.getOwnerGeneration(false)

                                if v1 == a1_2.ownerGeneration then
                                    local v2, v3
                                    a1_2.cancelRequest = nil

                                    if FFlagMomentsCommentActionsRealtime and a1.status == "succeeded" then
                                        local analyticsSession = a1_2.analyticsSession

                                        if analyticsSession ~= nil then
                                            analyticsSession.logRealtimeEvent(
                                                "MomentsCommentReaction",
                                                {status = "succeeded", action = if verb ~= "PUT" then "remove" else "add"}
                                            )
                                        end
                                    end

                                    if FFlagMomentsCommentLevelEvents and a1.status == "succeeded" then
                                        logConfirmedReaction(a1_2, verb, logCommentAction)
                                    end

                                    if a1.status == "succeeded" then
                                        local v4
                                        a1_2.syncedEmoteId = desiredEmoteId
                                        a1_2.syncIsUncertain = false

                                        if a1_2.generation == generation_3 then
                                            u46[a1_2.commentId] = nil

                                            if commitProjectedReaction(a1_2) then
                                                local commentId_2 = a1_2.commentId
                                                local u90 = generation_3
                                                v4 = u48[commentId_2]
                                                u48[commentId_2] = nil

                                                if v4 ~= nil then
                                                    v4()
                                                end

                                                u48[commentId_2] = (schedule(
                                                    10000,
                                                    function()
                                                        -- Line: 484
                                                        -- upvalues: u48 (upval), commentId_2 (val)
                                                        -- upvalues: reactionStore (upval), u90 (val), u49 (upval)
                                                        u48[commentId_2] = nil

                                                        if reactionStore.expireIntent(commentId_2, u90) then
                                                            u49[commentId_2] = nil
                                                        end
                                                    end
                                                ))
                                            end

                                            return
                                        end

                                        if a1_2.desiredEmoteId ~= a1_2.syncedEmoteId then
                                            if a1_2.readyToCommit then
                                                u133(a1_2)
                                            end

                                            return
                                        end

                                        u46[a1_2.commentId] = nil

                                        if not commitProjectedReaction(a1_2) then
                                            return
                                        end

                                        local commentId = a1_2.commentId
                                        local generation = a1_2.generation
                                        v4 = u48[commentId]
                                        u48[commentId] = nil

                                        if v4 ~= nil then
                                            v4()
                                        end

                                        u48[commentId] = (schedule(
                                            10000,
                                            function()
                                                -- Line: 484
                                                -- upvalues: u48 (upval), commentId (val), reactionStore (upval)
                                                -- upvalues: generation (val), u49 (upval)
                                                u48[commentId] = nil

                                                if reactionStore.expireIntent(commentId, generation) then
                                                    u49[commentId] = nil
                                                end
                                            end
                                        ))

                                        return
                                    end

                                    v1 = readStatusCode(a1, u128)
                                    local v5 = MomentsComments.parseCommentsError(a1.error)
                                    local errorCode = if v5 == nil then
                                        "CommentsUnavailable"
                                    else
                                        v5.errorCode

                                    if FFlagMomentsCommentActionsRealtime then
                                        v2 = a1_2
                                        local v6 = getCommentsFailureReason(errorCode, v1)
                                        local analyticsSession_2 = v2.analyticsSession

                                        if analyticsSession_2 ~= nil then
                                            v3 = {
                                                status = "failed",
                                                action = if verb ~= "PUT" then "remove" else "add",
                                            }

                                            if v6 ~= nil then
                                                v3.failureReason = v6
                                            end

                                            analyticsSession_2.logRealtimeEvent("MomentsCommentReaction", v3)
                                        end
                                    end

                                    if v1 == 429 then
                                        u46[a1_2.commentId] = nil
                                        rollbackReaction(a1_2, nil)
                                        setReactionCooldown(u129)

                                        return
                                    end

                                    v2 = true

                                    if v1 ~= nil then
                                        v2 = true

                                        if v1 ~= 408 then
                                            v2 = false

                                            if v1 ~= nil then
                                                v2 = false

                                                if v1 >= 500 then
                                                    v2 = v1 <= 599
                                                end
                                            end
                                        end
                                    end

                                    if not v2 then
                                        u46[a1_2.commentId] = nil
                                        applyTerminalFailure(a1_2, v1, errorCode)

                                        return
                                    end

                                    a1_2.syncIsUncertain = true

                                    if a1_2.generation ~= generation_3 then
                                        if a1_2.readyToCommit then
                                            u133(a1_2)
                                        end

                                        return
                                    end

                                    reactionStore.markUncertain(a1_2.commentId, generation_3)

                                    v2 = u93[a1_2.attempt]

                                    if a1_2.attempt <= 2
                                        and v2 ~= nil
                                        and nowMs() - a1_2.startedAtMs + v2 <= 2000 then
                                        a1_2.cancelRetry = schedule(
                                            v2,
                                            function()
                                                -- Line: 889
                                                -- upvalues: a1_2 (upval), u46 (upval), commentsStore (upval)
                                                -- upvalues: u133 (upval)
                                                a1_2.cancelRetry = nil

                                                if u46[a1_2.commentId] == a1_2
                                                    and (commentsStore.getOwnerGeneration(false))
                                                        == a1_2.ownerGeneration then
                                                    u133(a1_2)
                                                end
                                            end
                                        )
                                        return
                                    end

                                    local v7 = a1_2
                                    u46[v7.commentId] = nil
                                    v7.cancelRetry = nil

                                    reactionStore.markUncertain(v7.commentId, v7.generation)

                                    local commentId_3 = v7.commentId
                                    local generation_2 = v7.generation
                                    v3 = u48[commentId_3]
                                    u48[commentId_3] = nil

                                    if v3 ~= nil then
                                        v3()
                                    end

                                    u48[commentId_3] = (schedule(
                                        10000,
                                        function()
                                            -- Line: 484
                                            -- upvalues: u48 (upval), commentId_3 (val), reactionStore (upval)
                                            -- upvalues: generation_2 (val), u49 (upval)
                                            u48[commentId_3] = nil

                                            if reactionStore.expireIntent(commentId_3, generation_2) then
                                                u49[commentId_3] = nil
                                            end
                                        end
                                    ))
                                end
                            end
                        end
                    end
                )
            end
        end
    end

    local function scheduleReactionCommit(a1)
        -- Line: 909
        -- upvalues: u43 (val), u133 (ref), schedule (val), u70 (ref), u46 (val)
        -- types: a1: table
        if a1.cancelDebounce ~= nil then
            a1.cancelDebounce()

            a1.cancelDebounce = nil
        end

        a1.readyToCommit = false

        if not (u43 <= 0) then
            a1.cancelDebounce = schedule(
                u43,
                function() -- Line: 922; upvalues: a1 (val), u70 (upval), u46 (upval), u133 (upval)
                    a1.cancelDebounce = nil

                    if not u70 and u46[a1.commentId] == a1 then
                        a1.readyToCommit = true

                        if a1.cancelRequest == nil and a1.cancelRetry == nil then
                            u133(a1)
                        end
                    end
                end
            )
            return
        end

        a1.readyToCommit = true

        if a1.cancelRequest == nil and a1.cancelRetry == nil then
            u133(a1)
        end
    end

    local function beginReactionMutation(a1_2, a2, a3, a4, a5, a6, a7)
        -- Line: 934
        -- upvalues: u70 (ref), reactionStore (val), nowMs (val), u48 (val), u46 (val), commentsStore (val)
        -- upvalues: FFlagMomentsCommentActionsRealtime (upval), u44 (ref), a1 (val)
        -- upvalues: FFlagMomentsCommentLevelEvents (upval), u49 (val), scheduleReactionCommit (val)
        -- types: a1_2: string, a2: string, a3: string, a5: string?, a6: string, a7: string?
        if not u70 and reactionStore.getRestriction(a1_2, a2, false) == nil then
            local v1
            local v2 = nowMs()
            local v3 = reactionStore.getCooldownUntilMs(false)

            if v2 < v3 then
                return false
            end

            if v3 > 0 then
                reactionStore.setCooldownUntilMs(0)
            end

            local v4 = u48[a2]
            u48[a2] = nil

            if v4 ~= nil then
                v4()
            end

            v4 = reactionStore.beginIntent(a1_2, a2, a4, a5)
            local v5 = u46[a2]

            if v5 ~= nil then
                v5.verb = a6
                v5.generation = v4
                v5.desiredEmoteId = a5

                if v5.cancelRetry ~= nil then
                    v5.cancelRetry()

                    v5.cancelRetry = nil
                    v5.syncIsUncertain = true
                end
            else
                u46[a2] = {
                    attempt = 0,
                    syncIsUncertain = false,
                    readyToCommit = false,
                    feedItemId = a1_2,
                    commentId = a2,
                    emoteId = a3,
                    verb = a6,
                    generation = v4,
                    ownerGeneration = commentsStore.getOwnerGeneration(false),
                    startedAtMs = v2,
                    attemptGeneration = v4,
                    desiredEmoteId = a5,
                    syncedEmoteId = a7,
                }
            end

            if FFlagMomentsCommentActionsRealtime then
                v1 = u44
                v5.analyticsSession = if a1.getAnalyticsSession == nil then
                    nil
                else
                    if v1 == nil then
                        nil
                    else
                        if v1.feedItemId == a1_2 then
                            a1.getAnalyticsSession(a1_2, v1.sessionId)
                        else
                            nil
            end

            if FFlagMomentsCommentLevelEvents then
                v1 = u44
                v5.logCommentAction = if a1.getCommentActionLogger == nil then
                    nil
                else
                    if v1 == nil then
                        nil
                    else
                        if v1.feedItemId == a1_2 then
                            a1.getCommentActionLogger(a1_2, v1.sessionId)
                        else
                            nil
            end

            u49[a2] = a1_2
            scheduleReactionCommit(v5)

            return true
        end

        return false
    end

    local u154 = nil

    local function failInvalidContinuation(a1) -- Line: 1032; upvalues: collectionStore (val); types: a1: string
        local v1 = collectionStore.getState(a1)(false)

        if not (#v1.orderedCommentIds > 0) and v1.pendingSubmission == nil then
            collectionStore.failLoad(a1, "initial", "CommentsUnavailable")
            return
        end

        collectionStore.failLoad(a1, "more", "CommentsUnavailable")
    end

    local function continueAfterMerge(a1, a2, a3, a4)
        -- Line: 1041
        -- upvalues: u44 (ref), u70 (ref), commentsStore (val), failInvalidContinuation (val), u154 (ref)
        -- types: a1: string, a2: number, a4: boolean
        local v1

        if not a3.hasMore then
            return
        end

        local v2 = u44

        if (if u70 then
            nil
        else
            if v2 == nil then
                nil
            else
                if v2.feedItemId ~= a1 then
                    nil
                else
                    if v2.sessionId ~= a2 then
                        nil
                    else
                        if v2.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                            nil
                        else
                            if v2.refCount ~= 0 then v2 else nil)
            == nil then
            return
        end

        local nextCursor = a3.nextCursor

        if nextCursor ~= nil and v1.requestedCursors[nextCursor or "<initial>"] ~= true then
            if a4 then
                u154(a1, a2, "more", nextCursor)
            end

            return
        end

        failInvalidContinuation(a1)
    end

    local function commentsForUpsert(a1, a2)
        -- Line: 1067
        -- upvalues: reactionStore (val), commentsStore (val)
        -- types: a1: table, a2: number
        local reactions, v1, v2, v3, v4
        local v5 = table.create(#a1)
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            v3 = j
            v4 = reactionStore.getIntent(j.commentId, false)
            v1 = false

            if j.reactions ~= nil then
                v1 = false

                if v4 ~= nil then
                    reactions = j.reactions
                    v1 = (if reactions == nil then
                        nil
                    else
                        if reactions.userReaction == nil then
                            nil
                        else
                            reactions.userReaction.emoteId)
                        == v4.desiredEmoteId
                end
            end

            if v4 ~= nil and a2 < v4.generation and not v1 then
                v2 = commentsStore.getCachedComment(j.commentId).data(false)

                if v2 ~= nil then
                    v3 = table.clone(j)
                    v3.reactions = v2.reactions
                end
            end

            table.insert(v5, v3)
        end

        return v5
    end

    local function requestPinnedComment(a1_2, a2, a3)
        -- Line: 1088
        -- upvalues: a1 (val), commentsStore (val), reactionStore (val), fetchComment (val), observeRequest (upval)
        -- upvalues: u70 (ref), u44 (ref), sessionFilters (val), commentsForUpsert (val), cancelReactionRequest (val)
        -- upvalues: u48 (val), u49 (val), collectionStore (val)
        -- types: a1_2: table, a2: string, a3: number
        if not a1_2.hasRequestedPinnedComment and a1.getPinnedCommentId ~= nil then
            a1_2.hasRequestedPinnedComment = true
            local u11 = a1.getPinnedCommentId(a2, a3)

            if u11 ~= nil and u11 ~= "" then
                local u15 = commentsStore.getOwnerGeneration(false)
                local u19 = reactionStore.getGeneration(false)
                local v1 = fetchComment(a2, u11, a1.network)
                local u26 = {}

                function u26.cancel() -- Line: 1101
                end

                a1_2.activePinnedRequest = u26
                u26.cancel = observeRequest(
                    v1,
                    function(a1)
                        -- Line: 1104
                        -- upvalues: a1_2 (val), a2 (val), a3 (val), u15 (val), u70 (upval), u44 (upval)
                        -- upvalues: commentsStore (upval), u26 (val), u11 (val), sessionFilters (upval)
                        -- upvalues: commentsForUpsert (upval), u19 (val), reactionStore (upval)
                        -- upvalues: cancelReactionRequest (upval), u48 (upval), u49 (upval), collectionStore (upval)
                        local v1 = not u70

                        if v1 then
                            v1 = false

                            if u44 == a1_2 then
                                v1 = false

                                if a1_2.feedItemId == a2 then
                                    v1 = false

                                    if a1_2.sessionId == a3 then
                                        v1 = false

                                        if a1_2.ownerGeneration == u15 then
                                            v1 = commentsStore.getOwnerGeneration(false) == u15
                                        end
                                    end
                                end
                            end
                        end

                        if v1 and a1_2.activePinnedRequest == u26 then
                            a1_2.activePinnedRequest = nil
                            local result = if a1.status ~= "succeeded" then nil else a1.result

                            if result ~= nil
                                and result.commentId == u11
                                and result.feedItemId == a2
                                and result.status == "Active" then
                                local v2
                                local userId = if result.author == nil then
                                    nil
                                else
                                    result.author.userId

                                if sessionFilters == nil then
                                    commentsStore.upsertComments(
                                        commentsForUpsert(
                                            {result},
                                            u19
                                        ),
                                        u15
                                    )

                                    if reactionStore.reconcile(a2, u11, result.reactions, u19) then
                                        cancelReactionRequest(u11)

                                        v2 = u48[u11]
                                        u48[u11] = nil

                                        if v2 ~= nil then
                                            v2()
                                        end

                                        u49[u11] = nil
                                    end

                                    collectionStore.setPinnedComment(a2, u11)

                                    return
                                end

                                if sessionFilters.isCommentSessionHidden(u11) then
                                    return
                                end

                                if userId ~= nil and sessionFilters.isAuthorRecentlyBlocked(userId) then
                                    return
                                end

                                commentsStore.upsertComments(
                                    commentsForUpsert(
                                        {result},
                                        u19
                                    ),
                                    u15
                                )

                                if reactionStore.reconcile(a2, u11, result.reactions, u19) then
                                    cancelReactionRequest(u11)

                                    v2 = u48[u11]
                                    u48[u11] = nil

                                    if v2 ~= nil then
                                        v2()
                                    end

                                    u49[u11] = nil
                                end

                                collectionStore.setPinnedComment(a2, u11)
                            end
                        end
                    end
                )
            end
        end
    end

    local function applyListCommentCount(a1, a2, a3)
        -- Line: 1144
        -- upvalues: collectionStore (val), u47 (ref), commentsStore (val)
        -- types: a1: string, a3: number
        local commentCount = a2.commentCount

        if commentCount == nil or collectionStore.getPendingSubmission(a1) ~= nil then
            return
        end

        for i, j in u47 do
            if j.feedItemId == a1 then
                return
            end
        end

        local v1 = commentsStore.getCachedMomentComments(a1).data(false)

        if v1 == nil then
            return
        end

        local v2 = a2.commentCountIsCapped == true

        if v1.count == commentCount and v1.countIsCapped == true == v2 then
            return
        end

        local v3 = table.clone(v1)
        v3.count = commentCount
        v3.countIsCapped = v2

        commentsStore.upsertMomentComments(
            {[a1] = v3},
            a3
        )
    end

    function u154(a1_2, a2, a3, a4)
        -- Line: 1173
        -- upvalues: u44 (ref), u70 (ref), commentsStore (val), FFlagMomentsComments (upval), reactionStore (val)
        -- upvalues: failInvalidContinuation (val), collectionStore (val), a1 (val), EventNames (upval), fetchPage (val)
        -- upvalues: observeRequest (upval), FFlagMomentsCommentsCountAnalytics (upval)
        -- upvalues: getCommentsFailureReason (upval), MomentsComments (upval), readStatusCode (val)
        -- upvalues: commentsForUpsert (val), cancelReactionRequest (val), u48 (val), u49 (val)
        -- upvalues: FFlagMomentsCommentsListCountRefresh (upval), applyListCommentCount (val), continueAfterMerge (val)
        -- upvalues: clearReactionsForFeed (val), u154 (ref), FFlagMomentsCommentDeepLinks (upval)
        -- upvalues: requestPinnedComment (val)
        -- types: a1_2: string, a2: number, a3: string, a4: string?
        local v1 = u44
        local u14 = if u70
            or v1 == nil or v1.feedItemId ~= a1_2 or v1.sessionId ~= a2 then
            nil
        else
            if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                nil
            else
                if v1.refCount ~= 0 then v1 else nil

        if u14 ~= nil and u14.activePageRequest == nil then
            local initialLoadType, u81, u98, v2, v3
            local u21 = commentsStore.getOwnerGeneration(false)
            local u27 = if not FFlagMomentsComments then 0 else reactionStore.getGeneration(false)

            if a3 ~= "more" then
                if a3 ~= "initial" then
                    collectionStore.beginLoadMore(a1_2)
                else
                    collectionStore.beginInitialLoad(a1_2)
                end

                u81 = nil
                initialLoadType = if a3 ~= "more" then u14.initialLoadType else "pagination"

                if FFlagMomentsComments and a1.getAnalyticsSession ~= nil then
                    u81 = a1.getAnalyticsSession(a1_2, a2)

                    if u81 ~= nil then
                        u81.logEvent(
                            EventNames.MomentCommentsListLoadAttempted,
                            {loadType = initialLoadType}
                        )
                    end
                end

                v3 = fetchPage(
                    {sort = "newest", feedItemId = a1_2, cursor = a4},
                    a1.network
                )
                u98 = {}

                function u98.cancel() -- Line: 1209
                end

                u14.activePageRequest = u98
                u98.cancel = observeRequest(
                    v3,
                    function(a1)
                        -- Line: 1213
                        -- upvalues: u14 (val), a1_2 (val), a2 (val), u21 (val), u70 (upval), u44 (upval)
                        -- upvalues: commentsStore (upval), u98 (val), FFlagMomentsComments (upval), u81 (ref)
                        -- upvalues: initialLoadType (val), FFlagMomentsCommentsCountAnalytics (upval)
                        -- upvalues: EventNames (upval), getCommentsFailureReason (upval), MomentsComments (upval)
                        -- upvalues: readStatusCode (upval), commentsForUpsert (upval), u27 (val), reactionStore (upval)
                        -- upvalues: cancelReactionRequest (upval), u48 (upval), u49 (upval)
                        -- upvalues: FFlagMomentsCommentsListCountRefresh (upval), a3 (val)
                        -- upvalues: applyListCommentCount (upval), collectionStore (upval), continueAfterMerge (upval)
                        -- upvalues: clearReactionsForFeed (upval), u154 (upval), a4 (val)
                        local v1 = not u70

                        if v1 then
                            v1 = false

                            if u44 == u14 then
                                v1 = false

                                if u14.feedItemId == a1_2 then
                                    v1 = false

                                    if u14.sessionId == a2 then
                                        v1 = false

                                        if u14.ownerGeneration == u21 then
                                            v1 = commentsStore.getOwnerGeneration(false) == u21
                                        end
                                    end
                                end
                            end
                        end

                        if v1 and u14.activePageRequest == u98 then
                            local v2, v3
                            u14.activePageRequest = nil

                            if FFlagMomentsComments and u81 ~= nil then
                                if a1.status ~= "succeeded" or a1.result == nil then
                                    local logEvent = u81.logEvent
                                    local MomentCommentsListLoadFailed = EventNames.MomentCommentsListLoadFailed
                                    v3 = {loadType = initialLoadType}
                                    local v4 = getCommentsFailureReason
                                    local v5 = MomentsComments.parseCommentsError(a1.error)
                                    v3.failureReason = v4(if v5 == nil then "CommentsUnavailable" else v5.errorCode, readStatusCode(a1, nil))

                                    logEvent(MomentCommentsListLoadFailed, v3)
                                else
                                    v1 = {loadType = initialLoadType}

                                    if FFlagMomentsCommentsCountAnalytics then
                                        v1.loadedCommentCount = tostring(#a1.result.comments)
                                    end

                                    u81.logEvent(EventNames.MomentCommentsListLoadSucceeded, v1)
                                end
                            end

                            if a1.status == "succeeded" and a1.result ~= nil then
                                local v6

                                if not FFlagMomentsComments then
                                    commentsStore.upsertComments(a1.result.comments, u21)

                                    v6 = a1
                                else
                                    local commentId, v7
                                    commentsStore.upsertComments(commentsForUpsert(a1.result.comments, u27), u21)

                                    v2 = nil
                                    v3 = nil
                                    v6 = a1

                                    for i, j in a1.result.comments, v2, v3 do
                                        if reactionStore.reconcile(a1_2, j.commentId, j.reactions, u27) then
                                            cancelReactionRequest(j.commentId)

                                            commentId = j.commentId
                                            v7 = u48[commentId]
                                            u48[commentId] = nil

                                            if v7 ~= nil then
                                                v7()
                                            end

                                            u49[j.commentId] = nil
                                        end
                                    end
                                end

                                if FFlagMomentsCommentsListCountRefresh and a3 == "initial" then
                                    applyListCommentCount(a1_2, v6.result, u21)
                                end

                                v1 = if a3 ~= "initial" then
                                    collectionStore.completeLoadMore(a1_2, v6.result)
                                else
                                    collectionStore.completeInitialLoad(a1_2, v6.result)
                                continueAfterMerge(a1_2, a2, v6.result, v1.shouldContinuePaging)

                                return
                            end

                            v2 = MomentsComments.parseCommentsError(a1.error)
                            local errorCode_2 = if v2 == nil then "CommentsUnavailable" else v2.errorCode

                            if FFlagMomentsComments and errorCode_2 == "MomentUnavailable" then
                                clearReactionsForFeed(a1_2, errorCode_2)
                            end

                            if a3 == "more" and errorCode_2 == "InvalidCursor" then
                                if FFlagMomentsComments then
                                    u14.initialLoadType = "refresh"
                                end

                                collectionStore.resetListSession(a1_2)
                                table.clear(u14.requestedCursors)
                                u154(a1_2, a2, "initial", nil)

                                return
                            end

                            if a3 == "more" and a4 ~= nil then
                                v3 = a4 or "<initial>"
                                u14.requestedCursors[v3] = nil
                            end

                            collectionStore.failLoad(a1_2, a3, errorCode_2)
                        end
                    end
                )
                v2 = not u70

                if v2 then
                    v2 = false

                    if u44 == u14 then
                        v2 = false

                        if u14.feedItemId == a1_2 then
                            v2 = false

                            if u14.sessionId == a2 then
                                v2 = false

                                if u14.ownerGeneration == u21 then
                                    v2 = commentsStore.getOwnerGeneration(false) == u21
                                end
                            end
                        end
                    end
                end

                if not v2 then
                    if u14.activePageRequest == u98 then
                        u14.activePageRequest = nil
                    end

                    u98.cancel()

                    return false
                end

                if FFlagMomentsCommentDeepLinks and a3 == "initial" then
                    requestPinnedComment(u14, a1_2, a2)
                end

                return true
            end

            if a4 ~= nil and u14.requestedCursors[a4 or "<initial>"] ~= true then
                u14.requestedCursors[a4 or "<initial>"] = true

                if a3 ~= "initial" then
                    collectionStore.beginLoadMore(a1_2)
                else
                    collectionStore.beginInitialLoad(a1_2)
                end

                u81 = nil
                initialLoadType = if a3 ~= "more" then u14.initialLoadType else "pagination"

                if FFlagMomentsComments and a1.getAnalyticsSession ~= nil then
                    u81 = a1.getAnalyticsSession(a1_2, a2)

                    if u81 ~= nil then
                        u81.logEvent(
                            EventNames.MomentCommentsListLoadAttempted,
                            {loadType = initialLoadType}
                        )
                    end
                end

                v3 = fetchPage(
                    {sort = "newest", feedItemId = a1_2, cursor = a4},
                    a1.network
                )
                u98 = {}

                function u98.cancel() -- Line: 1209
                end

                u14.activePageRequest = u98
                u98.cancel = observeRequest(
                    v3,
                    function(a1)
                        -- Line: 1213
                        -- upvalues: u14 (val), a1_2 (val), a2 (val), u21 (val), u70 (upval), u44 (upval)
                        -- upvalues: commentsStore (upval), u98 (val), FFlagMomentsComments (upval), u81 (ref)
                        -- upvalues: initialLoadType (val), FFlagMomentsCommentsCountAnalytics (upval)
                        -- upvalues: EventNames (upval), getCommentsFailureReason (upval), MomentsComments (upval)
                        -- upvalues: readStatusCode (upval), commentsForUpsert (upval), u27 (val), reactionStore (upval)
                        -- upvalues: cancelReactionRequest (upval), u48 (upval), u49 (upval)
                        -- upvalues: FFlagMomentsCommentsListCountRefresh (upval), a3 (val)
                        -- upvalues: applyListCommentCount (upval), collectionStore (upval), continueAfterMerge (upval)
                        -- upvalues: clearReactionsForFeed (upval), u154 (upval), a4 (val)
                        local v1 = not u70

                        if v1 then
                            v1 = false

                            if u44 == u14 then
                                v1 = false

                                if u14.feedItemId == a1_2 then
                                    v1 = false

                                    if u14.sessionId == a2 then
                                        v1 = false

                                        if u14.ownerGeneration == u21 then
                                            v1 = commentsStore.getOwnerGeneration(false) == u21
                                        end
                                    end
                                end
                            end
                        end

                        if v1 and u14.activePageRequest == u98 then
                            local v2, v3
                            u14.activePageRequest = nil

                            if FFlagMomentsComments and u81 ~= nil then
                                if a1.status ~= "succeeded" or a1.result == nil then
                                    local logEvent = u81.logEvent
                                    local MomentCommentsListLoadFailed = EventNames.MomentCommentsListLoadFailed
                                    v3 = {loadType = initialLoadType}
                                    local v4 = getCommentsFailureReason
                                    local v5 = MomentsComments.parseCommentsError(a1.error)
                                    v3.failureReason = v4(if v5 == nil then "CommentsUnavailable" else v5.errorCode, readStatusCode(a1, nil))

                                    logEvent(MomentCommentsListLoadFailed, v3)
                                else
                                    v1 = {loadType = initialLoadType}

                                    if FFlagMomentsCommentsCountAnalytics then
                                        v1.loadedCommentCount = tostring(#a1.result.comments)
                                    end

                                    u81.logEvent(EventNames.MomentCommentsListLoadSucceeded, v1)
                                end
                            end

                            if a1.status == "succeeded" and a1.result ~= nil then
                                local v6

                                if not FFlagMomentsComments then
                                    commentsStore.upsertComments(a1.result.comments, u21)

                                    v6 = a1
                                else
                                    local commentId, v7
                                    commentsStore.upsertComments(commentsForUpsert(a1.result.comments, u27), u21)

                                    v2 = nil
                                    v3 = nil
                                    v6 = a1

                                    for i, j in a1.result.comments, v2, v3 do
                                        if reactionStore.reconcile(a1_2, j.commentId, j.reactions, u27) then
                                            cancelReactionRequest(j.commentId)

                                            commentId = j.commentId
                                            v7 = u48[commentId]
                                            u48[commentId] = nil

                                            if v7 ~= nil then
                                                v7()
                                            end

                                            u49[j.commentId] = nil
                                        end
                                    end
                                end

                                if FFlagMomentsCommentsListCountRefresh and a3 == "initial" then
                                    applyListCommentCount(a1_2, v6.result, u21)
                                end

                                v1 = if a3 ~= "initial" then
                                    collectionStore.completeLoadMore(a1_2, v6.result)
                                else
                                    collectionStore.completeInitialLoad(a1_2, v6.result)
                                continueAfterMerge(a1_2, a2, v6.result, v1.shouldContinuePaging)

                                return
                            end

                            v2 = MomentsComments.parseCommentsError(a1.error)
                            local errorCode_2 = if v2 == nil then "CommentsUnavailable" else v2.errorCode

                            if FFlagMomentsComments and errorCode_2 == "MomentUnavailable" then
                                clearReactionsForFeed(a1_2, errorCode_2)
                            end

                            if a3 == "more" and errorCode_2 == "InvalidCursor" then
                                if FFlagMomentsComments then
                                    u14.initialLoadType = "refresh"
                                end

                                collectionStore.resetListSession(a1_2)
                                table.clear(u14.requestedCursors)
                                u154(a1_2, a2, "initial", nil)

                                return
                            end

                            if a3 == "more" and a4 ~= nil then
                                v3 = a4 or "<initial>"
                                u14.requestedCursors[v3] = nil
                            end

                            collectionStore.failLoad(a1_2, a3, errorCode_2)
                        end
                    end
                )
                v2 = not u70

                if v2 then
                    v2 = false

                    if u44 == u14 then
                        v2 = false

                        if u14.feedItemId == a1_2 then
                            v2 = false

                            if u14.sessionId == a2 then
                                v2 = false

                                if u14.ownerGeneration == u21 then
                                    v2 = commentsStore.getOwnerGeneration(false) == u21
                                end
                            end
                        end
                    end
                end

                if not v2 then
                    if u14.activePageRequest == u98 then
                        u14.activePageRequest = nil
                    end

                    u98.cancel()

                    return false
                end

                if FFlagMomentsCommentDeepLinks and a3 == "initial" then
                    requestPinnedComment(u14, a1_2, a2)
                end

                return true
            end

            failInvalidContinuation(a1_2)

            return false
        end

        return false
    end

    local function revokeViewerWrite(a1, a2)
        -- Line: 1305
        -- upvalues: commentsStore (val), markFeedUnavailable (val)
        -- types: a1: string, a2: number
        local v1 = commentsStore.getCachedMomentComments(a1).data(false)

        if v1 == nil then
            markFeedUnavailable(a1, "ViewerNotEligibleToWrite")
            return
        end

        local v2 = table.clone(v1)
        v2.viewerCanWrite = false

        commentsStore.upsertMomentComments(
            {[a1] = v2},
            a2
        )
    end

    local function incrementMomentCommentCount(a1, a2)
        -- Line: 1316
        -- upvalues: commentsStore (val)
        -- types: a1: string, a2: number
        local v1 = commentsStore.getCachedMomentComments(a1).data(false)

        if v1 ~= nil and v1.count ~= nil and v1.countIsCapped ~= true then
            local v2 = table.clone(v1)
            v2.count = v1.count + 1

            commentsStore.upsertMomentComments(
                {[a1] = v2},
                a2
            )
        end
    end

    local function startPendingPost(a1_2, a2, a3, a4, a5)
        -- Line: 1327
        -- upvalues: u45 (ref), commentsStore (val), FFlagMomentsComments (upval), readRetryAfter (val), u72 (ref)
        -- upvalues: EventNames (upval), postComment (val), a1 (val), observeRequest (upval), u70 (ref), u44 (ref)
        -- upvalues: collectionStore (val), incrementMomentCommentCount (val), u71 (ref), readStatusCode (val)
        -- upvalues: MomentsComments (upval), setPostCooldown (val), getCommentsFailureReason (upval), u97 (upval)
        -- upvalues: markFeedUnavailable (val), revokeViewerWrite (val)
        -- types: a1_2: table, a2: string, a3: number, a5: boolean?
        if u45 ~= nil then
            return false
        end

        local u10 = commentsStore.getOwnerGeneration(false)
        local u11 = nil
        local u12 = nil
        local v1 = nil

        if FFlagMomentsComments then
            v1 = {
                [429] = {
                    function(a1) -- Line: 1348; upvalues: u11 (ref), u12 (ref), readRetryAfter (upval)
                        u11 = a1.statusCode
                        u12 = readRetryAfter(a1)
                    end,
                },
            }
        end

        local u20 = u72

        if FFlagMomentsComments and u20 ~= nil then
            u20.logEvent(EventNames.MomentCommentPostAttempted)
        end

        local v2 = postComment(
            a2,
            {text = a4.text, clientRequestId = a4.clientRequestId},
            a1.network,
            v1
        )
        local u41 = {
            analyticsSession = u20,
            clientRequestId = a4.clientRequestId,
            feedItemId = a2,
            sessionId = a3,
            ownerGeneration = u10,
        }

        function u41.cancel() -- Line: 1369
        end

        u45 = u41
        u41.cancel = observeRequest(
            v2,
            function(a1)
                -- Line: 1372
                -- upvalues: u45 (upval), u41 (val), a2 (val), a3 (val), u10 (val), a1_2 (val), u70 (upval), u44 (upval)
                -- upvalues: commentsStore (upval), collectionStore (upval), incrementMomentCommentCount (upval)
                -- upvalues: FFlagMomentsComments (upval), u20 (val), EventNames (upval), u71 (upval)
                -- upvalues: readStatusCode (upval), u11 (ref), MomentsComments (upval), a5 (val)
                -- upvalues: setPostCooldown (upval), u12 (ref), getCommentsFailureReason (upval), u97 (upval)
                -- upvalues: markFeedUnavailable (upval), revokeViewerWrite (upval)
                if u45 == u41
                    and u41.feedItemId == a2
                    and u41.sessionId == a3
                    and u41.ownerGeneration == u10 then
                    local v1 = not u70

                    if v1 then
                        v1 = false

                        if u44 == a1_2 then
                            v1 = false

                            if a1_2.feedItemId == a2 then
                                v1 = false

                                if a1_2.sessionId == a3 then
                                    v1 = false

                                    if a1_2.ownerGeneration == u10 then
                                        v1 = commentsStore.getOwnerGeneration(false) == u10
                                    end
                                end
                            end
                        end
                    end

                    if v1 then
                        u45 = nil
                        v1 = collectionStore.getPendingSubmission(a2)

                        if v1 ~= nil and v1.clientRequestId == u41.clientRequestId then
                            local v2

                            if a1.status == "succeeded" and a1.result ~= nil then
                                commentsStore.upsertComments(
                                    {a1.result},
                                    u10
                                )

                                collectionStore.resolvePendingSubmission(a2, a1.result)
                                incrementMomentCommentCount(a2, u10)

                                if FFlagMomentsComments and u20 ~= nil then
                                    u20.logEvent(
                                        EventNames.MomentCommentPostResult,
                                        {
                                            outcome = "success",
                                            commentId = a1.result.commentId,
                                        }
                                    )
                                end

                                if FFlagMomentsComments then
                                    v2 = u71
                                    u71 = nil

                                    if v2 ~= nil then
                                        v2(a1.result.text)
                                    end
                                end

                                return
                            end

                            if not FFlagMomentsComments then
                                v2 = MomentsComments.parseCommentsError(a1.error)

                                if v2 ~= nil then
                                    if v2.errorCode ~= "TextFilterRejected"
                                        and v2.errorCode ~= "RateLimited" then
                                        collectionStore.markPendingOutcomeUnknown(a2)
                                        return
                                    end

                                    collectionStore.rejectPendingSubmission(a2, v2.errorCode)

                                    if not FFlagMomentsComments then
                                        return
                                    end

                                    u71 = nil

                                    return
                                end

                                collectionStore.markPendingOutcomeUnknown(a2)

                                return
                            end

                            v2 = readStatusCode(a1, u11)
                            local v3 = MomentsComments.parseCommentsError(a1.error)
                            local errorCode = if v3 == nil then nil else v3.errorCode
                            local v4 = if errorCode ~= "CommentsUnavailable" then
                                if errorCode == nil then
                                    if v2 == nil then
                                        nil
                                    else
                                        if v2 == 408 then
                                            nil
                                        else
                                            if v2 < 400 then
                                                nil
                                            else
                                                if not (v2 >= 500) then
                                                    if v2 ~= 429 then
                                                        if v2 ~= 401 then
                                                            "PostRejected"
                                                        else
                                                            "AuthenticationRequired"
                                                    else
                                                        "RateLimited"
                                                else
                                                    nil
                                else
                                    errorCode
                            else
                                nil

                            if a5 and v4 ~= nil then
                                if v2 == 429 or v3 == nil then
                                    v4 = nil
                                end
                            end

                            if v2 == 429 then
                                setPostCooldown(u12)
                            end

                            if u20 ~= nil then
                                u20.logEvent(
                                    EventNames.MomentCommentPostResult,
                                    {
                                        outcome = if v4 == nil then "unknown" else "rejected",
                                        failureReason = getCommentsFailureReason(if v3 == nil then nil else v3.errorCode, v2),
                                    }
                                )
                            end

                            if v4 == nil then
                                collectionStore.markPendingOutcomeUnknown(a2)
                                return
                            end

                            collectionStore.rejectPendingSubmission(a2, v4)

                            if u97[v4] then
                                markFeedUnavailable(a2, v4)
                                return
                            end

                            if v4 ~= "ViewerNotEligibleToWrite" then
                                return
                            end

                            revokeViewerWrite(a2, u10)
                        end
                    end
                end
            end
        )
        local v3 = not u70

        if v3 then
            v3 = false

            if u44 == a1_2 then
                v3 = false

                if a1_2.feedItemId == a2 then
                    v3 = false

                    if a1_2.sessionId == a3 then
                        v3 = false

                        if a1_2.ownerGeneration == u10 then
                            v3 = commentsStore.getOwnerGeneration(false) == u10
                        end
                    end
                end
            end
        end

        if v3 then
            return true
        end

        if u45 == u41 then
            u45 = nil
        end

        u41.cancel()

        return false
    end

    local function decrementMomentCommentCount(a1, a2)
        -- Line: 1534
        -- upvalues: commentsStore (val)
        -- types: a1: string, a2: number
        local v1 = commentsStore.getCachedMomentComments(a1).data(false)

        if v1 ~= nil
            and v1.count ~= nil
            and v1.countIsCapped ~= true
            and not (v1.count <= 0) then
            local v2 = table.clone(v1)
            v2.count = v1.count - 1

            commentsStore.upsertMomentComments(
                {[a1] = v2},
                a2
            )
        end
    end

    local function removeDeletedComment(a1, a2, a3)
        -- Line: 1549
        -- upvalues: sessionFilters (val), collectionStore (val), FFlagMomentsComments (upval)
        -- upvalues: cancelReactionRequest (val), u48 (val), u49 (val), reactionStore (val)
        -- upvalues: decrementMomentCommentCount (val)
        -- types: a1: string, a2: string, a3: number
        if sessionFilters ~= nil then
            sessionFilters.hideCommentForSession(a2)
        end

        local v1 = collectionStore.getState(a1)(false)

        if table.find(v1.orderedCommentIds, a2) ~= nil
            or table.find(v1.stickyPostedCommentIds, a2) ~= nil then
            collectionStore.removeCommentId(a1, a2)
        end

        if FFlagMomentsComments then
            cancelReactionRequest(a2)

            local v2 = u48[a2]
            u48[a2] = nil

            if v2 ~= nil then
                v2()
            end

            u49[a2] = nil
            reactionStore.clearComment(a2)
        end

        decrementMomentCommentCount(a1, a3)
    end

    local function cancelActiveDeletes() -- Line: 1641; upvalues: u47 (ref)
        local v1 = u47
        u47 = {}

        for i, j in v1 do
            j.cancel()
        end
    end

    local function cancelActivePost(a1)
        -- Line: 1649
        -- upvalues: u45 (ref), FFlagMomentsComments (upval), commentsStore (val), EventNames (upval)
        -- upvalues: collectionStore (val)
        -- types: a1: boolean
        local v1 = u45
        u45 = nil

        if v1 == nil then
            return
        end

        if FFlagMomentsComments
            and v1.analyticsSession ~= nil
            and v1.ownerGeneration == commentsStore.getOwnerGeneration(false) then
            v1.analyticsSession.logEvent(
                EventNames.MomentCommentPostResult,
                {outcome = "cancelled", failureReason = "cancelled"}
            )
        end

        v1.cancel()

        if a1 then
            local v2 = collectionStore.getPendingSubmission(v1.feedItemId)

            if v2 ~= nil and v2.clientRequestId == v1.clientRequestId then
                collectionStore.markPendingOutcomeUnknown(v1.feedItemId)
            end
        end
    end

    local function retireActiveSession(a1)
        -- Line: 1674
        -- upvalues: FFlagMomentsComments (upval), u71 (ref), u44 (ref), cancelActivePost (val), u72 (ref)
        -- types: a1: boolean
        if FFlagMomentsComments and not a1 then
            u71 = nil
        end

        local v1 = u44
        u44 = nil

        if v1 ~= nil then
            local activePageRequest = v1.activePageRequest
            v1.activePageRequest = nil

            if activePageRequest ~= nil then
                activePageRequest.cancel()
            end

            local activePinnedRequest = v1.activePinnedRequest
            v1.activePinnedRequest = nil

            if activePinnedRequest ~= nil then
                v1.hasRequestedPinnedComment = false
                activePinnedRequest.cancel()
            end
        end

        cancelActivePost(a1)

        if FFlagMomentsComments and not a1 then
            u72 = nil
        end
    end

    local function ensureInitialLoad(a1, a2)
        -- Line: 1747
        -- upvalues: u44 (ref), u70 (ref), commentsStore (val), collectionStore (val), LoadStatus (upval), u154 (ref)
        -- types: a1: string, a2: number
        local v1 = u44

        if (if u70 then
            nil
        else
            if v1 == nil then
                nil
            else
                if v1.feedItemId ~= a1 then
                    nil
                else
                    if v1.sessionId ~= a2 then
                        nil
                    else
                        if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                            nil
                        else
                            if v1.refCount ~= 0 then v1 else nil)
            == nil then
            return false
        end

        v1 = collectionStore.getState(a1)(false)

        if v1.initialLoadStatus == LoadStatus.Idle
            and v1.loadMoreStatus ~= LoadStatus.Loading then
            return u154(a1, a2, "initial", nil)
        end

        return false
    end

    local function loadMore(a1, a2)
        -- Line: 1759
        -- upvalues: collectionStore (val), LoadStatus (upval), u154 (ref)
        -- types: a1: string, a2: number
        local v1 = collectionStore.getState(a1)(false)

        if v1.hasMore == true
            and v1.initialLoadStatus ~= LoadStatus.Loading
            and v1.loadMoreStatus ~= LoadStatus.Loading
            and v1.loadMoreStatus ~= LoadStatus.Failed then
            return u154(a1, a2, "more", v1.nextCursor)
        end

        return false
    end

    local function retryInitial(a1, a2)
        -- Line: 1772
        -- upvalues: u44 (ref), u70 (ref), commentsStore (val), FFlagMomentsComments (upval), collectionStore (val)
        -- upvalues: LoadStatus (upval), ensureInitialLoad (val)
        -- types: a1: string, a2: number
        local v1
        local v2 = u44

        if (if u70 then
            nil
        else
            if v2 == nil then
                nil
            else
                if v2.feedItemId ~= a1 then
                    nil
                else
                    if v2.sessionId ~= a2 then
                        nil
                    else
                        if v2.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                            nil
                        else
                            if v2.refCount ~= 0 then v2 else nil)
            == nil then
            return false
        end

        if FFlagMomentsComments
            and collectionStore.getState(a1)(false).initialLoadStatus == LoadStatus.Success then
            v1.initialLoadType = "refresh"
        end

        local activePageRequest = v1.activePageRequest
        v1.activePageRequest = nil

        if activePageRequest ~= nil then
            activePageRequest.cancel()
        end

        local activePinnedRequest = v1.activePinnedRequest
        v1.activePinnedRequest = nil

        if activePinnedRequest ~= nil then
            v1.hasRequestedPinnedComment = false
            activePinnedRequest.cancel()
        end

        table.clear(v1.requestedCursors)
        collectionStore.resetListSession(a1)

        return ensureInitialLoad(a1, a2)
    end

    local function resolveCommentAuthor(a1) -- Line: 1807; upvalues: commentsStore (val); types: a1: string
        local v1 = commentsStore.getCachedComment(a1).data(false)

        if v1 ~= nil and v1.author ~= nil then
            return v1.author.userId
        end

        return nil
    end

    local function containsCommentByAuthor(a1, a2)
        -- Line: 1815
        -- upvalues: commentsStore (val)
        -- types: a1: table, a2: string
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            v1 = commentsStore.getCachedComment(j).data(false)

            if (if v1 == nil then nil else if v1.author ~= nil then v1.author.userId else nil)
                == a2 then
                return true
            end
        end

        return false
    end

    local u221 = Signals.createEffect(function(a1)
        -- Line: 1866
        -- upvalues: commentsStore (val), u69 (ref), FFlagMomentsComments (upval), u71 (ref), u44 (ref), u45 (ref)
        -- upvalues: EventNames (upval), u72 (ref), u47 (ref), clearReactionState (val), u56 (ref), u55 (val)
        -- upvalues: collectionStore (val)
        local v1 = commentsStore.getOwnerGeneration(a1)

        if v1 == u69 then
            return
        end

        u69 = v1

        if FFlagMomentsComments then
            u71 = nil
        end

        local v2 = u44
        u44 = nil

        if v2 ~= nil then
            local activePageRequest = v2.activePageRequest
            v2.activePageRequest = nil

            if activePageRequest ~= nil then
                activePageRequest.cancel()
            end

            local activePinnedRequest = v2.activePinnedRequest
            v2.activePinnedRequest = nil

            if activePinnedRequest ~= nil then
                v2.hasRequestedPinnedComment = false
                activePinnedRequest.cancel()
            end
        end

        local v3 = u45
        u45 = nil

        if v3 ~= nil then
            if FFlagMomentsComments
                and v3.analyticsSession ~= nil
                and v3.ownerGeneration == commentsStore.getOwnerGeneration(false) then
                v3.analyticsSession.logEvent(
                    EventNames.MomentCommentPostResult,
                    {outcome = "cancelled", failureReason = "cancelled"}
                )
            end

            v3.cancel()
        end

        if FFlagMomentsComments then
            u72 = nil
        end

        v2 = u47
        u47 = {}

        for i, j in v2 do
            j.cancel()
        end

        if FFlagMomentsComments then
            clearReactionState()
        end

        if FFlagMomentsComments then
            if u56 ~= nil then
                u56()

                u56 = nil
            end

            u55(0)
        end

        collectionStore.clear()
    end)

    return {
        acquireSession = function(a1, a2)
            -- Line: 1689
            -- upvalues: u70 (ref), FFlagMomentsComments (upval), catalogStore (val), commentsStore (val), u44 (ref)
            -- upvalues: collectionStore (val), u71 (ref), cancelActivePost (val), u72 (ref)
            -- types: a1: string, a2: number
            if u70 then
                return function() -- Line: 1691
                end
            end

            if FFlagMomentsComments and catalogStore ~= nil and catalogStore.getAndFetchEmojiSets ~= nil then
                catalogStore.getAndFetchEmojiSets()
            end

            local v1 = commentsStore.getOwnerGeneration(false)
            local v2 = u44

            if v2 == nil
                or v2.feedItemId ~= a1
                or v2.sessionId ~= a2
                or v2.ownerGeneration ~= v1 then
                local v3 = false

                if v2 ~= nil then
                    v3 = false

                    if v2.feedItemId == a1 then
                        v3 = v2.ownerGeneration == v1
                    end
                end

                if FFlagMomentsComments and not v3 then
                    u71 = nil
                end

                local v4 = u44
                u44 = nil

                if v4 ~= nil then
                    local activePageRequest = v4.activePageRequest
                    v4.activePageRequest = nil

                    if activePageRequest ~= nil then
                        activePageRequest.cancel()
                    end

                    local activePinnedRequest = v4.activePinnedRequest
                    v4.activePinnedRequest = nil

                    if activePinnedRequest ~= nil then
                        v4.hasRequestedPinnedComment = false
                        activePinnedRequest.cancel()
                    end
                end

                cancelActivePost(v3)

                if FFlagMomentsComments and not v3 then
                    u72 = nil
                end

                collectionStore.selectFeed(a1, v1)

                u44 = {
                    refCount = 0,
                    hasRequestedPinnedComment = false,
                    initialLoadType = "initial",
                    feedItemId = a1,
                    sessionId = a2,
                    ownerGeneration = v1,
                    requestedCursors = {},
                }
                collectionStore.beginListSession(a1)
            elseif v2.refCount == 0 then
                collectionStore.resetListSession(a1)
            end

            local u87 = v2
            u87.refCount = u87.refCount + 1
            local u90 = false

            return function() -- Line: 1731; upvalues: u90 (ref), u44 (upval), u87 (val)
                if u90 then
                    return
                end

                u90 = true
                local v1 = u44

                if v1 ~= nil and v1 == u87 then
                    v1.refCount = math.max(0, v1.refCount - 1)

                    if v1.refCount == 0 then
                        local activePageRequest = v1.activePageRequest
                        v1.activePageRequest = nil

                        if activePageRequest ~= nil then
                            activePageRequest.cancel()
                        end

                        local activePinnedRequest = v1.activePinnedRequest
                        v1.activePinnedRequest = nil

                        if activePinnedRequest ~= nil then
                            v1.hasRequestedPinnedComment = false
                            activePinnedRequest.cancel()
                        end
                    end
                end
            end
        end,
        ensureInitialLoad = ensureInitialLoad,
        loadMore = loadMore,
        retryInitial = retryInitial,
        retryLoadMore = function(a1, a2)
            -- Line: 1788
            -- upvalues: u44 (ref), u70 (ref), commentsStore (val), collectionStore (val), LoadStatus (upval)
            -- upvalues: retryInitial (val), u154 (ref)
            -- types: a1: string, a2: number
            local v1 = u44

            if (if u70 then
                nil
            else
                if v1 == nil then
                    nil
                else
                    if v1.feedItemId ~= a1 then
                        nil
                    else
                        if v1.sessionId ~= a2 then
                            nil
                        else
                            if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                                nil
                            else
                                if v1.refCount ~= 0 then v1 else nil)
                == nil then
                return false
            end

            v1 = collectionStore.getState(a1)(false)

            if v1.hasMore == true
                and v1.initialLoadStatus ~= LoadStatus.Loading
                and v1.loadMoreStatus ~= LoadStatus.Loading then
                local v2

                if v1.nextCursor ~= nil
                    and v2.requestedCursors[v1.nextCursor or "<initial>"] ~= true then
                    return u154(a1, a2, "more", v1.nextCursor)
                end

                return retryInitial(a1, a2)
            end

            return false
        end,
        submitComment = function(a1_2, a2, a3)
            -- Line: 1474
            -- upvalues: u44 (ref), u70 (ref), commentsStore (val), u45 (ref), collectionStore (val)
            -- upvalues: FFlagMomentsComments (upval), u54 (val), nowMs (val), u56 (ref), u55 (val), a1 (val), u72 (ref)
            -- upvalues: u71 (ref), startPendingPost (val)
            -- types: a1_2: string, a2: number, a3: string
            local v1 = u44
            local v2 = if u70 then
                nil
            else
                if v1 == nil then
                    nil
                else
                    if v1.feedItemId ~= a1_2 then
                        nil
                    else
                        if v1.sessionId ~= a2 then
                            nil
                        else
                            if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                                nil
                            else
                                if v1.refCount ~= 0 then v1 else nil

            if v2 ~= nil and u45 == nil and collectionStore.getPendingSubmission(a1_2) == nil then
                local v3

                if FFlagMomentsComments then
                    v3 = u54(false)

                    if v3 == 0 then
                        v1 = false
                    elseif not (nowMs() < v3) then
                        if u56 ~= nil then
                            u56()

                            u56 = nil
                        end

                        u55(0)

                        v1 = false
                    else
                        v1 = true
                    end

                    if v1 then
                        return false
                    end
                end

                v1 = collectionStore.beginPendingSubmission(a1_2, a3)
                v3 = collectionStore.getPendingSubmission(a1_2)

                if v3 ~= nil and v3.clientRequestId == v1 then
                    if FFlagMomentsComments and a1.getAnalyticsSession ~= nil then
                        u72 = a1.getAnalyticsSession(a1_2, a2)
                    end

                    if FFlagMomentsComments and a1.getCommentPostedCallback ~= nil then
                        u71 = a1.getCommentPostedCallback(a1_2, a2)
                    end

                    return (startPendingPost(v2, a1_2, a2, v3))
                end

                return false
            end

            return false
        end,
        retryPendingSubmission = function(a1, a2)
            -- Line: 1498
            -- upvalues: u44 (ref), u70 (ref), commentsStore (val), u45 (ref), collectionStore (val)
            -- upvalues: FFlagMomentsComments (upval), u54 (val), nowMs (val), u56 (ref), u55 (val)
            -- upvalues: startPendingPost (val)
            -- types: a1: string, a2: number
            local v1 = u44
            local v2 = if u70 then
                nil
            else
                if v1 == nil then
                    nil
                else
                    if v1.feedItemId ~= a1 then
                        nil
                    else
                        if v1.sessionId ~= a2 then
                            nil
                        else
                            if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                                nil
                            else
                                if v1.refCount ~= 0 then v1 else nil

            if v2 ~= nil and u45 == nil then
                v1 = collectionStore.getPendingSubmission(a1)

                if v1 ~= nil and v1.status == "OutcomeUnknown" then
                    local v3

                    if FFlagMomentsComments then
                        local v4 = u54(false)

                        if v4 == 0 then
                            v3 = false
                        elseif not (nowMs() < v4) then
                            if u56 ~= nil then
                                u56()

                                u56 = nil
                            end

                            u55(0)

                            v3 = false
                        else
                            v3 = true
                        end

                        if v3 then
                            return false
                        end
                    end

                    collectionStore.markPendingSending(a1)

                    v3 = collectionStore.getPendingSubmission(a1)

                    if v3 ~= nil and v3.clientRequestId == v1.clientRequestId then
                        return (startPendingPost(v2, a1, a2, v3, true))
                    end

                    return false
                end

                return false
            end

            return false
        end,
        editPendingSubmission = function(a1, a2)
            -- Line: 1521
            -- upvalues: u44 (ref), u70 (ref), commentsStore (val), u45 (ref), collectionStore (val)
            -- types: a1: string, a2: number
            local v1 = u44

            if (if u70 then
                    nil
                else
                    if v1 == nil then
                        nil
                    else
                        if v1.feedItemId ~= a1 then
                            nil
                        else
                            if v1.sessionId ~= a2 then
                                nil
                            else
                                if v1.ownerGeneration ~= commentsStore.getOwnerGeneration(false) then
                                    nil
                                else
                                    if v1.refCount ~= 0 then v1 else nil)
                    ~= nil
                and u45 == nil then
                v1 = collectionStore.getPendingSubmission(a1)

                if v1 ~= nil and v1.status == "OutcomeUnknown" then
                    collectionStore.rejectPendingSubmission(a1, "SubmissionOutcomeUnknown")
                    return true
                end

                return false
            end

            return false
        end,
        getPostCooldownUntilMs = u54,
        ensureReactionPresent = if not FFlagMomentsComments then
            rejectReactionMutation
        else
            function(a1, a2, a3, a4)
                -- Line: 998
                -- upvalues: reactionStore (val), beginReactionMutation (val)
                -- types: a1: string, a2: string, a3: string
                if a4 == nil then
                    return false
                end

                local reactions = reactionStore.getProjection(a1, a2, a4, false).reactions

                if reactions ~= nil
                    and (if reactions == nil then
                        nil
                    else
                        if reactions.userReaction == nil then
                            nil
                        else
                            reactions.userReaction.emoteId)
                        == nil then
                    return (beginReactionMutation(a1, a2, a3, a4, a3, "PUT", nil))
                end

                return false
            end,
        ensureReactionAbsent = if not FFlagMomentsComments then
            rejectReactionMutation
        else
            function(a1, a2, a3, a4)
                -- Line: 1014
                -- upvalues: reactionStore (val), beginReactionMutation (val)
                -- types: a1: string, a2: string, a3: string
                if a4 == nil then
                    return false
                end

                local reactions = reactionStore.getProjection(a1, a2, a4, false).reactions

                if reactions ~= nil
                    and (if reactions == nil then
                        nil
                    else
                        if reactions.userReaction == nil then
                            nil
                        else
                            reactions.userReaction.emoteId)
                        == a3 then
                    return (beginReactionMutation(a1, a2, a3, a4, nil, "DELETE", a3))
                end

                return false
            end,
        clearReactionState = if not FFlagMomentsComments then noOp else clearReactionState,
        deleteComment = function(a1_2, a2, a3, a4)
            -- Line: 1571
            -- upvalues: u70 (ref), u47 (ref), commentsStore (val), FFlagMomentsComments (upval), a1 (val), u44 (ref)
            -- upvalues: FFlagMomentsCommentActionsRealtime (upval), deleteComment (val)
            -- upvalues: FFlagMomentsCommentsListCountRefresh (upval), observeRequest (upval), MomentsComments (upval)
            -- upvalues: readStatusCode (val), getCommentsFailureReason (upval), removeDeletedComment (val)
            -- types: a1_2: string, a2: string, a3: function?, a4: function?
            if not u70 and u47[a2] == nil then
                local v1
                local u10 = commentsStore.getOwnerGeneration(false)
                local u22 = nil

                if FFlagMomentsComments and a1.getCommentDeletedCallback ~= nil then
                    local v2 = u44

                    if v2 ~= nil and v2.feedItemId == a1_2 then
                        u22 = a1.getCommentDeletedCallback(a1_2, v2.sessionId)
                    end
                end

                local u35 = nil

                if FFlagMomentsCommentActionsRealtime then
                    v1 = u44
                    u35 = if a1.getAnalyticsSession == nil then
                        nil
                    else
                        if v1 == nil then
                            nil
                        else
                            if v1.feedItemId == a1_2 then
                                a1.getAnalyticsSession(a1_2, v1.sessionId)
                            else
                                nil
                end

                v1 = deleteComment(a1_2, a2, a1.network)

                if FFlagMomentsCommentActionsRealtime and u35 ~= nil then
                    u35.logRealtimeEvent(
                        "MomentsCommentDelete",
                        {status = "attempted"}
                    )
                end

                local u54 = {}

                function u54.cancel() -- Line: 1598
                end

                u54.feedItemId = if not FFlagMomentsCommentsListCountRefresh then nil else a1_2
                u47[a2] = u54
                u54.cancel = observeRequest(
                    v1,
                    function(a1)
                        -- Line: 1602
                        -- upvalues: u47 (upval), a2 (val), u54 (val), u70 (upval), commentsStore (upval), u10 (val)
                        -- upvalues: MomentsComments (upval), readStatusCode (upval)
                        -- upvalues: FFlagMomentsCommentActionsRealtime (upval), u35 (ref)
                        -- upvalues: getCommentsFailureReason (upval), removeDeletedComment (upval), a1_2 (val)
                        -- upvalues: FFlagMomentsComments (upval), a4 (val), a3 (val), u22 (ref)
                        if u47[a2] ~= u54 then
                            return
                        end

                        u47[a2] = nil

                        if not u70 then
                            local v1 = commentsStore.getOwnerGeneration(false)

                            if v1 == u10 then
                                v1 = MomentsComments.parseCommentsError(a1.error)
                                local v2 = true

                                if readStatusCode(a1, nil) ~= 404 then
                                    v2 = false

                                    if v1 ~= nil then
                                        v2 = v1.errorCode == "CommentNotFound"
                                    end
                                end

                                if FFlagMomentsCommentActionsRealtime and u35 ~= nil then
                                    if a1.status == "succeeded" then
                                        u35.logRealtimeEvent(
                                            "MomentsCommentDelete",
                                            {status = "succeeded"}
                                        )
                                    elseif not v2 then
                                        local logRealtimeEvent = u35.logRealtimeEvent
                                        local v3 = {status = "failed"}
                                        local v4 = getCommentsFailureReason
                                        local v5 = MomentsComments.parseCommentsError(a1.error)
                                        v3.failureReason = v4(if v5 == nil then "CommentsUnavailable" else v5.errorCode, readStatusCode(a1, nil))

                                        logRealtimeEvent("MomentsCommentDelete", v3)
                                    else
                                        u35.logRealtimeEvent(
                                            "MomentsCommentDelete",
                                            {status = "already_deleted"}
                                        )
                                    end
                                end

                                if a1.status == "succeeded" or v2 then
                                    removeDeletedComment(a1_2, a2, u10)

                                    if FFlagMomentsComments and a1.status == "succeeded" and a4 ~= nil then
                                        a4()
                                    end
                                elseif a3 ~= nil then
                                    a3()
                                end

                                if FFlagMomentsComments and a1.status == "succeeded" and u22 ~= nil then
                                    u22()
                                end
                            end
                        end
                    end
                )

                return true
            end

            return false
        end,
        hideCommentsByAuthor = function(a1, a2)
            -- Line: 1824
            -- upvalues: u70 (ref), sessionFilters (val), collectionStore (val), commentsStore (val)
            -- upvalues: resolveCommentAuthor (val), u44 (ref), loadMore (val)
            -- types: a1: string, a2: string
            local v1, v2

            if u70 then
                return
            end

            if sessionFilters ~= nil then
                sessionFilters.markAuthorRecentlyBlocked(a2)
            end

            local v3 = collectionStore.getState(a1)(false)
            local v4 = v3.orderedCommentIds
            local v5 = nil
            local v6 = nil
            local v7, v8 = a2, a1

            for i, j in v4, v5, v6 do
                v1 = commentsStore.getCachedComment(j).data(false)

                if (if v1 == nil then
                    nil
                else
                    if v1.author ~= nil then v1.author.userId else nil)
                    == v7 then
                    v2 = true

                    if v2 then
                        collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                        v2 = u44

                        if v2 ~= nil
                            and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                            loadMore(v8, v2.sessionId)
                        end
                    else
                        v4 = v3.stickyPostedCommentIds
                        v5 = nil
                        v6 = nil

                        for k, n in v4, v5, v6 do
                            v1 = commentsStore.getCachedComment(n).data(false)

                            if (if v1 == nil then
                                nil
                            else
                                if v1.author ~= nil then v1.author.userId else nil)
                                == v7 then
                                v2 = true

                                if v2 then
                                    collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                                    v2 = u44

                                    if v2 ~= nil
                                        and #collectionStore.getState(v8)(false).orderedCommentIds
                                            == 0 then
                                        loadMore(v8, v2.sessionId)
                                    end
                                elseif v3.pinnedCommentId ~= nil then
                                    v4 = commentsStore.getCachedComment(v3.pinnedCommentId).data(false)

                                    if (if v4 == nil then
                                        nil
                                    else
                                        if v4.author ~= nil then v4.author.userId else nil)
                                        == v7 then
                                        collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                                        v2 = u44

                                        if v2 ~= nil
                                            and #collectionStore.getState(v8)(false).orderedCommentIds
                                                == 0 then
                                            loadMore(v8, v2.sessionId)
                                        end
                                    end
                                end

                                return
                            end
                        end

                        v2 = false

                        if v2 then
                            collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                            v2 = u44

                            if v2 ~= nil
                                and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                                loadMore(v8, v2.sessionId)
                            end
                        elseif v3.pinnedCommentId ~= nil then
                            v4 = commentsStore.getCachedComment(v3.pinnedCommentId).data(false)

                            if (if v4 == nil then
                                nil
                            else
                                if v4.author ~= nil then v4.author.userId else nil)
                                == v7 then
                                collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                                v2 = u44

                                if v2 ~= nil
                                    and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                                    loadMore(v8, v2.sessionId)
                                end
                            end
                        end
                    end

                    return
                end
            end

            v2 = false

            if v2 then
                collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                v2 = u44

                if v2 ~= nil and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                    loadMore(v8, v2.sessionId)
                end
            else
                v4 = v3.stickyPostedCommentIds
                v5 = nil
                v6 = nil

                for m, i5 in v4, v5, v6 do
                    v1 = commentsStore.getCachedComment(i5).data(false)

                    if (if v1 == nil then
                        nil
                    else
                        if v1.author ~= nil then v1.author.userId else nil)
                        == v7 then
                        v2 = true

                        if v2 then
                            collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                            v2 = u44

                            if v2 ~= nil
                                and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                                loadMore(v8, v2.sessionId)
                            end
                        elseif v3.pinnedCommentId ~= nil then
                            v4 = commentsStore.getCachedComment(v3.pinnedCommentId).data(false)

                            if (if v4 == nil then
                                nil
                            else
                                if v4.author ~= nil then v4.author.userId else nil)
                                == v7 then
                                collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                                v2 = u44

                                if v2 ~= nil
                                    and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                                    loadMore(v8, v2.sessionId)
                                end
                            end
                        end

                        return
                    end
                end

                v2 = false

                if v2 then
                    collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                    v2 = u44

                    if v2 ~= nil
                        and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                        loadMore(v8, v2.sessionId)
                    end
                elseif v3.pinnedCommentId ~= nil then
                    v4 = commentsStore.getCachedComment(v3.pinnedCommentId).data(false)

                    if (if v4 == nil then
                        nil
                    else
                        if v4.author ~= nil then v4.author.userId else nil)
                        == v7 then
                        collectionStore.removeCommentIdsByAuthor(v8, v7, resolveCommentAuthor)

                        v2 = u44

                        if v2 ~= nil
                            and #collectionStore.getState(v8)(false).orderedCommentIds == 0 then
                            loadMore(v8, v2.sessionId)
                        end
                    end
                end
            end
        end,
        restoreCommentsByAuthor = function(a1, a2)
            -- Line: 1849
            -- upvalues: u70 (ref), sessionFilters (val), u44 (ref), retryInitial (val)
            -- types: a1: string, a2: string
            if u70 then
                return
            end

            if sessionFilters ~= nil then
                if not sessionFilters.isAuthorRecentlyBlocked(a2) then
                    return
                end

                sessionFilters.unmarkAuthorRecentlyBlocked(a2)
            end

            local v1 = u44

            if v1 ~= nil then
                retryInitial(a1, v1.sessionId)
            end
        end,
        dispose = function()
            -- Line: 1883
            -- upvalues: u70 (ref), u221 (val), FFlagMomentsComments (upval), u71 (ref), u44 (ref), u45 (ref)
            -- upvalues: commentsStore (val), EventNames (upval), u72 (ref), u47 (ref), clearReactionState (val)
            -- upvalues: u56 (ref), u55 (val), collectionStore (val)
            if u70 then
                return
            end

            u70 = true
            u221()

            if FFlagMomentsComments then
                u71 = nil
            end

            local v1 = u44
            u44 = nil

            if v1 ~= nil then
                local activePageRequest = v1.activePageRequest
                v1.activePageRequest = nil

                if activePageRequest ~= nil then
                    activePageRequest.cancel()
                end

                local activePinnedRequest = v1.activePinnedRequest
                v1.activePinnedRequest = nil

                if activePinnedRequest ~= nil then
                    v1.hasRequestedPinnedComment = false
                    activePinnedRequest.cancel()
                end
            end

            local v2 = u45
            u45 = nil

            if v2 ~= nil then
                if FFlagMomentsComments
                    and v2.analyticsSession ~= nil
                    and v2.ownerGeneration == commentsStore.getOwnerGeneration(false) then
                    v2.analyticsSession.logEvent(
                        EventNames.MomentCommentPostResult,
                        {outcome = "cancelled", failureReason = "cancelled"}
                    )
                end

                v2.cancel()
            end

            if FFlagMomentsComments then
                u72 = nil
            end

            v1 = u47
            u47 = {}

            for i, j in v1 do
                j.cancel()
            end

            if FFlagMomentsComments then
                clearReactionState()
            end

            if FFlagMomentsComments then
                if u56 ~= nil then
                    u56()

                    u56 = nil
                end

                u55(0)
            end

            collectionStore.clear()
        end,
    }
end