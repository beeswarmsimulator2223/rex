-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Overview.InstantStatCard
-- Decompile time: 3.01 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), React (val), View (val), Text (val), Icon (val), IconSize (val), Skeleton (val)
    -- upvalues: Radius (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "InstantStatCard"
    local createElement = React.createElement
    local v3 = {tag = "col gap-none size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v2}
    local v4 = {
        Label = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end content-default",
                Text = a1.label,
                testId = ("%*-label"):format(v2),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        Icon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                tag = "content-emphasis",
                name = a1.icon,
                size = IconSize.Large,
                testId = ("%*-icon"):format(v2),
            }
        ),
    }
    local v6 = if not a1.isLoading then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                Text = a1.valueText,
                testId = ("%*-value"):format(v2),
            }
        )
    else
        React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.fromOffset(v1.Size.Size_1000, v1.Size.Size_500),
                radius = Radius.Small,
                testId = ("%*-loading"):format(v2),
            }
        )
    v5.Number = v6
    v4.Value = createElement_3(
        View,
        {LayoutOrder = 2, tag = "row align-y-center gap-xsmall auto-xy padding-y-xxsmall"},
        v5
    )

    return createElement(View, v3, v4)
end