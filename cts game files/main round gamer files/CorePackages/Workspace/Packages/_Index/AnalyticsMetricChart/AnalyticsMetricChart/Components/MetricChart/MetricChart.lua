-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart.Components.MetricChart.MetricChart
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("AnalyticsMetricChart")).Parent
local React = require(Parent.React)

require(script.Parent.MetricChartTypes)

local MetricChartView = require(script.Parent.MetricChartView)
local useMetricChartViewModel = require(script.Parent.useMetricChartViewModel)

return function(a1) -- Line: 12; upvalues: useMetricChartViewModel (val), React (val), MetricChartView (val)
    return React.createElement(MetricChartView, (useMetricChartViewModel(a1)))
end