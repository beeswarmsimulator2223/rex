-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Networking.NetworkingGames
-- Decompile time: 0.46 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
return ((require(SocialExperienceJoin.Parent.LuaSocialLibrariesDeps)).NetworkingGames.config({roduxNetworking = require(SocialExperienceJoin.Networking.myRoduxNetworking)}))