-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.StatsCard.StatsCard
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local StatsCardView = require(script.Parent.StatsCardView)
local useStatsCardViewModel = require(script.Parent.useStatsCardViewModel)

return function(a1) -- Line: 11; upvalues: useStatsCardViewModel (val), React (val), StatsCardView (val)
    return React.createElement(StatsCardView, (useStatsCardViewModel(a1)))
end