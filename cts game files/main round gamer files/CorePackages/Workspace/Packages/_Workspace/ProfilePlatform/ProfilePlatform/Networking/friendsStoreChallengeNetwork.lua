-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.friendsStoreChallengeNetwork
-- Decompile time: 0.28 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)