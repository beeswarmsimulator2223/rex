-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.GameInviteFriendsListContainer
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local React = require(Parent.React)
local GameInviteFriendsListView = require(script.Parent.GameInviteFriendsListView)
local useGameInviteFriendsListViewModel = require(script.Parent.useGameInviteFriendsListViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useGameInviteFriendsListViewModel (val), React (val), GameInviteFriendsListView (val)
    return React.createElement(GameInviteFriendsListView, (useGameInviteFriendsListViewModel(a1)))
end