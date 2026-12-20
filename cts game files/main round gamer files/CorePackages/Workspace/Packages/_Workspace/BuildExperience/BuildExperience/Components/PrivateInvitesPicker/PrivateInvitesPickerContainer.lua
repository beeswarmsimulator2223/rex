-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local PrivateInvitesPickerView = require(script.Parent.PrivateInvitesPickerView)
local usePrivateInvitesPickerViewModel = require(script.Parent.usePrivateInvitesPickerViewModel)

return function(a1)
    -- Line: 15
    -- upvalues: usePrivateInvitesPickerViewModel (val), React (val), PrivateInvitesPickerView (val)
    return React.createElement(PrivateInvitesPickerView, (usePrivateInvitesPickerViewModel(a1)))
end