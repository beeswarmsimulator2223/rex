-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Networking.friendsStoreChallengeNetwork
-- Decompile time: 0.52 ms

local Parent = script:FindFirstAncestor("ContactImporter").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)