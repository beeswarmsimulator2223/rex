-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.NetworkingGames
-- Decompile time: 0.46 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.LuaSocialLibrariesDeps)).NetworkingGames.config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))