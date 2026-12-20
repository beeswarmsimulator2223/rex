-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryDetail.LibraryDetailContainer
-- Decompile time: 0.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local React = require(BuildExperience.Parent.React)
local LibraryDetailView = require(script.Parent.LibraryDetailView)
local useLibraryDetailViewModel = require(script.Parent.useLibraryDetailViewModel)

return function(a1) -- Line: 9; upvalues: useLibraryDetailViewModel (val), React (val), LibraryDetailView (val)
    return React.createElement(LibraryDetailView, (useLibraryDetailViewModel(a1)))
end