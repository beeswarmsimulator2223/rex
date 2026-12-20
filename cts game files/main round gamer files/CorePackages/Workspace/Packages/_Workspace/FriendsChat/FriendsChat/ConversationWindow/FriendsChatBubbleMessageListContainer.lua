-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatBubbleMessageListContainer
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)
local useFriendsChatBubbleMessageListViewModel = require(script.Parent.useFriendsChatBubbleMessageListViewModel)
local FriendsChatBubbleMessageListView = require(script.Parent.FriendsChatBubbleMessageListView)

return function(a1)
    -- Line: 17
    -- upvalues: useFriendsChatBubbleMessageListViewModel (val), React (val), FriendsChatBubbleMessageListView (val)
    return React.createElement(FriendsChatBubbleMessageListView, (useFriendsChatBubbleMessageListViewModel(a1)))
end