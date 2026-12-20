-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsListSkeletonView
-- Decompile time: 2.55 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CommentRowSkeletonView = require(script.Parent.Rows.CommentRowSkeletonView)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getRowShapes(a1) -- Line: 25
    local Size = a1.Size
    return {
        {
            authorWidth = Size.Size_2400,
            timestampWidth = Size.Size_500,
            bodyLineWidths = {1, 0.62},
        },
        {
            authorWidth = Size.Size_1600,
            timestampWidth = Size.Size_600,
            bodyLineWidths = {0.45},
        },
        {
            authorWidth = Size.Size_2800,
            timestampWidth = Size.Size_500,
            bodyLineWidths = {0.96, 1, 0.38},
        },
        {
            authorWidth = Size.Size_2000,
            timestampWidth = Size.Size_700,
            bodyLineWidths = {0.8},
        },
        {
            authorWidth = Size.Size_2600,
            timestampWidth = Size.Size_500,
            bodyLineWidths = {1, 0.5},
        },
        {
            authorWidth = Size.Size_1800,
            timestampWidth = Size.Size_600,
            bodyLineWidths = {0.3},
        },
        {
            authorWidth = Size.Size_2200,
            timestampWidth = Size.Size_500,
            bodyLineWidths = {0.97, 0.72},
        },
        {
            authorWidth = Size.Size_3000,
            timestampWidth = Size.Size_600,
            bodyLineWidths = {0.55},
        },
    }
end

return function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), getRowShapes (val), React (val), CommentRowSkeletonView (val), View (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in getRowShapes((useTokens())) do
        v1 = ("Row%*"):format(i)
        v2[v1] = (React.createElement(
            CommentRowSkeletonView,
            {
                LayoutOrder = i,
                authorWidth = j.authorWidth,
                timestampWidth = j.timestampWidth,
                bodyLineWidths = j.bodyLineWidths,
                testId = ("%*--row-%*"):format(a1.testId, i),
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col size-full clip", LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        v2
    )
end