-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.Presence
-- Decompile time: 0.73 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.LuaSocialLibrariesDeps)).RoduxPresence.config({keyPath = (require(ProfilePlatform.Common.Constants)).RODUX_KEY .. ".Presence"}))