-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AddAvatarDialog.AddAvatarDialog
-- Decompile time: 1.65 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local AddAvatarDialogView = require(script.Parent.AddAvatarDialogView)
local useAddAvatarDialogViewModel = require(script.Parent.useAddAvatarDialogViewModel)

return function(a1) -- Line: 16; upvalues: useAddAvatarDialogViewModel (val), React (val), AddAvatarDialogView (val)
    return React.createElement(AddAvatarDialogView, (useAddAvatarDialogViewModel(a1)))
end