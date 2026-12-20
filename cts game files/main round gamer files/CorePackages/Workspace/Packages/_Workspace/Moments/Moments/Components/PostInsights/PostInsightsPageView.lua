-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.PostInsightsPageView
-- Decompile time: 23.34 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AnalyticsMetricChart = require(Parent.AnalyticsMetricChart)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local HeaderBar = Foundation.HeaderBar
local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local MomentMediaTile = MomentsCommon.Media.MomentMediaTile
local Reaction = if not FFlagMomentsUseSharedReactions then
    MomentsCommon.Components.Reaction
else
    require(Parent.Reactions.Reaction)
local ReactionAssets = MomentsCommon.Components.ReactionAssets
local ReactionSize = MomentsCommon.Enums.ReactionSize
local FormFactor = MomentsCommon.Enums.FormFactor
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local Constants = require(Moments.Constants)

require(script.Parent.usePostInsightsPageViewModel)

local u77 = Vector2.new(83, 124)
local u81 = Vector2.new(94, 140)
local u85 = UDim2.fromOffset(64, 24)
local u86 = {}
u86[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u86[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u96 = table.freeze({ZIndex = Constants.DisplayOrder.Modals})

local function noop() -- Line: 76
end

local function Thumbnail(a1)
    -- Line: 78
    -- upvalues: useTokens (val), React (val), View (val), MomentMediaTile (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "radius-small clip bg-surface-300",
            testId = "post-insights-thumbnail",
            LayoutOrder = a1.LayoutOrder,
            cornerRadius = UDim.new(0, (useTokens()).Radius.Small),
            Size = UDim2.fromOffset(a1.size.X, a1.size.Y),
        },
        {
            Media = if a1.mediaItem == nil then
                nil
            else
                React.createElement(
                    MomentMediaTile,
                    {isActive = false, mediaItem = a1.mediaItem}
                ),
        }
    )
end

local function InteractionCounts(a1)
    -- Line: 96
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), Text (val)
    -- types: a1: table
    local key_2
    local v1 = useTokens()
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.interactionCounts, v3, v4 do
        key_2 = j.key
        v2[key_2] = (React.createElement(
            View,
            {
                LayoutOrder = i,
                Size = if not v5.isWide then UDim2.fromOffset(52, 0) else nil,
                tag = {
                    ["col align-x-center gap-xsmall padding-y-small"] = true,
                    ["auto-xy"] = v5.isWide,
                    ["auto-y"] = not v5.isWide,
                },
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = j.icon,
                        size = v1.Size.Size_600,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
                Count = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-label-small content-emphasis",
                        Text = j.countText,
                        testId = ("post-insights-count-%*"):format(j.key),
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            LayoutOrder = v5.LayoutOrder,
            tag = {
                row = true,
                ["gap-xxlarge auto-xy"] = v5.isWide,
                ["align-x-center gap-small size-full-0 auto-y"] = not v5.isWide,
            },
        },
        v2
    )
end

local function Summary(a1)
    -- Line: 142
    -- upvalues: React (val), View (val), Thumbnail (val), u77 (val), InteractionCounts (val), u81 (val), Text (val)
    -- types: a1: table
    local v1
    local viewProps = a1.viewProps

    if not a1.isWide then
        return React.createElement(
            View,
            {
                tag = "col align-x-center gap-xlarge size-full-0 auto-y",
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Thumbnail = React.createElement(
                    Thumbnail,
                    {LayoutOrder = 1, mediaItem = viewProps.mediaItem, size = u77}
                ),
                Counts = React.createElement(
                    InteractionCounts,
                    {
                        LayoutOrder = 2,
                        isWide = false,
                        interactionCounts = viewProps.interactionCounts,
                    }
                ),
            }
        )
    end

    local createElement_4 = React.createElement
    local v2 = {tag = "row align-y-center gap-xxlarge size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v3 = {
        Thumbnail = React.createElement(
            Thumbnail,
            {LayoutOrder = 1, mediaItem = viewProps.mediaItem, size = u81}
        ),
    }
    local createElement_6 = React.createElement
    local v4 = {}

    if viewProps.caption ~= nil then
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "col align-x-left gap-xsmall size-full-0 auto-y",
                testId = "post-insights-summary-text",
            },
            {
                Caption = if viewProps.caption == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
                            testId = "post-insights-caption",
                            Text = viewProps.caption,
                        }
                    ),
                PostedOn = if viewProps.postedOnText == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-align-x-left content-default",
                            testId = "post-insights-posted-on",
                            Text = viewProps.postedOnText,
                        }
                    ),
            }
        )
    elseif viewProps.postedOnText == nil then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "col align-x-left gap-xsmall size-full-0 auto-y",
                testId = "post-insights-summary-text",
            },
            {
                Caption = if viewProps.caption == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
                            testId = "post-insights-caption",
                            Text = viewProps.caption,
                        }
                    ),
                PostedOn = if viewProps.postedOnText == nil then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-align-x-left content-default",
                            testId = "post-insights-posted-on",
                            Text = viewProps.postedOnText,
                        }
                    ),
            }
        )
    end

    v4.Text = v1
    v4.Counts = React.createElement(
        InteractionCounts,
        {LayoutOrder = 2, isWide = true, interactionCounts = viewProps.interactionCounts}
    )
    v3.Details = createElement_6(
        View,
        {LayoutOrder = 2, tag = "col align-x-left fill gap-medium auto-y"},
        v4
    )

    return createElement_4(View, v2, v3)
