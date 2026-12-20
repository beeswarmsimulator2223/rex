-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.Utils.mockFriendsState
-- Decompile time: 1.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserModel = require(Parent.UserLib).Models.UserModel
local MockUser = require(Parent.UserLib).Models.MockUser
local MockUserData = require(AppChat.Users.MockUserData)
local v1 = MockUser.new()
local v2 = MockUserData.USERS["1"]
v1.name = v2.displayName
v1.id = v2.id
v1.presence = UserModel.PresenceType.ONLINE
v1.lastLocation = v2.lastLocation
v1.isFriend = true
local v3 = MockUser.new()
local v4 = MockUserData.USERS["2"]
v3.name = v4.displayName
v3.id = v4.id
v3.presence = UserModel.PresenceType.IN_GAME
v3.lastLocation = v4.lastLocation
v3.isFriend = true
local v5 = MockUser.new()
local v6 = MockUserData.USERS["3"]
v5.name = v6.displayName
v5.id = v6.id
v5.isFriend = true

return {
    Users = {v1, v3, v5},
    ChatAppReducer = {Presence = {byUserId = MockUserData.createMockPresenceData()}},
}