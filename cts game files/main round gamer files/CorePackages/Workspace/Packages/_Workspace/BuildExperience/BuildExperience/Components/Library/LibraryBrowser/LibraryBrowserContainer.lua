-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryBrowser.LibraryBrowserContainer
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local LibraryBrowserView = require(script.Parent.LibraryBrowserView)
local useLibraryBrowserViewModel = require(script.Parent.useLibraryBrowserViewModel)

return function(a1) -- Line: 11; upvalues: useLibraryBrowserViewModel (val), React (val), LibraryBrowserView (val)
    return React.createElement(LibraryBrowserView, (useLibraryBrowserViewModel(a1)))
end