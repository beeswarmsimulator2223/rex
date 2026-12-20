-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PageContext
-- Decompile time: 0.61 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent

require(Parent.AppCommonLib)

local React = require(Parent.React)
require(AppPageShell.PageTypes)
require(AppPageShell.createPageScrollStore)

return React.createContext({})