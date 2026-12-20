-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Http.RoduxPresence
-- Decompile time: 1.09 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
return ((require(SquadsCore.Parent.LuaSocialLibrariesDeps)).RoduxPresence.config({keyPath = (require(SquadsCore.Common.Constants)).RODUX_KEY .. ".Presence"}))