-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryCategory.LibraryCategoryContainer
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local LibraryCategoryView = require(script.Parent.LibraryCategoryView)
local useLibraryCategoryViewModel = require(script.Parent.useLibraryCategoryViewModel)

return function(a1) -- Line: 11; upvalues: useLibraryCategoryViewModel (val), React (val), LibraryCategoryView (val)
    return React.createElement(LibraryCategoryView, (useLibraryCategoryViewModel(a1)))
end