-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionTitleDescriptionPage.VersionTitleDescriptionPageContainer
-- Decompile time: 1.20 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local VersionTitleDescriptionPageView = require(script.Parent.VersionTitleDescriptionPageView)
local useVersionTitleDescriptionPageViewModel = require(script.Parent.useVersionTitleDescriptionPageViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useVersionTitleDescriptionPageViewModel (val), React (val), VersionTitleDescriptionPageView (val)
    return React.createElement(VersionTitleDescriptionPageView, (useVersionTitleDescriptionPageViewModel(a1)))
end