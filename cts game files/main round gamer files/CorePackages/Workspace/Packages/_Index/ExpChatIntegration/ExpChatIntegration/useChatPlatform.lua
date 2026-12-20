-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatPlatform
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local React = require(Parent.React)
local ChatPlatformContext = require(script.Parent.ChatPlatformContext)

return function() -- Line: 14; upvalues: React (val), ChatPlatformContext (val)
    return React.useContext(ChatPlatformContext)
end