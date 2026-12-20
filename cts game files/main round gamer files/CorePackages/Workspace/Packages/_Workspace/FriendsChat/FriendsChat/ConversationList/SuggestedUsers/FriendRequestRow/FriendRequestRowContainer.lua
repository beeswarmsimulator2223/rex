-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.FriendRequestRow.FriendRequestRowContainer
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local FriendRequests = require(Parent.FriendRequests)
local React = require(Parent.React)
local useFriendRequestRowViewModel = require(script.Parent.useFriendRequestRowViewModel)

return function(a1) -- Line: 11; upvalues: useFriendRequestRowViewModel (val), React (val), FriendRequests (val)
    return React.createElement(FriendRequests.FriendRequestRow, (useFriendRequestRowViewModel(a1)))
end