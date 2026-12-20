-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.friendsStoreChallengeNetwork
-- Decompile time: 0.27 ms

local Parent = script:FindFirstAncestor("PYMKCarousel").Parent
return require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper(require(Parent.DataHydration).Friends.httpRequest)