-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsPanelBody.CommentsPanelBodyView
-- Decompile time: 5.37 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagMomentsCommentsRevealAfterMeasure = require(Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local CommentsListContainer = require(Moments.Components.Comments.List.CommentsList.CommentsListContainer)
local CommentsPanelStateView = require(script.Parent.Parent.CommentsPanelStateView)
local CommentsReadOnlyNoticeView = require(script.Parent.Parent.CommentsReadOnlyNoticeView)

require(script.Parent.Parent.getCommentsPanelState)

local ScrollingFrameCover = require(script.Parent.ScrollingFrameCover)

return function(a1)
    -- Line: 34
    -- upvalues: FFlagMomentsCommentsAttachSheetScroller (val), React (val), CommentsListContainer (val)
    -- upvalues: FFlagMomentsCommentsRevealAfterMeasure (val), CommentsPanelStateView (val), ScrollingFrameCover (val)
    -- upvalues: Foundation (val), CommentsReadOnlyNoticeView (val)
    -- types: a1: table
    local v1
    local feedItemId = a1.feedItemId
    local v2 = false

    if a1.contentState == "list" then
        v2 = feedItemId ~= nil
    end

    local v3 = a1.contentState == "loading"
    local v4 = FFlagMomentsCommentsAttachSheetScroller and v2
    local v5 = v2 and not v4
    local v6 = "Content"

    if not v2 then
        v1 = React.createElement(
            CommentsPanelStateView,
            {
                state = if a1.contentState ~= "list" then a1.contentState else "unavailable",
                isReadOnly = a1.isReadOnly,
                onRetry = if not a1.canRetryInitial then nil else a1.onRetryInitial,
            }
        )
    else
        v6 = ("List:%*:%*"):format(feedItemId, a1.sessionId)
        v1 = if not v4 or a1.scrollingFrame ~= nil then
            React.createElement(
                CommentsListContainer,
                {
                    feedItemId = feedItemId,
                    sessionId = a1.sessionId,
                    isReadOnly = a1.isReadOnly,
                    scrollingFrame = if not FFlagMomentsCommentsAttachSheetScroller then nil else a1.scrollingFrame,
                    onRevealed = if not FFlagMomentsCommentsRevealAfterMeasure then nil else a1.onListRevealed,
                    actionsFrame = a1.actionsFrame,
                }
            )
        else
            nil
    end

    local v7 = nil

    if not FFlagMomentsCommentsRevealAfterMeasure or not v4 or a1.isListRevealed then
        if FFlagMomentsCommentsRevealAfterMeasure and v2 and not a1.isListRevealed then
            v7 = React.createElement(
                Foundation.View,
                {
                    ZIndex = 2,
                    tag = "size-full bg-surface-100",
                    testId = "moments-comments-panel-reveal-placeholders",
                },
                {
                    Placeholders = React.createElement(
                        CommentsPanelStateView,
                        {state = "loading"}
                    ),
                }
            )
        end
    elseif a1.scrollingFrame ~= nil then
        v7 = React.createElement(
            ScrollingFrameCover,
            {
                testId = "moments-comments-panel-reveal-placeholders",
                scrollingFrame = a1.scrollingFrame,
                Visible = a1.revealPlaceholdersVisible,
            },
            {
                Inset = React.createElement(
                    Foundation.View,
                    {tag = "size-full padding-x-xlarge"},
                    {
                        Placeholders = React.createElement(
                            CommentsPanelStateView,
                            {state = "loading"}
                        ),
                    }
                ),
            }
        )
    end

    local createElement_6 = React.createElement
    local View_3 = Foundation.View
    local v8 = {
        testId = "moments-comments-panel-body",
        tag = {["col size-full"] = v5, ["col size-full-0 auto-y"] = not v5},
    }
    v8.sizeConstraint = if not v2 then
        {
            MinSize = a1.stateMinHeight:map(function(a1) -- Line: 106; types: a1: number
                return Vector2.new(0, a1)
            end),
        }
    else
        nil
    local v9 = {
        Content = React.createElement(
            Foundation.View,
            {
                LayoutOrder = 1,
                testId = "moments-comments-panel-content",
                tag = {
                    ["size-full"] = v5,
                    ["size-full-0"] = not v5,
                    ["auto-y"] = not v5 and not v3,
                    fill = not v2,
                },
            },
            {[v6] = v1, ["RevealPlaceholders"] = v7}
        ),
    }
    v9.ReadOnly = if not a1.isReadOnly or v2 then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 2, tag = "size-full-0 auto-y", testId = "moments-comments-panel-read-only"},
            {Notice = React.createElement(CommentsReadOnlyNoticeView)}
        )

    return createElement_6(View_3, v8, v9)
end