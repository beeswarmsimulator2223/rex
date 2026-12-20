-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.LiveVersionCard.LiveVersionCardView
-- Decompile time: 5.82 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

local function MetricItem(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), IconSize (val), Text (val), Skeleton (val)
    -- upvalues: Radius (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xxsmall auto-xy",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId,
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    tag = "content-action-standard",
                    name = a1.iconName,
                    size = IconSize.XSmall,
                }
            ),
            Value = if a1.value ~= nil then
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-caption-medium content-action-standard",
                        Text = a1.value,
                    }
                )
            else
                if not a1.isLoading then
                    nil
                else
                    React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.fromOffset(v1.Size.Size_200, v1.Size.Size_300),
                            radius = Radius.Small,
                            testId = ("%*-skeleton"):format(a1.testId),
                        }
                    ),
        }
    )
end

return function(a1)
    -- Line: 73
    -- upvalues: React (val), View (val), Text (val), MetricItem (val), IconName (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "LiveVersionCardView"
    local isTotalUpVotesLoading = true

    if a1.totalUpVotes == nil then
        isTotalUpVotesLoading = true

        if a1.totalVisits == nil then
            isTotalUpVotesLoading = a1.isTotalUpVotesLoading or a1.isTotalVisitsLoading
        end
    end

    local createElement = React.createElement
    local v3 = {
        tag = "col gap-large size-full-0 auto-y padding-x-large padding-bottom-large padding-top-medium radius-large clip bg-shift-200",
        LayoutOrder = a1.layoutOrder,
        testId = v2,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y", testId = ("%*-content"):format(v2)}
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        tag = "row align-x-left align-y-top gap-small size-full-0 auto-y",
        testId = ("%*-eyebrow"):format(v2),
    }
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {
        Version = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
                Text = a1.versionLabel,
                testId = ("%*-version"):format(v2),
            }
        ),
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                Text = a1.title,
                testId = ("%*-title"):format(v2),
            }
        ),
    }
    v8.VersionAndTitle = createElement_4(
        View,
        {LayoutOrder = 1, tag = "col align-x-left align-y-top fill gap-xxsmall auto-y"},
        v9
    )

    if not isTotalUpVotesLoading then
        v1 = nil
    else
        local createElement_7 = React.createElement
        local v10 = {
            LayoutOrder = 2,
            tag = "row align-y-center gap-small auto-xy padding-x-small padding-y-xsmall radius-small bg-action-standard",
            testId = ("%*-metrics"):format(v2),
        }
        v9 = {
            TotalVisits = if a1.totalVisits ~= nil then
                React.createElement(
                    MetricItem,
                    {
                        layoutOrder = 1,
                        iconName = IconName.Eye,
                        value = a1.totalVisits,
                        isLoading = a1.isTotalVisitsLoading,
                        testId = ("%*-total-visits"):format(v2),
                    }
                )
            else
                if not a1.isTotalVisitsLoading then
                    nil
                else
                    React.createElement(
                        MetricItem,
                        {
                            layoutOrder = 1,
                            iconName = IconName.Eye,
                            value = a1.totalVisits,
                            isLoading = a1.isTotalVisitsLoading,
                            testId = ("%*-total-visits"):format(v2),
                        }
                    ),
        }
        v9.TotalUpVotes = if a1.totalUpVotes ~= nil then
            React.createElement(
                MetricItem,
                {
                    layoutOrder = 2,
                    iconName = IconName.ThumbUp,
                    value = a1.totalUpVotes,
                    isLoading = a1.isTotalUpVotesLoading,
                    testId = ("%*-total-up-votes"):format(v2),
                }
            )
        else
            if not a1.isTotalUpVotesLoading then
                nil
            else
                React.createElement(
                    MetricItem,
                    {
                        layoutOrder = 2,
                        iconName = IconName.ThumbUp,
                        value = a1.totalUpVotes,
                        isLoading = a1.isTotalUpVotesLoading,
                        testId = ("%*-total-up-votes"):format(v2),
                    }
                )
        v1 = createElement_7(View, v10, v9)
    end

    v8.Metrics = v1
    v6.Eyebrow = createElement_3(View, v7, v8)
    v6.Description = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis",
            Text = a1.description,
            testId = ("%*-description"):format(v2),
        }
    )
    v4.Content = createElement_2(View, v5, v6)
    v4.Actions = React.createElement(
        View,
        {LayoutOrder = 2, tag = "row size-full-0 auto-y", testId = ("%*-actions"):format(v2)},
        {
            Play = React.createElement(
                Button,
                {
                    text = a1.playText,
                    icon = IconName.PlaySmall,
                    size = InputSize.Small,
                    variant = ButtonVariant.SoftEmphasis,
                    fillBehavior = FillBehavior.Fill,
                    isDisabled = a1.isPlayDisabled,
                    onActivated = a1.onPlayActivated,
                    testId = ("%*-play"):format(v2),
                }
            ),
        }
    )

    return createElement(View, v3, v4)
end