-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.NetworkingUsers
-- Decompile time: 1.45 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.LuaSocialLibrariesDeps)).NetworkingUsers.config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))