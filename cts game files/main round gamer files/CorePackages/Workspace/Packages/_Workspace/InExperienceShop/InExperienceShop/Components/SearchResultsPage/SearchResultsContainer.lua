-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchResultsPage.SearchResultsContainer
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local SearchResultsView = require(script.Parent.SearchResultsView)
local useSearchResultsViewModel = require(script.Parent.useSearchResultsViewModel)

return function(a1) -- Line: 10; upvalues: useSearchResultsViewModel (val), React (val), SearchResultsView (val)
    return React.createElement(SearchResultsView, (useSearchResultsViewModel(a1)))
end