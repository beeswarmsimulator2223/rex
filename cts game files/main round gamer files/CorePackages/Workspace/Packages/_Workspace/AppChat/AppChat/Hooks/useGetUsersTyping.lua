-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useGetUsersTyping
-- Decompile time: 1.05 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local selectUsersTyping = require(AppChat.Components.ChatConversation.Conversations.Selectors.selectUsersTyping)

return function(a1) -- Line: 7; upvalues: useSelector (val), selectUsersTyping (val); types: a1: string
    return useSelector(function(a1_2) -- Line: 8; upvalues: selectUsersTyping (upval), a1 (val)
        return selectUsersTyping(a1_2, a1)
    end)
end