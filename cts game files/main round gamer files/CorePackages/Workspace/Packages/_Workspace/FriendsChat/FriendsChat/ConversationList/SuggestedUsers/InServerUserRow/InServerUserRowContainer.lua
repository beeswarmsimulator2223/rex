-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.InServerUserRow.InServerUserRowContainer
-- Decompile time: 1.42 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local UserList = require(Parent.UserList)
local useInServerUserRowViewModel = require(script.Parent.useInServerUserRowViewModel)

return function(a1) -- Line: 11; upvalues: useInServerUserRowViewModel (val), React (val), UserList (val)
    local v1 = useInServerUserRowViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(UserList.UserRow, v1)
end