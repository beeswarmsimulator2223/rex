-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Rodux.RoduxPresence
-- Decompile time: 0.81 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
return (require(UserSearch.Parent.LuaSocialLibrariesDeps)).RoduxPresence.config({keyPath = (require(UserSearch.Common.Constants)).RODUX_KEY .. ".Presence"})