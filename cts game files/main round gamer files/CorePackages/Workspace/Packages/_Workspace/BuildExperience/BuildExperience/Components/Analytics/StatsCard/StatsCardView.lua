-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.StatsCard.StatsCardView
-- Decompile time: 6.41 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconPosition = Foundation.Enums.IconPosition
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local Radius = Foundation.Enums.Radius

return function(a1)
    -- Line: 57
    -- upvalues: useTokens (val), IconName (val), IconPosition (val), React (val), View (val), Text (val)
    -- upvalues: Skeleton (val), Radius (val), Icon (val), IconSize (val), IconVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "StatsCardView"
    local Success = if not a1.isDeltaPositive then
        v1.Color.Content.Default
    else
        v1.Color.System.Success
    local ArrowWideShortUp = if not a1.isDeltaPositive then
        IconName.ArrowWideShortDown
    else
        IconName.ArrowWideShortUp
    local statIconPosition = a1.statIconPosition or IconPosition.Left
    local v3 = statIconPosition == IconPosition.Left
    local deltaIconPosition = a1.deltaIconPosition or IconPosition.Left
    local v4 = deltaIconPosition == IconPosition.Left
    local v5 = if not a1.isDeltaPositive then
        nil
    else
        {
            Color3 = v1.Color.System.Success.Color3,
            Transparency = v1.Color.Shift.Shift_300.Transparency,
        }
    local v6 = a1.isSelected == true
    local createElement = React.createElement
    local v7 = {LayoutOrder = a1.layoutOrder}
    v7.tag = {
        ["col gap-xsmall size-full-0 auto-y padding-large stroke-standard radius-large clip"] = true,
        ["stroke-emphasis bg-surface-100"] = v6,
        ["stroke-default"] = not v6,
    }
    v7.testId = v2
    v7.onActivated = a1.onActivated
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {}
    local createElement_3 = React.createElement
    local v10 = {
        tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end content-default",
        Text = a1.title,
        testId = ("%*-title"):format(v2),
    }
    v9.Title = createElement_3(Text, v10)
    v8.Header = createElement_2(
        View,
        {LayoutOrder = 1, tag = "row size-full-0 auto-y"},
        v9
    )
    local createElement_4 = React.createElement

    if not a1.isLoading then
        local v11
        v9 = {}
        local createElement_6 = React.createElement
        v10 = {LayoutOrder = 1, tag = "row align-y-center gap-xsmall auto-xy"}
        local v12 = {
            Icon = if not a1.statIcon then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        tag = "content-emphasis",
                        LayoutOrder = if not v3 then 2 else 1,
                        name = a1.statIcon,
                        size = IconSize.Small,
                        testId = ("%*-stat-icon"):format(v2),
                    }
                ),
            Value = React.createElement(
                Text,
                {
                    tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                    LayoutOrder = if not v3 then 1 else 2,
                    Text = a1.statText,
                    testId = ("%*-stat"):format(v2),
                }
            ),
        }
        v9.Stat = createElement_6(View, v10, v12)

        if a1.deltaText == nil then
            v11 = nil
        else
            local createElement_9 = React.createElement
            v10 = {
                LayoutOrder = 2,
                tag = {
                    ["row align-y-center gap-xxsmall auto-xy padding-y-xxsmall padding-left-xsmall padding-right-small radius-small"] = true,
                    ["bg-shift-200"] = not a1.isDeltaPositive,
                },
                backgroundStyle = v5,
                testId = ("%*-delta"):format(v2),
            }
            v12 = {
                Arrow = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = ArrowWideShortUp,
                        size = IconSize.XSmall,
                        variant = IconVariant.Filled,
                        style = Success,
                    }
                ),
            }
            v12.Icon = if not a1.deltaIcon then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        tag = "content-default",
                        LayoutOrder = if not v4 then 3 else 2,
                        name = a1.deltaIcon,
                        size = IconSize.XSmall,
                        testId = ("%*-delta-icon"):format(v2),
                    }
                )
            v12.Value = React.createElement(
                Text,
                {
                    tag = "auto-xy text-caption-small text-align-x-left content-default",
                    LayoutOrder = if not v4 then 2 else 3,
                    Text = a1.deltaText,
                }
            )
            v11 = createElement_9(View, v10, v12)
        end

        v9.Delta = v11
    else
        v9 = {
            Loading = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v1.Size.Size_500),
                    radius = Radius.Small,
                    testId = ("%*-loading"):format(v2),
                }
            ),
        }
    end

    v8.StatRow = createElement_4(
        View,
        {LayoutOrder = 2, tag = "row align-y-center gap-small size-full-0 auto-y"},
        v9
    )

    return createElement(View, v7, v8)
end