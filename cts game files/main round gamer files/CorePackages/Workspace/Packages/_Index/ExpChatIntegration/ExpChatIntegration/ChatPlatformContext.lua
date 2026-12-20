-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.ChatPlatformContext
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local React = require(Parent.React)

require(script.Parent.ChatPlatformTypes)

return React.createContext(require(script.Parent.createDefaultChatPlatformValue)())