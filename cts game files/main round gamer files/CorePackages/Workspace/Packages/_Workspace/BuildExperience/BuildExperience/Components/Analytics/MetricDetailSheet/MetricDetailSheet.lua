-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.MetricDetailSheet.MetricDetailSheet
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local MetricDetailSheetView = require(script.Parent.MetricDetailSheetView)
local useMetricDetailSheetViewModel = require(script.Parent.useMetricDetailSheetViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useMetricDetailSheetViewModel (val), React (val), MetricDetailSheetView (val)
    return React.createElement(MetricDetailSheetView, (useMetricDetailSheetViewModel(a1)))
end