-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.CommentsListItems
-- Decompile time: 10.21 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local CommentsListFooterView = require(script.Parent.Parent.CommentsListFooterView)
local CommentsListRowContext = require(script.Parent.CommentsListRowContext)
local CommentRowContainer = require(script.Parent.Parent.Rows.CommentRow.CommentRowContainer)

require(script.Parent.Parent.Rows.CommentRowTypes)

local CommentsReadOnlyNoticeView = require(Moments.Components.Comments.Panel.CommentsReadOnlyNoticeView)
local PendingCommentRowView = require(script.Parent.Parent.Rows.PendingCommentRowView)

require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)

local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local useCommentsListRow = CommentsListRowContext.useCommentsListRow
local u73 = if not FFlagMomentsCommentsAttachSheetScroller then
    "size-full-0 auto-y padding-x-small"
else
    "size-full-0 auto-y padding-x-medium"
local u76 = if not FFlagMomentsCommentsAttachSheetScroller then
    "size-full-0 auto-y padding-x-large"
else
    "size-full-0 auto-y padding-x-xlarge"
local v1 = {readiness = ViewRecycler.RecyclableViewReadiness.ReadyOnCommit}
local u123 = table.freeze({
    comment = ViewRecycler.createRecyclableView(
        function(a1)
            -- Line: 48
            -- upvalues: SignalsReact (val), useCommentsListRow (val), React (val), Foundation (val), u73 (val)
            -- upvalues: CommentRowContainer (val), FFlagMomentsEngagementToasts (val)
            local v1 = SignalsReact.useSignalState(a1.itemSignal)
            local v2 = useCommentsListRow()

            if v1.type ~= "comment" then
                return nil
            end

            return React.createElement(
                Foundation.View,
                {tag = u73},
                {
                    Row = React.createElement(
                        CommentRowContainer,
                        {
                            feedItemId = v2.feedItemId,
                            commentId = v1.commentId,
                            text = v1.text,
                            createdAt = v1.createdAt,
                            viewerUsername = v2.viewerUsername,
                            thumbsUpEmoteId = v2.thumbsUpEmoteId,
                            creatorEnabled = v2.creatorEnabled,
                            viewerCanWrite = v2.viewerCanWrite,
                            scrollingFrameRef = v2.scrollingFrameRef,
                            avatarBackgroundStyle = v2.avatarBackgroundStyle,
                            onToggleReaction = v2.onToggleReaction,
                            onAddReaction = v2.onAddReaction,
                            onReportComment = v2.onReportComment,
                            onBlockCommentAuthor = v2.onBlockCommentAuthor,
                            onDeleteComment = v2.onDeleteComment,
                            isExpanded = v1.isExpanded,
                            onToggleExpanded = v2.onToggleCommentExpanded,
                            translationState = v1.translationState,
                            onToggleTranslation = v2.onToggleCommentTranslation,
                            isPinned = if not FFlagMomentsEngagementToasts then nil else v1.isPinned,
                        }
                    ),
                }
            )
        end,
        v1
    ),
    pending = ViewRecycler.createRecyclableView(
        function(a1)
            -- Line: 82
            -- upvalues: SignalsReact (val), useCommentsListRow (val), React (val), Foundation (val), u73 (val)
            -- upvalues: PendingCommentRowView (val)
            local v1 = SignalsReact.useSignalState(a1.itemSignal)
            local v2 = useCommentsListRow()

            if v1.type ~= "pending" then
                return nil
            end

            local v3 = v1.status == "OutcomeUnknown"

            return React.createElement(
                Foundation.View,
                {tag = u73},
                {
                    Row = React.createElement(
                        PendingCommentRowView,
                        {
                            rowKey = v1.key,
                            text = v1.text,
                            viewerUsername = v2.viewerUsername,
                            avatarBackgroundStyle = v2.avatarBackgroundStyle,
                            status = v1.status,
                            onRetry = if not v3 then nil else v2.onRetryPendingSubmission,
                            onEdit = if not v3 then nil else v2.onEditPendingSubmission,
                        }
                    ),
                }
            )
        end,
        v1
    ),
    loadMore = ViewRecycler.createRecyclableView(function(a1)
        -- Line: 104
        -- upvalues: SignalsReact (val), useCommentsListRow (val), React (val), Foundation (val), u76 (val)
        -- upvalues: CommentsListFooterView (val)
        local v1 = SignalsReact.useSignalState(a1.itemSignal)
        local v2 = useCommentsListRow()

        if v1.type ~= "loadMore" then
            return nil
        end

        return React.createElement(
            Foundation.View,
            {tag = u76},
            {
                Footer = React.createElement(
                    CommentsListFooterView,
                    {status = v1.status, onRetry = v2.onRetryLoadMore}
                ),
            }
        )
    end),
    readOnlyNotice = ViewRecycler.createRecyclableView(function(a1)
        -- Line: 120
        -- upvalues: React (val), Foundation (val), u76 (val), CommentsReadOnlyNoticeView (val)
        return React.createElement(
            Foundation.View,
            {tag = u76},
            {Notice = React.createElement(CommentsReadOnlyNoticeView)}
        )
    end),
})
local u126 = {}
local u127 = {type = "readOnlyNotice", key = "footer:read-only-notice"}

table.freeze(u127)

return table.freeze({
    getItemType = function(a1, a2) -- Line: 135; upvalues: u123 (val); types: a2: number
        local v1 = u123[a1.type]
        local v2 = ("CommentsListItems: unknown item type \"%*\""):format((tostring(a1.type)))

        assert(v1 ~= nil, v2)

        return v1
    end,
    getItemKey = function(a1, a2) -- Line: 141; types: a2: number
        return a1.key
    end,
    loadMore = function(a1) -- Line: 153; upvalues: u126 (val)
        local v1 = u126[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = {type = "loadMore", key = "footer:load-more", status = a1}
        table.freeze(v2)

        u126[a1] = v2

        return v2
    end,
    readOnlyNotice = function() -- Line: 168; upvalues: u127 (val)
        return u127
    end,
})