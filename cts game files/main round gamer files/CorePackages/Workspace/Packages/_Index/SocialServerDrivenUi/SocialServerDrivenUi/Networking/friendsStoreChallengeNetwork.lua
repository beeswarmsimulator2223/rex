-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Networking.friendsStoreChallengeNetwork
-- Decompile time: 0.28 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)