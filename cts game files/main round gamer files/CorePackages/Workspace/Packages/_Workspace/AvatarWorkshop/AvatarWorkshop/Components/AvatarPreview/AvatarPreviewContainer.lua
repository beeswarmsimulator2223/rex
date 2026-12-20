-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer
-- Decompile time: 1.14 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local AvatarPreviewView = require(script.Parent.AvatarPreviewView)
local useAvatarPreviewViewModel = require(script.Parent.useAvatarPreviewViewModel)

return function(a1) -- Line: 16; upvalues: useAvatarPreviewViewModel (val), React (val), AvatarPreviewView (val)
    return React.createElement(AvatarPreviewView, (useAvatarPreviewViewModel(a1)))
end