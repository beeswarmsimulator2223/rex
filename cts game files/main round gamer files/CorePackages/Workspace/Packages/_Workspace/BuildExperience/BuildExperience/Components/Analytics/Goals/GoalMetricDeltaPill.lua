-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalMetricDeltaPill
-- Decompile time: 4.54 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconPosition = Foundation.Enums.IconPosition
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), IconName (val), IconPosition (val), React (val), View (val), Icon (val)
    -- upvalues: IconSize (val), IconVariant (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = a1.testId or "GoalMetricDeltaPill"
    local Success = if not a1.isPositive then
        v1.Color.Content.Default
    else
        v1.Color.System.Success
    local ArrowWideShortUp = if not a1.isPositive then
        IconName.ArrowWideShortDown
    else
        IconName.ArrowWideShortUp
    local iconPosition = a1.iconPosition or IconPosition.Left
    local v3 = iconPosition == IconPosition.Left
    local v4 = if not a1.isPositive then
        nil
    else
        {
            Color3 = v1.Color.System.Success.Color3,
            Transparency = v1.Color.Shift.Shift_300.Transparency,
        }
    local createElement = React.createElement
    local v5 = {LayoutOrder = a1.layoutOrder}
    v5.tag = {
        ["row align-y-center gap-xxsmall auto-xy padding-y-xxsmall padding-left-xsmall padding-right-small radius-small"] = true,
        ["bg-shift-200"] = not a1.isPositive,
    }
    v5.backgroundStyle = v4
    v5.testId = v2
    local v6 = {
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
    v6.Icon = if not a1.icon then
        nil
    else
        React.createElement(
            Icon,
            {
                tag = "content-default",
                LayoutOrder = if not v3 then 3 else 2,
                name = a1.icon,
                size = IconSize.XSmall,
                testId = ("%*-icon"):format(v2),
            }
        )
    v6.Value = React.createElement(
        Text,
        {
            tag = "auto-xy text-caption-small text-align-x-left content-default",
            LayoutOrder = if not v3 then 2 else 3,
            Text = a1.text,
        }
    )

    return createElement(View, v5, v6)
end