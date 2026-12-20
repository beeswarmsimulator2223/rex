-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserOverflowMenu.SquadLobbyUserOverflowMenuContainer
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local React = require(Parent.React)
local SquadLobbyUserOverflowMenuView = require(script.Parent.SquadLobbyUserOverflowMenuView)
local useSquadLobbyUserOverflowMenuViewModel = require(script.Parent.useSquadLobbyUserOverflowMenuViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useSquadLobbyUserOverflowMenuViewModel (val), React (val), SquadLobbyUserOverflowMenuView (val)
    return React.createElement(SquadLobbyUserOverflowMenuView, (useSquadLobbyUserOverflowMenuViewModel(a1)))
end