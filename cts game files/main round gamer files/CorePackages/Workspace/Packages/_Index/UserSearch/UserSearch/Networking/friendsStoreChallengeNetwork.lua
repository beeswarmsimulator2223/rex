-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Networking.friendsStoreChallengeNetwork
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)