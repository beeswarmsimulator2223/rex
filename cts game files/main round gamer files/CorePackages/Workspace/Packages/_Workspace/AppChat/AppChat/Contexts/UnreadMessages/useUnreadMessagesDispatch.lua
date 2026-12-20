-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.UnreadMessages.useUnreadMessagesDispatch
-- Decompile time: 1.75 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local UnreadMessagesDispatchContext = require(script.Parent.UnreadMessagesDispatchContext)

return function() -- Line: 7; upvalues: React (val), UnreadMessagesDispatchContext (val)
    return React.useContext(UnreadMessagesDispatchContext)
end