end

local function SectionHeading(a1) -- Line: 209; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            tag = "auto-xy text-heading-small content-emphasis",
            LayoutOrder = a1.LayoutOrder,
            Text = a1.text,
        }
    )
end

local function Metric(a1)
    -- Line: 220
    -- upvalues: React (val), View (val), Text (val), Skeleton (val), u85 (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {LayoutOrder = a1.LayoutOrder, tag = a1.tag}
    local v2 = {
        Label = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-body-medium content-default",
                Text = a1.label,
                testId = ("%*-label"):format(a1.testId),
            }
        ),
    }
    local v3 = if not a1.isLoading then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-heading-small content-emphasis",
                Text = a1.valueText,
                testId = a1.testId,
            }
        )
    else
        React.createElement(
            Skeleton,
            {LayoutOrder = 2, Size = u85, testId = ("%*-skeleton"):format(a1.testId)}
        )
    v2.Value = v3

    return createElement(View, v1, v2)
end

local function ViewsChartSkeleton(a1)
    -- Line: 254
    -- upvalues: React (val), View (val), Skeleton (val), AnalyticsMetricChart (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y",
            testId = "post-insights-views-chart-skeleton",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Title = React.createElement(
                Skeleton,
                {LayoutOrder = 1, Size = UDim2.new(0.4, 0, 0, 22)}
            ),
            Value = React.createElement(
                Skeleton,
                {LayoutOrder = 2, Size = UDim2.new(0.25, 0, 0, 32)}
            ),
            Plot = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, AnalyticsMetricChart.chartLayout.PLOT_HEIGHT),
                }
            ),
        }
    )
end

