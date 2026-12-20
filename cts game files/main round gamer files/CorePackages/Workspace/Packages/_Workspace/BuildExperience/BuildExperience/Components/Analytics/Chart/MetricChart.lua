-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Chart.MetricChart
-- Decompile time: 1.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AnalyticsMetricChart = require(Parent.AnalyticsMetricChart)
local React = require(Parent.React)
local useMetricChartContent = require(script.Parent.useMetricChartContent)
local useMetricChartViewModel = require(script.Parent.useMetricChartViewModel)
local FFlagBuildAnalyticsSharedMetricChart = require(BuildExperience.Flags.FFlagBuildAnalyticsSharedMetricChart)

return function(a1)
    -- Line: 13
    -- upvalues: FFlagBuildAnalyticsSharedMetricChart (val), useMetricChartContent (val), React (val)
    -- upvalues: AnalyticsMetricChart (val), useMetricChartViewModel (val)
    if FFlagBuildAnalyticsSharedMetricChart then
        return React.createElement(AnalyticsMetricChart.MetricChart, (useMetricChartContent(a1)))
    end

    return React.createElement(AnalyticsMetricChart.MetricChartView, (useMetricChartViewModel(a1)))
end