-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.NetworkingCatalog
-- Decompile time: 0.62 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return ((require(ProfilePlatform.Parent.CatalogNetworking)).config({roduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)}))