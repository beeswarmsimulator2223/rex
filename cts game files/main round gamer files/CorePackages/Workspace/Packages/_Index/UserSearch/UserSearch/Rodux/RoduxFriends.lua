-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Rodux.RoduxFriends
-- Decompile time: 0.82 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
return (require(UserSearch.Parent.RoduxFriends)).config({keyPath = (require(UserSearch.Common.Constants)).RODUX_KEY .. ".Friends"})