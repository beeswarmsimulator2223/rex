-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyJoinDialog.SquadLobbyJoinDialogContainer
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local React = require(Parent.React)
local SquadLobbyJoinDialogView = require(script.Parent.SquadLobbyJoinDialogView)
local useSquadLobbyJoinDialogViewModel = require(script.Parent.useSquadLobbyJoinDialogViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useSquadLobbyJoinDialogViewModel (val), React (val), SquadLobbyJoinDialogView (val)
    return React.createElement(SquadLobbyJoinDialogView, (useSquadLobbyJoinDialogViewModel(a1)))
end