-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.devDependencies
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
return {
    RoduxFriends = (require(Parent.Dev.FriendsRodux)).config({keyPath = "SocialLuaAnalytics.Friends"}),
}