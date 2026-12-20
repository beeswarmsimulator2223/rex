-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Networking.friendsStoreChallengeNetwork
-- Decompile time: 0.22 ms

local Parent = script:FindFirstAncestor("UserList").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)