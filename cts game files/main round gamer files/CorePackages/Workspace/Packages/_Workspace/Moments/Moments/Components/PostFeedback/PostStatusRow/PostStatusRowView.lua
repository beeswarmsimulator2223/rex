-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusRow.PostStatusRowView
-- Decompile time: 2.86 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Progress = Foundation.Progress
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize

return function(a1)
    -- Line: 34
    -- upvalues: React (val), View (val), Progress (val), ProgressShape (val), ProgressSize (val), Icon (val)
    -- upvalues: BuilderIcons (val), IconSize (val), Text (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y padding-large radius-medium bg-shift-300",
        testId = "moments-post-status-row",
        LayoutOrder = a1.LayoutOrder,
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    local v4 = if a1.variant ~= "posting" then
        React.createElement(
            Icon,
            {
                testId = "moments-post-status-row-warning",
                name = BuilderIcons.Icon.TriangleExclamation,
                size = IconSize.XLarge,
            }
        )
    else
        React.createElement(
            Progress,
            {
                testId = "moments-post-status-row-progress",
                shape = ProgressShape.Circle,
                size = ProgressSize.Medium,
                value = a1.progress,
            }
        )
    v3.Indicator = v4
    v2.Media = createElement_2(
        View,
        {LayoutOrder = 1, tag = "row align-x-center align-y-center size-1000-1000"},
        v3
    )
    v2.Text = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col align-x-left align-y-center grow gap-xsmall auto-y"},
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                    Text = a1.title,
                }
            ),
            Body = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                    Text = a1.body,
                }
            ),
        }
    )

    return createElement(View, v1, v2)
end