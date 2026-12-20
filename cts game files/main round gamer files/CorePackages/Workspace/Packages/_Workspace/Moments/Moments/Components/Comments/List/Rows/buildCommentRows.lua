-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.buildCommentRows
-- Decompile time: 5.83 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local shallowEqual = require(Parent.Dash).shallowEqual
local CommentCollectionTypes = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)

require(script.Parent.CommentRowTypes)

local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)

local function reusePreviousRows(a1, a2) -- Line: 24; upvalues: shallowEqual (val); types: a1: table, a2: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v2[j.key] = j
    end

    local v3 = #a2 == #a1
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for k, n in a2, v4, v5 do
        v1 = v2[n.key]

        if v1 ~= nil and shallowEqual(v1, n) then
            v7[k] = v1
        end

        v3 = v3 and v7[k] == v6[k]
    end

    if v3 then
        return v6
    end

    return v7
end

return function(a1)
    -- Line: 50
    -- upvalues: CommentCollectionTypes (val), FFlagMomentsEngagementToasts (val), reusePreviousRows (val)
    -- types: a1: table
    local translatedText, v1, v2, v3, v4, v5
    local state = a1.state
    local resolveComment = a1.resolveComment
    local previousRows = a1.previousRows
    local expandedCommentIds = a1.expandedCommentIds
    local translation = a1.translation
    local v6 = table.create(#state.orderedCommentIds + (if state.pendingSubmission == nil then 0 else 1))
    local pendingSubmission = state.pendingSubmission

    if pendingSubmission ~= nil then
        table.insert(
            v6,
            {
                type = "pending",
                key = CommentCollectionTypes.pendingSentinel(pendingSubmission.clientRequestId),
                text = pendingSubmission.text,
                status = pendingSubmission.status,
            }
        )
    end

    local v7 = nil
    local v8 = nil

    for i, j in state.orderedCommentIds, v7, v8 do
        if not CommentCollectionTypes.isPendingSentinel(j) then
            v1 = resolveComment(j)
            v2 = not (v1 == nil) and v1.text or ""
            translatedText = if v1 == nil then nil else v1.translatedText
            v3 = nil

            if translation ~= nil and translatedText ~= nil then
                if translation.toggledCommentIds[j] == true == translation.showsTranslationByDefault then
                    v3 = "Original"
                else
                    v3 = "Translated"
                    v2 = translatedText
                end
            end

            v4 = {type = "comment", key = ("comment:%*"):format(j), commentId = j, text = v2}
            v4.createdAt = if v1 == nil then "" else v1.createdAt
            v5 = false

            if expandedCommentIds ~= nil then
                v5 = expandedCommentIds[j] == true
            end

            v4.isExpanded = v5
            v4.translationState = v3
            v4.isPinned = if not FFlagMomentsEngagementToasts then
                nil
            else
                if state.pinnedCommentId ~= j then nil else true

            table.insert(v6, v4)
        end
    end

    if previousRows ~= nil then
        return (reusePreviousRows(previousRows, v6))
    end

    return v6
end