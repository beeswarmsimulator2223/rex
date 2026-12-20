-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Bridge.useChatWindow
-- Decompile time: 2.92 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)
local FriendsChatDependencyContext = require(script.Parent.FriendsChatDependencyContext)

return function() -- Line: 8; upvalues: React (val), FriendsChatDependencyContext (val)
    local v1 = React.useContext(FriendsChatDependencyContext)

    if v1 == nil then
        error("useChatWindow must be used within a FriendsChatDependencyBridge")
    end

    return v1.ChatWindow
end