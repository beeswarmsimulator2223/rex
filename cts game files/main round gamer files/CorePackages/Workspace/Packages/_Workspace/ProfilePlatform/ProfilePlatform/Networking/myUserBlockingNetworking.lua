-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.myUserBlockingNetworking
-- Decompile time: 1.04 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.UserBlockingNetworking)).config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))