-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentCollectionStore.mergeCommentPage
-- Decompile time: 3.77 ms

require(script.Parent.CommentCollectionTypes)

local u5 = {sessionHiddenCommentIds = {}, recentlyBlockedAuthorIds = {}}

return function(a1) -- Line: 24; upvalues: u5 (val); types: a1: table
    local userId
    local filters = a1.filters or u5
    local stickyPostedCommentIds = a1.stickyPostedCommentIds or {}
    local visibleIdsBeforeReconciliation = a1.visibleIdsBeforeReconciliation or {}
    local v1 = {}
    local v2 = {}

    if a1.pendingSentinel ~= nil then
        table.insert(v2, a1.pendingSentinel)

        v1[a1.pendingSentinel] = true
    end

    for i, j in stickyPostedCommentIds do
        if not v1[j] then
            table.insert(v2, j)

            v1[j] = true
        end
    end

    local pinnedCommentId = a1.pinnedCommentId

    if pinnedCommentId ~= nil
        and not v1[pinnedCommentId]
        and filters.sessionHiddenCommentIds[pinnedCommentId] ~= true then
        table.insert(v2, pinnedCommentId)

        v1[pinnedCommentId] = true
    end

    if not a1.replace then
        for k, n in a1.existingIds do
            if not v1[n] then
                table.insert(v2, n)

                v1[n] = true
            end
        end
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for m, i5 in a1.pageComments, v4, v5 do
        if i5.status == "Active"
            and not v1[i5.commentId]
            and filters.sessionHiddenCommentIds[i5.commentId] ~= true then
            userId = if i5.author == nil then nil else i5.author.userId

            if userId == nil or filters.recentlyBlockedAuthorIds[userId] ~= true then
                table.insert(v2, i5.commentId)

                v1[i5.commentId] = true

                if not visibleIdsBeforeReconciliation[i5.commentId] then
                    table.insert(v3, i5.commentId)
                end
            end
        end
    end

    local v6 = {orderedCommentIds = v2, addedIds = v3, visibleCount = #v3}
    v4 = false

    if a1.hasMore == true then
        v4 = #v3 == 0
    end

    v6.shouldContinuePaging = v4

    return v6
end