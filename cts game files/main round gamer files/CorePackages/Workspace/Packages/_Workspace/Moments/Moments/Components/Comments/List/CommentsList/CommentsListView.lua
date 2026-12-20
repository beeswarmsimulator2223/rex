-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.CommentsListView
-- Decompile time: 4.78 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)
local CommentsListItems = require(script.Parent.CommentsListItems)
local CommentsListRowContext = require(script.Parent.CommentsListRowContext)

require(script.Parent.Parent.Rows.CommentRowTypes)

local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)

local function AttachedCommentsListView(a1)
    -- Line: 44
    -- upvalues: React (val), CommentsListRowContext (val), ViewRecycler (val), CommentsListItems (val)
    -- types: a1: table
    return React.createElement(
        CommentsListRowContext.CommentsListRowContext.Provider,
        {value = a1.row},
        {
            List = React.createElement(
                ViewRecycler.VirtualList,
                {
                    overscan = 2,
                    endReachedThreshold = 240,
                    autoScrollThreshold = 33,
                    scrollingFrame = a1.scrollingFrame,
                    data = a1.data,
                    layout = a1.layout,
                    axis = ViewRecycler.Axis.Y,
                    itemType = CommentsListItems.getItemType,
                    onEndReached = a1.onEndReached,
                    onViewportChanged = a1.onViewportChanged,
                    onContentLengthChanged = a1.onContentLengthChanged,
                    onVisibleRangeChanged = a1.onVisibleRangeChanged,
                    onScrollOffsetChanged = a1.onScrollOffsetChanged,
                    onVisibleItemsPresented = a1.onVisibleItemsPresented,
                    autoScrollOnChange = ViewRecycler.AutoScrollPolicy.WhenAtStart,
                    scrollingFrameRef = a1.listScrollingFrameRef,
                    listRef = a1.listRef,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 70
    -- upvalues: FFlagMomentsCommentsAttachSheetScroller (val), React (val), AttachedCommentsListView (val)
    -- upvalues: Foundation (val), CommentsListRowContext (val), ViewRecycler (val), CommentsListItems (val)
    -- types: a1: table
    if FFlagMomentsCommentsAttachSheetScroller then
        return React.createElement(AttachedCommentsListView, a1)
    end

    local v1 = UDim.new(0, a1.rowBleed * -2)

    return React.createElement(
        Foundation.View,
        {
            testId = "moments-comments-list",
            Size = UDim2.fromScale(1, 1),
            padding = {left = v1, right = v1},
        },
        {
            Rows = React.createElement(
                CommentsListRowContext.CommentsListRowContext.Provider,
                {value = a1.row},
                {
                    List = React.createElement(
                        ViewRecycler.VirtualList,
                        {
                            overscan = 2,
                            endReachedThreshold = 240,
                            autoScrollThreshold = 33,
                            data = a1.data,
                            layout = a1.layout,
                            axis = ViewRecycler.Axis.Y,
                            itemType = CommentsListItems.getItemType,
                            onEndReached = a1.onEndReached,
                            onViewportChanged = a1.onViewportChanged,
                            onContentLengthChanged = a1.onContentLengthChanged,
                            onVisibleRangeChanged = a1.onVisibleRangeChanged,
                            onScrollOffsetChanged = a1.onScrollOffsetChanged,
                            autoScrollOnChange = ViewRecycler.AutoScrollPolicy.WhenAtStart,
                            scrollingFrameRef = a1.listScrollingFrameRef,
                            listRef = a1.listRef,
                            scrollingFrameProps = {
                                Name = "MomentsCommentsListScrollingFrame",
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                ScrollBarThickness = 0,
                                Selectable = false,
                                ScrollingEnabled = a1.isScrollingEnabled,
                            },
                        }
                    ),
                }
            ),
        }
    )
end