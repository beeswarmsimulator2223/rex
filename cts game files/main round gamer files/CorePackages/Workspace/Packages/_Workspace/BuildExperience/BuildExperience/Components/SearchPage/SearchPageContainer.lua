-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchPage.SearchPageContainer
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local SearchPageView = require(script.Parent.SearchPageView)
local useSearchPageViewModel = require(script.Parent.useSearchPageViewModel)

return React.forwardRef(function(a1, a2)
    -- Line: 11
    -- upvalues: useSearchPageViewModel (val), React (val), SearchPageView (val)
    return React.createElement(SearchPageView, (useSearchPageViewModel(a1, a2)))
end)