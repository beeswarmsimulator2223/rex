-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.GalleryButtonContent
-- Decompile time: 1.36 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local GalleryButtonContentView = require(script.Parent.GalleryButtonContentView)

require(Parent_2.Types)

local useGalleryButtonContentViewModel = require(script.Parent.useGalleryButtonContentViewModel)

return React.memo(function(a1)
    -- Line: 15
    -- upvalues: useGalleryButtonContentViewModel (val), React (val), GalleryButtonContentView (val)
    -- types: a1: table
    return React.createElement(GalleryButtonContentView, (useGalleryButtonContentViewModel(a1.latestCapture)))
end)