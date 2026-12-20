-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.RecycledFeedView
-- Decompile time: 1.34 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)
local RecycledFeedRowContext = require(script.Parent.RecycledFeedRowContext)

require(script.Parent.useRecycledFeedViewModel)

return function(a1) -- Line: 12; upvalues: React (val), RecycledFeedRowContext (val), ViewRecycler (val)
    local createElement = React.createElement
    local v1 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v1.Size = Size
    v1.LayoutOrder = a1.LayoutOrder
    v1.ClipsDescendants = a1.clipsDescendants

    return createElement(
        "Frame",
        v1,
        {
            UIPadding = if not (0 < a1.horizontalPadding) then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, a1.horizontalPadding),
                        PaddingRight = UDim.new(0, a1.horizontalPadding),
                    }
                ),
            RowContext = React.createElement(
                RecycledFeedRowContext.Provider,
                {value = a1.rowContext},
                {
                    List = if not a1.layout then
                        nil
                    else
                        React.createElement(
                            ViewRecycler.VirtualList,
                            {
                                data = a1.data,
                                layout = a1.layout,
                                axis = ViewRecycler.Axis.Y,
                                itemType = a1.itemType,
                                overscan = a1.overscan,
                                listRef = a1.listRef,
                                scrollingFrameRef = a1.scrollingFrameRef,
                                scrollingFrameProps = a1.scrollingFrameProps,
                                onScrollOffsetChanged = a1.onScrollOffsetChanged,
                                onVisibleRangeChanged = a1.onVisibleRangeChanged,
                                onEndReached = a1.onEndReached,
                                endReachedThreshold = a1.endReachedThreshold,
                                tag = a1.tag,
                            }
                        ),
                }
            ),
        }
    )
end