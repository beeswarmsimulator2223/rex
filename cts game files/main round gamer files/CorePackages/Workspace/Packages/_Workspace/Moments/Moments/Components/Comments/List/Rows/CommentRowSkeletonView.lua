-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRowSkeletonView
-- Decompile time: 15.51 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagMomentsCommentRowRedesign = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local FFlagMomentsCommentRowTrailingReaction = require(Moments.Flags.FFlagMomentsCommentRowTrailingReaction)
local getLineHeights = require(script.Parent.getLineHeights)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), getLineHeights (val), FFlagMomentsCommentRowRedesign (val), React (val), View (val)
    -- upvalues: Skeleton (val), Radius (val), FFlagMomentsCommentRowTrailingReaction (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local Size_300 = v3.Size.Size_300
    local v4 = getLineHeights(if not FFlagMomentsCommentRowRedesign then v3.Typography.TitleSmall else v3.Typography.TitleMedium)
    local Size_800 = if not FFlagMomentsCommentRowRedesign then
        v3.Size.Size_700
    else
        v3.Size.Size_800
    local v5, v6 = getLineHeights(v3.Typography.BodyMedium)
    local v7 = {}
    local v8 = nil
    local v9 = nil
    local v10 = a1

    for i, j in a1.bodyLineWidths, v8, v9 do
        v1 = ("Line%*"):format(i)
        v7[v1] = (React.createElement(
            View,
            {
                tag = "row align-y-center",
                LayoutOrder = i,
                Size = UDim2.new(1, 0, 0, if i ~= 1 then v6 else v5),
            },
            {
                Bar = React.createElement(
                    Skeleton,
                    {
                        Size = UDim2.new(j, 0, 0, Size_300),
                        radius = Radius.Medium,
                        testId = ("%*--body-line-%*"):format(v10.testId, i),
                    }
                ),
            }
        ))
    end

    local createElement = React.createElement
    v9 = {LayoutOrder = v10.LayoutOrder}
    v9.tag = {
        ["row gap-medium size-full-0 auto-y padding-top-small"] = true,
        ["padding-bottom-small"] = FFlagMomentsCommentRowRedesign,
    }
    v9.testId = v10.testId
    local v11 = {
        Avatar = React.createElement(
            Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.fromOffset(Size_800, Size_800),
                radius = Radius.Circle,
                testId = ("%*--avatar"):format(v10.testId),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v12 = {
        MainContent = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = {
                    ["col size-full-0 auto-y"] = true,
                    ["gap-xxsmall"] = FFlagMomentsCommentRowRedesign,
                    ["gap-xsmall"] = not FFlagMomentsCommentRowRedesign,
                },
            },
            {
                Header = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "row align-y-center gap-medium",
                        Size = UDim2.new(1, 0, 0, v4),
                    },
                    {
                        Author = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 1,
                                Size = UDim2.fromOffset(v10.authorWidth, Size_300),
                                radius = Radius.Medium,
                                testId = ("%*--author"):format(v10.testId),
                            }
                        ),
                        Timestamp = if not FFlagMomentsCommentRowRedesign then
                            React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromOffset(v10.timestampWidth, Size_300),
                                    radius = Radius.Medium,
                                    testId = ("%*--timestamp"):format(v10.testId),
                                }
                            )
                        else
                            nil,
                    }
                ),
                Body = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "col size-full-0 auto-y"},
                    v7
                ),
            }
        ),
    }
    v12.Reaction = if not FFlagMomentsCommentRowRedesign then
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-y-center gap-xsmall auto-xy padding-bottom-small",
                testId = ("%*--reaction"):format(v10.testId),
            },
            {
                Icon = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.fromOffset(v3.Size.Size_500, v3.Size.Size_500),
                        radius = Radius.Circle,
                    }
                ),
                Count = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 2,
                        Size = UDim2.fromOffset(v3.Size.Size_400, Size_300),
                        radius = Radius.Medium,
                    }
                ),
            }
        )
    else
        nil

    if not FFlagMomentsCommentRowRedesign then
        v2 = nil
    else
        v2 = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-y-center gap-small",
                Size = UDim2.new(1, 0, 0, v3.Size.Size_600),
                testId = ("%*--footer"):format(v10.testId),
            },
            {
                Timestamp = React.createElement(
                    View,
                    {LayoutOrder = 1, tag = "row align-y-center fill auto-y"},
                    {
                        Bar = React.createElement(
                            Skeleton,
                            {
                                Size = UDim2.fromOffset(v10.timestampWidth, Size_300),
                                radius = Radius.Medium,
                                testId = ("%*--timestamp"):format(v10.testId),
                            }
                        ),
                    }
                ),
                Reaction = if not FFlagMomentsCommentRowTrailingReaction then
                    React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = "row align-y-center gap-xsmall auto-xy padding-right-small",
                            testId = ("%*--reaction"):format(v10.testId),
                        },
                        {
                            Icon = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromOffset(v3.Size.Size_400, v3.Size.Size_400),
                                    radius = Radius.Circle,
                                }
                            ),
                            Count = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromOffset(v3.Size.Size_400, Size_300),
                                    radius = Radius.Medium,
                                    testId = ("%*--reaction-count"):format(v10.testId),
                                }
                            ),
                        }
                    )
                else
                    nil,
            }
        )
    end

    v12.Footer = v2
    v11.TextColumn = createElement_3(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["col fill auto-y"] = true,
                ["gap-xsmall"] = FFlagMomentsCommentRowRedesign,
                ["gap-small"] = not FFlagMomentsCommentRowRedesign,
            },
        },
        v12
    )
    v11.Trailing = if not FFlagMomentsCommentRowTrailingReaction then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = "col align-x-right align-y-center self-stretch auto-x"},
            {
                Reaction = React.createElement(
                    View,
                    {
                        tag = "row align-y-center gap-xsmall auto-xy",
                        padding = {
                            right = UDim.new(0, (v3.Size.Size_600 - v3.Size.Size_400) / 2),
                        },
                        testId = ("%*--reaction"):format(v10.testId),
                    },
                    {
                        Icon = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 1,
                                Size = UDim2.fromOffset(v3.Size.Size_400, v3.Size.Size_400),
                                radius = Radius.Circle,
                            }
                        ),
                        Count = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 2,
                                Size = UDim2.fromOffset(v3.Size.Size_400, Size_300),
                                radius = Radius.Medium,
                                testId = ("%*--reaction-count"):format(v10.testId),
                            }
                        ),
                    }
                ),
            }
        )

    return createElement(View, v9, v11)
end