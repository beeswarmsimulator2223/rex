-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.UserProfileSettingsNetworking
-- Decompile time: 0.77 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.UserProfileSettingsNetworking)).config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))