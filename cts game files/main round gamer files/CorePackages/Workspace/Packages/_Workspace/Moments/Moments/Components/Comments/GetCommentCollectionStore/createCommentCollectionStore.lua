-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentCollectionStore.createCommentCollectionStore
-- Decompile time: 55.58 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local CommentCollectionTypes = require(script.Parent.CommentCollectionTypes)
local mergeCommentPage = require(script.Parent.mergeCommentPage)
local createCommentSessionFiltersStore = require(script.Parent.Parent.GetCommentSessionFiltersStore.createCommentSessionFiltersStore)
local LoadStatus = CommentCollectionTypes.LoadStatus
local pendingSentinel = CommentCollectionTypes.pendingSentinel
local createSignal = Signals.createSignal

local function specialOrderedIds(a1, a2) -- Line: 64; upvalues: pendingSentinel (val); types: a2: table?
    local v1 = {}
    local v2 = {}

    if a1 ~= nil then
        local v3 = pendingSentinel(a1.clientRequestId)
        table.insert(v1, v3)

        v2[v3] = true
    end

    for i, j in a2 or {} do
        if not v2[j] then
            table.insert(v1, j)

            v2[j] = true
        end
    end

    return v1
end

local function defaultState(a1, a2)
    -- Line: 82
    -- upvalues: specialOrderedIds (val), LoadStatus (val)
    -- types: a2: table?
    local v1 = a2 or {}
    return {
        hasMore = false,
        orderedCommentIds = specialOrderedIds(a1, v1),
        initialLoadStatus = LoadStatus.Idle,
        loadMoreStatus = LoadStatus.Idle,
        pendingSubmission = a1,
        stickyPostedCommentIds = table.clone(v1),
    }
end