local function OverviewSection(a1)
    -- Line: 275
    -- upvalues: React (val), SectionHeading (val), ViewsChartSkeleton (val), View (val), Metric (val)
    -- upvalues: AnalyticsMetricChart (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = table.clone(a1.viewsChart)
    v4.layoutOrder = 2
    local v5 = {
        Heading = React.createElement(
            SectionHeading,
            {LayoutOrder = 1, text = a1.heading}
        ),
    }
    v5.ViewsChart = if a1.isViewsChartLoading then
        React.createElement(
            ViewsChartSkeleton,
            {LayoutOrder = 2}
        )
    else
        if not a1.isViewsChartVisible then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 2, tag = "col gap-large size-full-0 auto-y"},
                {
                    TotalViews = React.createElement(
                        Metric,
                        {
                            LayoutOrder = 1,
                            tag = "col gap-xxsmall auto-xy",
                            testId = "post-insights-total-views",
                            label = a1.totalViewsLabel,
                            valueText = a1.totalViewsText,
                            isLoading = a1.isTotalViewsLoading,
                        }
                    ),
                    Chart = React.createElement(AnalyticsMetricChart.MetricChart, v4),
                }
            )
    local v6 = a1

    for i = 1, (math.ceil(#a1.overviewMetrics / 2)) do
        v2 = {}

        for j = 1, 2 do
            v1 = v6.overviewMetrics[(i - 1) * 2 + j]

            if v1 ~= nil then
                v2[v1.key] = (React.createElement(
                    Metric,
                    {
                        tag = "col fill gap-xxsmall auto-y padding-y-small",
                        LayoutOrder = j,
                        label = v1.label,
                        valueText = v1.valueText,
                        isLoading = v1.isLoading,
                        testId = ("post-insights-metric-%*"):format(v1.key),
                    }
                ))
            end
        end

        v3 = ("Row%*"):format(i)
        v5[v3] = (React.createElement(
            View,
            {tag = "row gap-medium size-full-0 auto-y", LayoutOrder = i + 2},
            v2
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-y-xsmall",
            LayoutOrder = v6.LayoutOrder,
        },
        v5
    )
end

local function EngagementSection(a1)
    -- Line: 339
    -- upvalues: useTokens (val), FFlagMomentsUseSharedReactions (val), ReactionAssets (val), ReactionSize (val)
    -- upvalues: React (val), View (val), Reaction (val), Text (val), SectionHeading (val), Metric (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_600 = if not FFlagMomentsUseSharedReactions then
        assert(ReactionAssets.getSizePixels(ReactionSize.Small), "expected a pixel size for Small reactions")
    else
        v1.Size.Size_600
    local v2 = {}

    for i, j in a1.viewProps.reactionCounts do
        v2[j.reactionType] = (React.createElement(
            View,
            {
                tag = "col align-x-center gap-xxsmall auto-xy",
                LayoutOrder = i,
                sizeConstraint = {MinSize = Vector2.new(Size_600, 0)},
                testId = ("post-insights-reaction-item-%*"):format(j.reactionType),
            },
            {
                Reaction = React.createElement(
                    Reaction,
                    {
                        LayoutOrder = 1,
                        reactionType = j.reactionType,
                        size = ReactionSize.Small,
                    }
                ),
                Count = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-caption-medium content-emphasis",
                        Text = j.countText,
                        testId = ("post-insights-reaction-%*"):format(j.reactionType),
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col gap-large size-full-0 auto-y padding-y-xsmall", LayoutOrder = a1.LayoutOrder},
        {
            Heading = React.createElement(
                SectionHeading,
                {LayoutOrder = 1, text = a1.viewProps.engagementHeading}
            ),
            Card = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col gap-large size-full-0 auto-y padding-y-xsmall",
                    testId = "post-insights-engagement-card",
                },
                {
                    Total = React.createElement(
                        Metric,
                        {
                            LayoutOrder = 1,
                            tag = "col gap-xxsmall auto-xy",
                            testId = "post-insights-total-reactions",
                            label = a1.viewProps.totalReactionsLabel,
                            valueText = a1.viewProps.totalReactionsText,
                        }
                    ),
                    Reactions = React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = "row flex-x-between size-full-0 auto-y",
                            sizeConstraint = {MaxSize = Vector2.new(353, (1 / 0))},
                        },
                        v2
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 392
    -- upvalues: useDeviceInsets (val), useFormFactor (val), FormFactor (val), React (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u86 (val), u96 (val), View (val), noop (val)
    -- upvalues: StateLayerAffordance (val), HeaderBar (val), IconName (val), Text (val), ScrollView (val)
    -- upvalues: Summary (val), OverviewSection (val), EngagementSection (val)
    local v1 = useDeviceInsets()
    local v2 = useFormFactor() == FormFactor.Wide
    local onBack = a1.onBack

    return React.createElement(
        FocusRoot,
        {
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
            eventMap = u86,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 397
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onBack (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 400; upvalues: onBack (upval)
                            onBack()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                {onBack}
            ),
            frameProps = u96,
        },
        {
            InputSink = React.createElement(
                View,
                {
                    tag = "size-full",
                    ZIndex = 1,
                    onActivated = noop,
                    stateLayer = {affordance = StateLayerAffordance.None},
                }
            ),
            Page = React.createElement(
                View,
                {tag = "col size-full bg-surface-0", testId = "post-insights-page", ZIndex = 2},
                {
                    Header = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y",
                            padding = {
                                top = UDim.new(0, v1.top),
                                left = UDim.new(0, v1.left),
                                right = UDim.new(0, v1.right),
                            },
                        },
                        {
                            HeaderBar = React.createElement(
                                HeaderBar.Root,
                                {hasBackground = false, testId = "post-insights-header"},
                                {
                                    Leading = React.createElement(
                                        HeaderBar.Leading,
                                        nil,
                                        {
                                            Actions = React.createElement(
                                                HeaderBar.Actions,
                                                {actions = {{id = "back", icon = IconName.ChevronLargeLeft, onActivated = a1.onBack}}}
                                            ),
                                            Title = React.createElement(
                                                Text,
                                                {LayoutOrder = 1, tag = "auto-xy text-heading-medium text-truncate-end content-emphasis", Text = a1.title}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Body = React.createElement(
                        ScrollView,
                        {
                            LayoutOrder = 2,
                            tag = "fill size-full-0",
                            scroll = {
                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.new(),
                                ScrollingDirection = Enum.ScrollingDirection.Y,
                            },
                        },
                        {
                            Centering = React.createElement(
                                View,
                                {
                                    tag = "col align-x-center size-full-0 auto-y",
                                    padding = {
                                        bottom = UDim.new(0, v1.bottom),
                                        left = UDim.new(0, v1.left),
                                        right = UDim.new(0, v1.right),
                                    },
                                },
                                {
                                    Content = React.createElement(
                                        View,
                                        {
                                            tag = "col gap-xlarge size-full-0 auto-y padding-xlarge",
                                            sizeConstraint = {MaxSize = Vector2.new(608, (1 / 0))},
                                        },
                                        {
                                            Summary = React.createElement(
                                                Summary,
                                                {LayoutOrder = 1, viewProps = a1, isWide = v2}
                                            ),
                                            Overview = React.createElement(
                                                OverviewSection,
                                                {
                                                    LayoutOrder = 2,
                                                    heading = a1.overviewHeading,
                                                    totalViewsLabel = a1.totalViewsLabel,
                                                    totalViewsText = a1.totalViewsText,
                                                    isTotalViewsLoading = a1.isTotalViewsLoading,
                                                    viewsChart = a1.viewsChart,
                                                    isViewsChartLoading = a1.isViewsChartLoading,
                                                    isViewsChartVisible = a1.isViewsChartVisible,
                                                    overviewMetrics = a1.overviewMetrics,
                                                }
                                            ),
                                            Engagement = React.createElement(
                                                EngagementSection,
                                                {LayoutOrder = 3, viewProps = a1}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end