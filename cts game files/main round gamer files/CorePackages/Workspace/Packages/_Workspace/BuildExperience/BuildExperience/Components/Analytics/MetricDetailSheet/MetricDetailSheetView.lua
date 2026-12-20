-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.MetricDetailSheet.MetricDetailSheetView
-- Decompile time: 7.83 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local FFlagBuildAnalyticsGoals = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)
local Sheet = Foundation.Sheet

require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)
require(Parent.DataHydration.CreatorAnalytics)

local MetricChartContainer = require(BuildExperience.Components.Analytics.Chart.MetricChartContainer)

return function(a1)
    -- Line: 56
    -- upvalues: FFlagBuildAnalyticsGoals (val), React (val), View (val), Text (val), MetricChartContainer (val)
    -- upvalues: Sheet (val), IconButton (val), IconName (val), InputSize (val), Button (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    local v1 = a1.testId or "MetricDetailSheetView"
    local navigation = if not FFlagBuildAnalyticsGoals then nil else a1.navigation
    local v2 = nil

    if FFlagBuildAnalyticsGoals and a1.improvementText ~= nil and a1.improvementText ~= "" then
        v2 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "col gap-small size-full-0 auto-y",
                testId = ("%*.HowToImprove"):format(v1),
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                        Text = a1.improvementTitleText,
                        testId = ("%*.HowToImproveTitle"):format(v1),
                    }
                ),
                Tips = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                        Text = a1.improvementText,
                        testId = ("%*.ImprovementText"):format(v1),
                    }
                ),
            }
        )
    end

    local v3 = {}
    local v4 = if navigation == nil then "Chart" else ("Chart%*"):format(navigation.index)
    v3[v4] = (React.createElement(
        MetricChartContainer,
        {
            hideIcon = true,
            universeId = a1.universeId,
            metric = a1.metric,
            window = a1.window,
            latestAvailableTime = a1.latestAvailableTime,
            metadataStatus = a1.metadataStatus,
            summary = a1.summaryText,
        }
    ))
    local createElement_5 = React.createElement
    local Root = Sheet.Root
    local v5 = {isOpen = true, ref = a1.focusRootRef, onClose = a1.onClose, testId = v1}
    local v6 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = a1.showCloseButton ~= false},
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
                        Text = a1.titleText,
                        testId = ("%*.Title"):format(v1),
                    }
                ),
            }
        ),
    }
    v6.Content = React.createElement(
        Sheet.Content,
        nil,
        {
            Body = React.createElement(
                View,
                {tag = "col gap-large size-full-0 auto-y padding-top-medium"},
                {
                    Navigation = if navigation == nil or not (1 < navigation.count) then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 0,
                                tag = "row align-x-right gap-small size-full-0 auto-y",
                                testId = ("%*.Navigation"):format(v1),
                            },
                            {
                                Previous = React.createElement(
                                    IconButton,
                                    {
                                        LayoutOrder = 1,
                                        icon = IconName.ChevronLargeLeft,
                                        size = InputSize.Small,
                                        onActivated = navigation.onPrevious,
                                        isDisabled = navigation.index == 1,
                                        testId = ("%*.Previous"):format(v1),
                                    }
                                ),
                                Next = React.createElement(
                                    IconButton,
                                    {
                                        LayoutOrder = 2,
                                        icon = IconName.ChevronLargeRight,
                                        size = InputSize.Small,
                                        onActivated = navigation.onNext,
                                        isDisabled = navigation.index == navigation.count,
                                        testId = ("%*.Next"):format(v1),
                                    }
                                ),
                            }
                        ),
                    ChartCard = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "col size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
                            testId = ("%*.ChartCard"):format(v1),
                        },
                        v3
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                            Text = a1.descriptionText,
                            testId = ("%*.Description"):format(v1),
                        }
                    ),
                    HowToImprove = v2,
                }
            ),
        }
    )
    v6.Actions = React.createElement(
        Sheet.Actions,
        nil,
        {
            Analyze = React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    text = a1.analyzeText,
                    size = InputSize.Medium,
                    variant = ButtonVariant.Emphasis,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    isDisabled = a1.isAnalyzeDisabled,
                    onActivated = a1.onAnalyze,
                    testId = ("%*.Analyze"):format(v1),
                }
            ),
            ViewInOverview = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    text = a1.viewInOverviewText,
                    icon = IconName.ArrowUpRightFromSquare,
                    size = InputSize.Medium,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    onActivated = a1.onViewInOverview,
                    testId = ("%*.ViewInOverview"):format(v1),
                }
            ),
        }
    )

    return createElement_5(Root, v5, v6)
end