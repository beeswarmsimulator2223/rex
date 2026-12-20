-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Contexts.GroupSidebarContext
-- Decompile time: 0.56 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)

require(Groups.Stores.createGroupSidebarState)

return React.createContext(nil)