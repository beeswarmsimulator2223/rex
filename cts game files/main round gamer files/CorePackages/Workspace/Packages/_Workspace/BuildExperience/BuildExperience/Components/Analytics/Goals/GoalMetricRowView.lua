-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalMetricRowView
-- Decompile time: 7.68 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagBuildAnalyticsFunnelTrackingCTA = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local GoalMetricDeltaPill = require(script.Parent.GoalMetricDeltaPill)
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), View (val), Text (val), Skeleton (val), Radius (val)
    -- upvalues: FFlagBuildAnalyticsFunnelTrackingCTA (val), Button (val), Foundation (val), Icon (val), IconSize (val)
    -- upvalues: GoalMetricDeltaPill (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = a1.testId or "GoalMetricRowView"
    local createElement = React.createElement
    local v4 = {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v3}
    local v5 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end content-default",
                Text = a1.title,
                testId = ("%*-title"):format(v3),
            }
        ),
    }

    if a1.isLoading then
        v1 = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, v2.Size.Size_500),
                radius = Radius.Small,
                testId = ("%*-loading"):format(v3),
            }
        )
    elseif not FFlagBuildAnalyticsFunnelTrackingCTA or a1.emptyStateAction == nil then
        local createElement_5 = React.createElement
        local v6 = {
            Icon = if not a1.icon then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        tag = "content-emphasis",
                        name = a1.icon,
                        size = IconSize.Medium,
                        testId = ("%*-icon"):format(v3),
                    }
                ),
            Value = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                    Text = a1.valueText,
                    testId = ("%*-value"):format(v3),
                }
            ),
        }
        v6.Delta = if a1.deltaText == nil then
            nil
        else
            React.createElement(
                GoalMetricDeltaPill,
                {
                    layoutOrder = 3,
                    text = a1.deltaText,
                    isPositive = a1.isDeltaPositive == true,
                    testId = ("%*-delta"):format(v3),
                }
            )
        v1 = createElement_5(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-small size-full-0 auto-y"},
            v6
        )
    else
        v1 = React.createElement(
            Button,
            {
                LayoutOrder = 2,
                text = a1.emptyStateAction.text,
                onActivated = a1.emptyStateAction.onActivated,
                size = Foundation.Enums.InputSize.Small,
                variant = Foundation.Enums.ButtonVariant.SoftEmphasis,
                fillBehavior = Foundation.Enums.FillBehavior.Fill,
                width = UDim.new(1, 0),
                testId = ("%*-empty-action"):format(v3),
            }
        )
    end

    v5.Value = v1

    return createElement(View, v4, v5)
end