return function(a1)
    -- Line: 99
    -- upvalues: createCommentSessionFiltersStore (val), createSignal (val), defaultState (val), pendingSentinel (val)
    -- upvalues: mergeCommentPage (val), LoadStatus (val), specialOrderedIds (val), HttpService (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local sessionFilters = if v1.sessionFilters == nil then
        createCommentSessionFiltersStore()
    else
        v1.sessionFilters
    local u10, u11 = createSignal(nil)
    local v2, v3 = createSignal((defaultState()))
    local u17 = {get = v2, set = v3}
    local u18 = nil
    local u19 = false

    local function requireSelectedSlot(a1)
        -- Line: 115
        -- upvalues: u19 (ref), u10 (val), u17 (val)
        -- types: a1: string
        assert(not u19, "Comment collection store is disposed")
        assert(u10(false) == a1, "Comment feed must be selected before mutation")

        return u17
    end

    local function currentFilters(a1) -- Line: 159; upvalues: sessionFilters (val)
        if a1 ~= nil then
            return a1
        end

        return sessionFilters.getFilters(false)
    end

    local function pendingSentinelFor(a1) -- Line: 166; upvalues: pendingSentinel (upval)
        local pendingSubmission = a1.pendingSubmission

        if pendingSubmission == nil then
            return nil
        end

        return pendingSentinel(pendingSubmission.clientRequestId)
    end

    local function applyMerge(a1, a2, a3, a4)
        -- Line: 174
        -- upvalues: u19 (ref), u10 (val), u17 (val), mergeCommentPage (upval), sessionFilters (val)
        -- upvalues: pendingSentinel (upval), LoadStatus (upval)
        -- types: a1: string, a3: boolean
        assert(not u19, "Comment collection store is disposed")
        assert(u10(false) == a1, "Comment feed must be selected before mutation")

        local v1 = u17
        local v2 = v1.get(false)
        local v3 = {}

        for i, j in v2.orderedCommentIds do
            v3[j] = true
        end

        local v4 = {}

        for k, n in a2.comments do
            v4[n.commentId] = true
        end

        local v5 = {}
        local v6 = {}

        for m, i5 in v2.stickyPostedCommentIds do
            if not v4[i5] then
                table.insert(v5, i5)
            else
                v6[i5] = true
            end
        end

        local v7 = {}

        for i6, i7 in v2.orderedCommentIds do
            if not v6[i7] then
                table.insert(v7, i7)
            end
        end

        local v8 = mergeCommentPage
        local v9 = {
            existingIds = v7,
            pageComments = a2.comments,
            filters = if a4 == nil then sessionFilters.getFilters(false) else a4,
            replace = a3,
        }
        local pendingSubmission = v2.pendingSubmission
        v9.pendingSentinel = if pendingSubmission ~= nil then
            pendingSentinel(pendingSubmission.clientRequestId)
        else
            nil
        v9.stickyPostedCommentIds = v5
        v9.pinnedCommentId = v2.pinnedCommentId
        v9.visibleIdsBeforeReconciliation = v3
        v9.hasMore = a2.hasMore
        v8 = v8(v9)
        local set = v1.set
        local v10 = {orderedCommentIds = v8.orderedCommentIds}
        local channelId = a2.channelId or v2.channelId
        v10.channelId = channelId
        v10.nextCursor = a2.nextCursor
        v10.hasMore = a2.hasMore
        local Success = if not a3 then v2.initialLoadStatus else LoadStatus.Success
        v10.initialLoadStatus = Success
        local Idle = if not a3 then LoadStatus.Success else LoadStatus.Idle
        v10.loadMoreStatus = Idle
        v10.pendingSubmission = v2.pendingSubmission
        v10.stickyPostedCommentIds = v5
        v10.pinnedCommentId = v2.pinnedCommentId
        v10.submissionError = v2.submissionError

        set(v10)

        return v8
    end

    local function dropId(a1, a2) -- Line: 326; types: a1: table, a2: string
        local v1 = {}

        for i, j in a1 do
            if j ~= a2 then
                table.insert(v1, j)
            end
        end

        return v1
    end

    local function replaceId(a1, a2, a3) -- Line: 437; types: a1: table, a2: string, a3: string
        local v1
        local v2 = {}
        local v3 = false
        local v4 = {}
        local v5 = nil
        local v6 = nil
        local v7, v8 = a3, a2

        for i, j in a1, v5, v6 do
            v1 = if j ~= v8 then j else v7

            if not v4[v1] then
                table.insert(v2, v1)

                v4[v1] = true

                if j == v8 then
                    v3 = true
                end
            end
        end

        if not v3 and not v4[v7] then
            table.insert(v2, 1, v7)
        end

        return v2
    end

    local function moveToFront(a1, a2) -- Line: 457; types: a1: table, a2: string
        local v1 = {a2}

        for i, j in a1 do
            if j ~= a2 then
                table.insert(v1, j)
            end
        end

        return v1
    end

    return {
        getState = function(a1) -- Line: 121; upvalues: u10 (val), defaultState (upval), u17 (val); types: a1: string
            return function(a1_2) -- Line: 122; upvalues: u10 (upval), a1 (val), defaultState (upval), u17 (upval)
                if (u10(a1_2)) ~= a1 then
                    return (defaultState())
                end

                return u17.get(a1_2)
            end
        end,
        selectFeed = function(a1, a2)
            -- Line: 140
            -- upvalues: u19 (ref), u10 (val), u18 (ref), u17 (val), defaultState (upval), u11 (val)
            -- upvalues: sessionFilters (val)
            -- types: a1: string, a2: number
            assert(not u19, "Comment collection store is disposed")

            if u10(false) == a1 and u18 == a2 then
                return
            end

            u17.set((defaultState()))

            u18 = a2
            u11(a1)
            sessionFilters.reset()
        end,
        clear = function()
            -- Line: 130
            -- upvalues: u19 (ref), u17 (val), defaultState (upval), u18 (ref), u11 (val), sessionFilters (val)
            if u19 then
                return
            end

            u17.set((defaultState()))

            u18 = nil
            u11(nil)
            sessionFilters.reset()
        end,
        dispose = function()
            -- Line: 151
            -- upvalues: u19 (ref), u17 (val), defaultState (upval), u18 (ref), u11 (val), sessionFilters (val)
            if u19 then
                return
            end

            if not u19 then
                u17.set((defaultState()))

                u18 = nil
                u11(nil)
                sessionFilters.reset()
            end

            u19 = true
        end,
        beginListSession = function(a1)
            -- Line: 232
            -- upvalues: u19 (ref), u10 (val), u17 (val), defaultState (upval)
            -- types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            u17.set((defaultState(v1.pendingSubmission, v1.stickyPostedCommentIds)))
        end,
        resetListSession = function(a1)
            -- Line: 238
            -- upvalues: u19 (ref), u10 (val), u17 (val), specialOrderedIds (upval), LoadStatus (upval)
            -- types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            u17.set({
                hasMore = false,
                orderedCommentIds = specialOrderedIds(v1.pendingSubmission, v1.stickyPostedCommentIds),
                initialLoadStatus = LoadStatus.Idle,
                loadMoreStatus = LoadStatus.Idle,
                pendingSubmission = v1.pendingSubmission,
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
                submissionError = v1.submissionError,
            })
        end,
        beginInitialLoad = function(a1) -- Line: 256; upvalues: u19 (ref), u10 (val), u17 (val), LoadStatus (upval); types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            u17.set({
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = LoadStatus.Loading,
                loadMoreStatus = v1.loadMoreStatus,
                pendingSubmission = v1.pendingSubmission,
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
                submissionError = v1.submissionError,
            })
        end,
        completeInitialLoad = function(a1, a2, a3) -- Line: 274; upvalues: applyMerge (val); types: a1: string
            return (applyMerge(a1, a2, true, a3))
        end,
        beginLoadMore = function(a1) -- Line: 282; upvalues: u19 (ref), u10 (val), u17 (val), LoadStatus (upval); types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            u17.set({
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = v1.initialLoadStatus,
                loadMoreStatus = LoadStatus.Loading,
                errorCode = v1.errorCode,
                pendingSubmission = v1.pendingSubmission,
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
                submissionError = v1.submissionError,
            })
        end,
        completeLoadMore = function(a1, a2, a3) -- Line: 300; upvalues: applyMerge (val); types: a1: string
            return (applyMerge(a1, a2, false, a3))
        end,
        failLoad = function(a1, a2, a3)
            -- Line: 308
            -- upvalues: u19 (ref), u10 (val), u17 (val), LoadStatus (upval)
            -- types: a1: string, a2: string, a3: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            local set = u17.set
            local v2 = {
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
            }
            local Failed = if a2 ~= "initial" then v1.initialLoadStatus else LoadStatus.Failed
            v2.initialLoadStatus = Failed
            local Failed_2 = if a2 ~= "more" then v1.loadMoreStatus else LoadStatus.Failed
            v2.loadMoreStatus = Failed_2
            v2.errorCode = a3
            v2.pendingSubmission = v1.pendingSubmission
            v2.stickyPostedCommentIds = v1.stickyPostedCommentIds
            v2.pinnedCommentId = v1.pinnedCommentId
            v2.submissionError = v1.submissionError

            set(v2)
        end,
        beginPendingSubmission = function(a1, a2)
            -- Line: 336
            -- upvalues: u19 (ref), u10 (val), u17 (val), HttpService (upval), pendingSentinel (upval)
            -- types: a1: string, a2: string
            local v1
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v2 = u17
            local v3 = v2.get(false)
            local pendingSubmission = v3.pendingSubmission

            if pendingSubmission ~= nil and pendingSubmission.text == a2 then
                if v3.submissionError ~= nil then
                    v2.set({
                        orderedCommentIds = v3.orderedCommentIds,
                        channelId = v3.channelId,
                        nextCursor = v3.nextCursor,
                        hasMore = v3.hasMore,
                        initialLoadStatus = v3.initialLoadStatus,
                        loadMoreStatus = v3.loadMoreStatus,
                        errorCode = v3.errorCode,
                        pendingSubmission = pendingSubmission,
                        stickyPostedCommentIds = v3.stickyPostedCommentIds,
                        pinnedCommentId = v3.pinnedCommentId,
                    })
                end

                return pendingSubmission.clientRequestId
            end

            local v4 = HttpService:GenerateGUID(false)
            local v5 = pendingSentinel(v4)

            if pendingSubmission == nil then
                v1 = table.clone(v3.orderedCommentIds)
            else
                local orderedCommentIds = v3.orderedCommentIds
                local v6 = pendingSentinel(pendingSubmission.clientRequestId)

                for i, j in orderedCommentIds do
                    if j ~= v6 then
                        table.insert(
                            {},
                            j
                        )
                    end
                end
            end

            table.insert(v1, 1, v5)

            v2.set({
                orderedCommentIds = v1,
                channelId = v3.channelId,
                nextCursor = v3.nextCursor,
                hasMore = v3.hasMore,
                initialLoadStatus = v3.initialLoadStatus,
                loadMoreStatus = v3.loadMoreStatus,
                errorCode = v3.errorCode,
                pendingSubmission = {status = "Sending", clientRequestId = v4, text = a2},
                stickyPostedCommentIds = v3.stickyPostedCommentIds,
                pinnedCommentId = v3.pinnedCommentId,
            })

            return v4
        end,
        markPendingSending = function(a1) -- Line: 385; upvalues: u19 (ref), u10 (val), u17 (val); types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            local pendingSubmission = v1.pendingSubmission

            if pendingSubmission == nil then
                return
            end

            u17.set({
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = v1.initialLoadStatus,
                loadMoreStatus = v1.loadMoreStatus,
                errorCode = v1.errorCode,
                pendingSubmission = {
                    status = "Sending",
                    clientRequestId = pendingSubmission.clientRequestId,
                    text = pendingSubmission.text,
                },
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
                submissionError = v1.submissionError,
            })
        end,
        markPendingOutcomeUnknown = function(a1) -- Line: 411; upvalues: u19 (ref), u10 (val), u17 (val); types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            local pendingSubmission = v1.pendingSubmission

            if pendingSubmission == nil then
                return
            end

            u17.set({
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = v1.initialLoadStatus,
                loadMoreStatus = v1.loadMoreStatus,
                errorCode = v1.errorCode,
                pendingSubmission = {
                    status = "OutcomeUnknown",
                    clientRequestId = pendingSubmission.clientRequestId,
                    text = pendingSubmission.text,
                },
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
                submissionError = v1.submissionError,
            })
        end,
        resolvePendingSubmission = function(a1, a2)
            -- Line: 467
            -- upvalues: u19 (ref), u10 (val), u17 (val), pendingSentinel (upval), replaceId (val)
            -- types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            local pendingSubmission = v1.pendingSubmission

            if pendingSubmission == nil then
                return
            end

            local v2 = pendingSentinel(pendingSubmission.clientRequestId)
            local set = u17.set
            local v3 = {
                orderedCommentIds = replaceId(v1.orderedCommentIds, v2, a2.commentId),
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = v1.initialLoadStatus,
                loadMoreStatus = v1.loadMoreStatus,
                errorCode = v1.errorCode,
            }
            local stickyPostedCommentIds = v1.stickyPostedCommentIds
            local commentId = a2.commentId
            local v4 = {commentId}

            for i, j in stickyPostedCommentIds do
                if j ~= commentId then
                    table.insert(v4, j)
                end
            end

            v3.stickyPostedCommentIds = v4
            v3.pinnedCommentId = v1.pinnedCommentId

            set(v3)
        end,
        rejectPendingSubmission = function(a1, a2)
            -- Line: 490
            -- upvalues: u19 (ref), u10 (val), u17 (val), pendingSentinel (upval)
            -- types: a1: string, a2: string?
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17
            local v2 = v1.get(false)
            local pendingSubmission = v2.pendingSubmission

            if pendingSubmission == nil then
                return
            end

            local v3 = if a2 == nil then nil else {errorCode = a2, text = pendingSubmission.text}
            local set = v1.set
            local v4 = {}
            local orderedCommentIds = v2.orderedCommentIds
            local v5 = pendingSentinel(pendingSubmission.clientRequestId)
            local v6 = {}

            for i, j in orderedCommentIds do
                if j ~= v5 then
                    table.insert(v6, j)
                end
            end

            v4.orderedCommentIds = v6
            v4.channelId = v2.channelId
            v4.nextCursor = v2.nextCursor
            v4.hasMore = v2.hasMore
            v4.initialLoadStatus = v2.initialLoadStatus
            v4.loadMoreStatus = v2.loadMoreStatus
            v4.errorCode = v2.errorCode
            v4.stickyPostedCommentIds = v2.stickyPostedCommentIds
            v4.pinnedCommentId = v2.pinnedCommentId
            v4.submissionError = v3

            set(v4)
        end,
        clearSubmissionError = function(a1) -- Line: 518; upvalues: u19 (ref), u10 (val), u17 (val); types: a1: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)

            if v1.submissionError == nil then
                return
            end

            u17.set({
                orderedCommentIds = v1.orderedCommentIds,
                channelId = v1.channelId,
                nextCursor = v1.nextCursor,
                hasMore = v1.hasMore,
                initialLoadStatus = v1.initialLoadStatus,
                loadMoreStatus = v1.loadMoreStatus,
                errorCode = v1.errorCode,
                pendingSubmission = v1.pendingSubmission,
                stickyPostedCommentIds = v1.stickyPostedCommentIds,
                pinnedCommentId = v1.pinnedCommentId,
            })
        end,
        getPendingSubmission = function(a1) -- Line: 539; upvalues: u10 (val), u17 (val); types: a1: string
            if u10(false) ~= a1 then
                return nil
            end

            return u17.get(false).pendingSubmission
        end,
        removeCommentId = function(a1, a2) -- Line: 546; upvalues: u19 (ref), u10 (val), u17 (val); types: a1: string, a2: string
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17.get(false)
            local set = u17.set
            local v2 = {}
            local v3 = {}

            for i, j in v1.orderedCommentIds do
                if j ~= a2 then
                    table.insert(v3, j)
                end
            end

            v2.orderedCommentIds = v3
            v2.channelId = v1.channelId
            v2.nextCursor = v1.nextCursor
            v2.hasMore = v1.hasMore
            v2.initialLoadStatus = v1.initialLoadStatus
            v2.loadMoreStatus = v1.loadMoreStatus
            v2.errorCode = v1.errorCode
            v2.pendingSubmission = v1.pendingSubmission
            v3 = {}

            for k, n in v1.stickyPostedCommentIds do
                if n ~= a2 then
                    table.insert(v3, n)
                end
            end

            v2.stickyPostedCommentIds = v3
            v2.pinnedCommentId = if v1.pinnedCommentId ~= a2 then v1.pinnedCommentId else nil
            v2.submissionError = v1.submissionError

            set(v2)
        end,
        removeCommentIdsByAuthor = function(a1, a2, a3)
            -- Line: 564
            -- upvalues: u19 (ref), u10 (val), u17 (val)
            -- types: a1: string, a2: string, a3: function
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v1 = u17
            local v2 = v1.get(false)
            local v3 = {}

            for i, j in v2.orderedCommentIds do
                if a3(j) ~= a2 then
                    table.insert(v3, j)
                end
            end

            local v4 = {}

            for k, n in v2.stickyPostedCommentIds do
                if a3(n) ~= a2 then
                    table.insert(v4, n)
                end
            end

            local set = v1.set
            local v5 = {
                orderedCommentIds = v3,
                channelId = v2.channelId,
                nextCursor = v2.nextCursor,
                hasMore = v2.hasMore,
                initialLoadStatus = v2.initialLoadStatus,
                loadMoreStatus = v2.loadMoreStatus,
                errorCode = v2.errorCode,
                pendingSubmission = v2.pendingSubmission,
                stickyPostedCommentIds = v4,
            }
            v5.pinnedCommentId = if v2.pinnedCommentId == nil then
                v2.pinnedCommentId
            else
                if a3(v2.pinnedCommentId) ~= a2 then v2.pinnedCommentId else nil
            v5.submissionError = v2.submissionError

            set(v5)
        end,
        setPinnedComment = function(a1, a2)
            -- Line: 602
            -- upvalues: u19 (ref), u10 (val), u17 (val), LoadStatus (upval), pendingSentinel (upval)
            -- types: a1: string, a2: string
            local v1
            assert(not u19, "Comment collection store is disposed")
            assert(u10(false) == a1, "Comment feed must be selected before mutation")

            local v2 = u17
            local v3 = v2.get(false)
            local orderedCommentIds = v3.orderedCommentIds

            if v3.initialLoadStatus ~= LoadStatus.Success then
                v1 = a2
            else
                local v4 = {}
                local pendingSubmission = v3.pendingSubmission
                local v5 = if pendingSubmission ~= nil then
                    pendingSentinel(pendingSubmission.clientRequestId)
                else
                    nil

                if v5 ~= nil then
                    v4[v5] = true
                end

                for i, j in v3.stickyPostedCommentIds do
                    v4[j] = true
                end

                orderedCommentIds = {}
                local v6 = false
                local v7 = nil
                local v8 = nil
                v1 = a2

                for k, n in v3.orderedCommentIds, v7, v8 do
                    if not v6 and not v4[n] then
                        table.insert(orderedCommentIds, v1)

                        v6 = true
                    end

                    if n ~= v1 then
                        table.insert(orderedCommentIds, n)
                    end
                end

                if not v6 then
                    table.insert(orderedCommentIds, v1)
                end
            end

            v2.set({
                orderedCommentIds = orderedCommentIds,
                channelId = v3.channelId,
                nextCursor = v3.nextCursor,
                hasMore = v3.hasMore,
                initialLoadStatus = v3.initialLoadStatus,
                loadMoreStatus = v3.loadMoreStatus,
                errorCode = v3.errorCode,
                pendingSubmission = v3.pendingSubmission,
                stickyPostedCommentIds = v3.stickyPostedCommentIds,
                pinnedCommentId = v1,
                submissionError = v3.submissionError,
            })
        end,
    }
end