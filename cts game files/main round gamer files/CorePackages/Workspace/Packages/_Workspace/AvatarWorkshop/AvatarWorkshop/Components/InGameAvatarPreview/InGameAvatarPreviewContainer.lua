-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.InGameAvatarPreview.InGameAvatarPreviewContainer
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local InGameAvatarPreviewView = require(script.Parent.InGameAvatarPreviewView)
local useInGameAvatarPreviewViewModel = require(script.Parent.useInGameAvatarPreviewViewModel)

return function(a1)
    -- Line: 18
    -- upvalues: useInGameAvatarPreviewViewModel (val), React (val), InGameAvatarPreviewView (val)
    return React.createElement(InGameAvatarPreviewView, (useInGameAvatarPreviewViewModel(a1)))
end