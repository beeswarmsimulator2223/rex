-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Networking.friendsStoreChallengeNetwork
-- Decompile time: 0.26 ms

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)