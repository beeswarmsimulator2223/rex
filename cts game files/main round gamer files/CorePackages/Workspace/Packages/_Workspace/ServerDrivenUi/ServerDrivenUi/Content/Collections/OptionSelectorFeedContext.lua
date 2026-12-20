-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.OptionSelectorFeedContext
-- Decompile time: 0.58 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local React = require(ServerDrivenUi.Parent.React)

require(script.Parent.useOptionSelectorRow)

return React.createContext(nil)