-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.State.Reducers.GameInviteReducer
-- Decompile time: 2.10 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local Parent_2 = script.Parent
local UserReducer = require(Parent.UserLib).Reducers.UserReducer
local Rodux = require(Parent.Rodux)
local FFlagUseSignalsForGameInvitesStatus = require(Parent.SharedFlags).FFlagUseSignalsForGameInvitesStatus
local FFlagRemoveUnusedFriendCountRoduxSlice = (require(Parent.SharedFlags)).FFlagRemoveUnusedFriendCountRoduxSlice
local LegacyFriendsRodux = require(Parent.LegacyFriendsRodux)
local ReducerDependencies = require(Parent.NotificationsCommon).ReducerDependencies

return Rodux.combineReducers({
    FriendCount = if not FFlagRemoveUnusedFriendCountRoduxSlice then LegacyFriendsRodux.Reducers.FriendCount else nil,
    GameInvitesStatus = if not FFlagUseSignalsForGameInvitesStatus then (require(Parent_2.Invites)) else nil,
    Users = UserReducer,
    ShareLinks = ReducerDependencies.ShareLinksRodux.installReducer(),
    NetworkStatus = ReducerDependencies.RoduxNetworking.installReducer(),
})