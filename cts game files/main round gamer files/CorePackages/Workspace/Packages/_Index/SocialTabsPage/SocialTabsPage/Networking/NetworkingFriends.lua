-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Networking.NetworkingFriends
-- Decompile time: 0.48 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
return (require(SocialTabsPage.Parent.FriendsNetworking)).config({roduxNetworking = require(SocialTabsPage.Networking.myRoduxNetworking)})