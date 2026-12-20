-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalMetricRow
-- Decompile time: 1.18 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local GoalMetricRowView = require(script.Parent.GoalMetricRowView)
local useGoalMetricRowViewModel = require(script.Parent.useGoalMetricRowViewModel)

return function(a1) -- Line: 11; upvalues: useGoalMetricRowViewModel (val), React (val), GoalMetricRowView (val)
    return React.createElement(GoalMetricRowView, (useGoalMetricRowViewModel(a1)))
end