-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdUpsellMilestone.AdUpsellMilestoneContainer
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AdUpsellMilestoneView = require(script.Parent.AdUpsellMilestoneView)
local useAdUpsellMilestoneViewModel = require(script.Parent.useAdUpsellMilestoneViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useAdUpsellMilestoneViewModel (val), React (val), AdUpsellMilestoneView (val)
    return React.createElement(AdUpsellMilestoneView, (useAdUpsellMilestoneViewModel(a1)))
end