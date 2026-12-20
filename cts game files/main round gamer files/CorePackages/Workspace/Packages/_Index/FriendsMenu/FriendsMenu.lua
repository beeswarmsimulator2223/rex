-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu
-- Decompile time: 1.40 ms

local _script = script
local FFlagUpdateInvitesToUsePaginatedFriends = require(_script.Flags.FFlagUpdateInvitesToUsePaginatedFriends)

require(_script.friendsMenuModalType)

local FriendsMenuFriendsList = require(_script.Components.FriendsMenuFriendsList)
local FriendsListMsg = require(_script.Components.FriendsListMsg)
local v1 = {
    ["jest.config"] = script["jest.config"],
    EmptyFriendsList = require(script.Components.EmptyFriendsList),
    FriendsListContext = require(script.Context.FriendsListContext),
    FriendsListMsg = FriendsListMsg,
    FriendsMenuContextWrapper = require(script.Context.FriendsMenuContextWrapper),
    FriendsMenuFriendsList = FriendsMenuFriendsList,
    FriendsMenuSearch = require(script.Components.FriendsMenuSearch),
    FriendsMenuShareGameInviteLink = require(script.Components.FriendsMenuShareGameInviteLink),
    InviteFriendContext = require(script.Context.InviteFriendContext),
    InviteCallbackContext = require(script.Context.InviteCallbackContext),
}
local FriendsListContextProvider2 = if not FFlagUpdateInvitesToUsePaginatedFriends then
    require(script.Context.FriendsListContextProvider)
else
    require(script.Context.FriendsListContextProvider2)
v1.FriendsListContextProvider = FriendsListContextProvider2
v1.InviteStatus = require(script.Constants).InviteStatus
v1.FriendMenuType = require(script.Enums.FriendMenuType)
v1.SelectedUsersContext = require(script.Context.SelectedUsersContext)
v1.SelectedUsersScroller = require(script.Components.SelectedUsersScroller)

return v1