-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.DuplicateAvatarDialog.DuplicateAvatarDialog
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local DuplicateAvatarDialogView = require(script.Parent.DuplicateAvatarDialogView)
local useDuplicateAvatarDialogViewModel = require(script.Parent.useDuplicateAvatarDialogViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: useDuplicateAvatarDialogViewModel (val), React (val), DuplicateAvatarDialogView (val)
    return React.createElement(DuplicateAvatarDialogView, (useDuplicateAvatarDialogViewModel(a1)))
end