-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Common.InputDialog.InputDialogContainer
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local InputDialogView = require(script.Parent.InputDialogView)
local useInputDialogViewModel = require(script.Parent.useInputDialogViewModel)

return function(a1) -- Line: 10; upvalues: useInputDialogViewModel (val), React (val), InputDialogView (val)
    return React.createElement(InputDialogView, (useInputDialogViewModel(a1)))
end