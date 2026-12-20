-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.shouldHideSearchBar
-- Decompile time: 0.46 ms

return function(a1) -- Line: 7; types: a1: table
    return a1.isUnderFriendCountThreshold
        and not a1.hasSearchText and not a1.isSearchBoxFocused
end