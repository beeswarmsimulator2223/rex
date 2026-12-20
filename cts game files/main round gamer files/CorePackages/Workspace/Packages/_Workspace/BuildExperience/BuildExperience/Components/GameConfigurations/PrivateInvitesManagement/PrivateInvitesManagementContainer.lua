-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementContainer
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local PrivateInvitesManagementView = require(script.Parent.PrivateInvitesManagementView)
local usePrivateInvitesManagementViewModel = require(script.Parent.usePrivateInvitesManagementViewModel)

return function(a1)
    -- Line: 14
    -- upvalues: usePrivateInvitesManagementViewModel (val), React (val), PrivateInvitesManagementView (val)
    return React.createElement(PrivateInvitesManagementView, (usePrivateInvitesManagementViewModel(a1)))
end