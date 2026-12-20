-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisContext
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

require(script.Parent.createChatCardEmphasisStore)

return React.createContext(nil)