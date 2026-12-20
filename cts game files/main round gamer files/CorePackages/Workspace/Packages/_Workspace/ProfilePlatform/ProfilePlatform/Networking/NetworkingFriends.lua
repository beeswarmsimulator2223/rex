-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.NetworkingFriends
-- Decompile time: 0.68 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.FriendsNetworking)).config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))