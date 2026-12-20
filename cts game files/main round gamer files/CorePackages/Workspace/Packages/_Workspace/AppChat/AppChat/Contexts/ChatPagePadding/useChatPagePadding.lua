-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ChatPagePadding.useChatPagePadding
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local Context = require(script.Parent.Context)

return function() -- Line: 7; upvalues: React (val), Context (val)
    return React.useContext(Context)
end