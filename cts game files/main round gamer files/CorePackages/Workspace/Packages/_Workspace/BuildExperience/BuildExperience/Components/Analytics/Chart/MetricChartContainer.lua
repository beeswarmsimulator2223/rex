-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Chart.MetricChartContainer
-- Decompile time: 5.02 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local AnalyticsKeys = require(BuildExperience.Analytics.AnalyticsKeys)
local DataStatus = (require(Parent.DataHydration.CreatorAnalytics)).DataStatus

require(BuildExperience.Analytics.AnalyticsMetric)
require(BuildExperience.Analytics.AnalyticsWindow)

local useExperienceMetricSeries = require(BuildExperience.Analytics.useExperienceMetricSeries)
local FFlagBuildAnalyticsCreatorHubWindowFix = require(BuildExperience.Flags.FFlagBuildAnalyticsCreatorHubWindowFix)
local MetricChart = require(script.Parent.MetricChart)
local PLOT_HEIGHT = (require(Parent.AnalyticsMetricChart)).chartLayout.PLOT_HEIGHT

local function MetricChartSkeleton(a1)
    -- Line: 47
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val), PLOT_HEIGHT (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col gap-xsmall size-full-0 auto-y",
            testId = "MetricChart.Skeleton",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Title = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    radius = Radius.Small,
                    Size = UDim2.new(0.4, 0, 0, 22),
                }
            ),
            Summary = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    radius = Radius.Small,
                    Size = UDim2.new(0.6, 0, 0, 16),
                }
            ),
            Value = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 3,
                    radius = Radius.Small,
                    Size = UDim2.new(0.25, 0, 0, 32),
                }
            ),
            Plot = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 4,
                    radius = Radius.Medium,
                    Size = UDim2.new(1, 0, 0, PLOT_HEIGHT),
                }
            ),
        }
    )
end

local function MetricChartEmpty(a1) -- Line: 76; upvalues: React (val), View (val), Text (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "col gap-xsmall size-full-0 auto-y",
            testId = "MetricChart.Empty",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Message = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-align-x-left content-muted",
                    Text = a1.message,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 89
    -- upvalues: DataStatus (val), useExperienceMetricSeries (val), useLocalization (val), AnalyticsKeys (val)
    -- upvalues: React (val), MetricChartEmpty (val), MetricChartSkeleton (val)
    -- upvalues: FFlagBuildAnalyticsCreatorHubWindowFix (val), MetricChart (val)
    -- types: a1: table
    local latestAvailableTime, v1
    local v2 = useExperienceMetricSeries(a1.universeId, a1.metric, a1.window, if a1.metadataStatus ~= DataStatus.Failed then a1.latestAvailableTime else nil)
    local noData = useLocalization({noData = AnalyticsKeys.ANALYTICS_NO_DATA}).noData
    local v3 = true

    if a1.metadataStatus ~= DataStatus.Failed then
        v3 = false

        if a1.metadataStatus == DataStatus.Ready then
            v3 = a1.latestAvailableTime == nil
        end
    end

    if v3 then
        return React.createElement(
            MetricChartEmpty,
            {layoutOrder = a1.layoutOrder, message = noData}
        )
    end

    if v2.status == DataStatus.NotReady then
        return React.createElement(
            MetricChartSkeleton,
            {layoutOrder = a1.layoutOrder}
        )
    end

    if not FFlagBuildAnalyticsCreatorHubWindowFix then
        v1 = true

        if v2.status ~= DataStatus.Failed then
            v1 = not v2.hasData
        end
    else
        v1 = not v2.hasData
    end

    if v1 then
        return React.createElement(
            MetricChartEmpty,
            {layoutOrder = a1.layoutOrder, message = noData}
        )
    end

    return React.createElement(
        MetricChart,
        {
            series = v2.series,
            hasData = v2.hasData,
            latest = v2.latest,
            trendPct = v2.trendPct,
            priorValue = v2.priorValue,
            metric = a1.metric,
            window = a1.window,
            latestAvailableTime = latestAvailableTime,
            hideIcon = a1.hideIcon,
            summary = a1.summary,
            layoutOrder = a1.layoutOrder,
        }
    )
end