-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Contexts.GroupPageFrameContext
-- Decompile time: 0.55 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)

require(Groups.Common.Types)

return React.createContext(nil)