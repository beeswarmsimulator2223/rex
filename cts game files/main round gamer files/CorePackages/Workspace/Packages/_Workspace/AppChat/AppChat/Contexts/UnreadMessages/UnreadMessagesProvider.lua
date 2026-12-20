-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.UnreadMessages.UnreadMessagesProvider
-- Decompile time: 2.31 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local UnreadMessagesDispatchContext = require(script.Parent.UnreadMessagesDispatchContext)

return function(a1) -- Line: 11; upvalues: React (val), UnreadMessagesDispatchContext (val); types: a1: table
    return React.createElement(
        UnreadMessagesDispatchContext.Provider,
        {value = a1.dispatch},
        a1.children
    )
end