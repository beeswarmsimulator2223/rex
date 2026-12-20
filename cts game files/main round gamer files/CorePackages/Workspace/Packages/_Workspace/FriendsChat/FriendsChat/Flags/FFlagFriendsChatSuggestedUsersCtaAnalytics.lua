-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Flags.FFlagFriendsChatSuggestedUsersCtaAnalytics
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
return game:DefineFastFlag("FriendsChatSuggestedUsersCtaAnalytics", false)
    and require(Parent.SharedFlags).FFlagUserRowCtaAnalytics