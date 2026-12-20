-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerHost
-- Decompile time: 0.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local PrivateInvitesPickerContainer = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)

return function(a1) -- Line: 18; upvalues: React (val), PrivateInvitesPickerContainer (val); types: a1: table
    return React.createElement(
        PrivateInvitesPickerContainer,
        {
            universeId = a1.universeId,
            onClose = a1.onClose,
            onInvitesSent = a1.onInvitesSent,
            testId = a1.testId,
        }
    )
end