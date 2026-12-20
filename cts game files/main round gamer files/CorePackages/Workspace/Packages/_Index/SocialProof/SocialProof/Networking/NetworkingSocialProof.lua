-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Networking.NetworkingSocialProof
-- Decompile time: 0.70 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
return ((require(SocialProof.Parent.SocialProofNetworking)).config({roduxNetworking = require(SocialProof.Networking.myRoduxNetworking)}))