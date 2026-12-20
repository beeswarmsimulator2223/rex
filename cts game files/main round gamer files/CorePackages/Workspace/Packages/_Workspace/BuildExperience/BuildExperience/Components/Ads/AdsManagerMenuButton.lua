-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdsManagerMenuButton
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AdsManagerMenuButtonView = require(script.Parent.AdsManagerMenuButtonView)
local useAdsManagerMenuButtonViewModel = require(script.Parent.useAdsManagerMenuButtonViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useAdsManagerMenuButtonViewModel (val), React (val), AdsManagerMenuButtonView (val)
    return React.createElement(AdsManagerMenuButtonView, (useAdsManagerMenuButtonViewModel(a1)))
end