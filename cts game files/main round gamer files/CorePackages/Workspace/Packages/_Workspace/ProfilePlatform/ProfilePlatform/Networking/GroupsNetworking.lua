-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.GroupsNetworking
-- Decompile time: 0.84 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.GroupsNetworking)).config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))