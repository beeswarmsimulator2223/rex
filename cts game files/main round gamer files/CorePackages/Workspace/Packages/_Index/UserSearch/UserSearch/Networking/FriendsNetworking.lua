-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Networking.FriendsNetworking
-- Decompile time: 0.63 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
return ((require(UserSearch.Parent.FriendsNetworking)).config({roduxNetworking = require(UserSearch.Networking.myRoduxNetworking)}))