-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.NameAvatarDialog.NameAvatarDialog
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local NameAvatarDialogView = require(script.Parent.NameAvatarDialogView)
local useNameAvatarDialogViewModel = require(script.Parent.useNameAvatarDialogViewModel)

return function(a1) -- Line: 17; upvalues: useNameAvatarDialogViewModel (val), React (val), NameAvatarDialogView (val)
    return React.createElement(NameAvatarDialogView, (useNameAvatarDialogViewModel(a1)))
end