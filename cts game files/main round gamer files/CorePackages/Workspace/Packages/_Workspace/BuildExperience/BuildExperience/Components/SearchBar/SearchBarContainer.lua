-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchBar.SearchBarContainer
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local SearchBarView = require(script.Parent.SearchBarView)
local useSearchBarViewModel = require(script.Parent.useSearchBarViewModel)

return function(a1) -- Line: 11; upvalues: useSearchBarViewModel (val), React (val), SearchBarView (val)
    return React.createElement(SearchBarView, (useSearchBarViewModel(a1)))
end