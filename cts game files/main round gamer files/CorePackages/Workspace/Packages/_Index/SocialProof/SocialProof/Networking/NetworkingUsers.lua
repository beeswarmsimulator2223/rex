-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Networking.NetworkingUsers
-- Decompile time: 0.43 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
return (require(SocialProof.Parent.LuaSocialLibrariesDeps)).NetworkingUsers.config({roduxNetworking = require(SocialProof.Networking.myRoduxNetworking)})