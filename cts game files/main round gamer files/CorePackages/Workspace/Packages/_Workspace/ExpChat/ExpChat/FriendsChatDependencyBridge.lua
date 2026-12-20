-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.FriendsChatDependencyBridge
-- Decompile time: 1.08 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ChatWindow = require(ExpChat.ChatWindow.UI.ChatWindow)
local FriendsChatDependencyContext = require(Parent.FriendsChat.FriendsChatDependencyContext)
local u18 = {ChatWindow = ChatWindow}

return function(a1)
    -- Line: 31
    -- upvalues: React (val), FriendsChatDependencyContext (val), u18 (val)
    -- types: a1: table
    return React.createElement(
        FriendsChatDependencyContext.Provider,
        {value = u18},
        a1.children
    )
end