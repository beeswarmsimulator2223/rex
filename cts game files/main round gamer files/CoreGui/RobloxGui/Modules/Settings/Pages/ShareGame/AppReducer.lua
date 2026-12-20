-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.AppReducer
-- Decompile time: 2.12 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local ReducerDependencies = require(CorePackages.Workspace.Packages.NotificationsCommon).ReducerDependencies
local PlaceInfosReducer = require(CorePackages.Workspace.Packages.PlaceInfoRodux).Reducers.PlaceInfosReducer
local UserReducer = require(CorePackages.Workspace.Packages.UserLib).Reducers.UserReducer
local Friends = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Reducers.Friends
local FriendCount = require(CorePackages.Workspace.Packages.LegacyFriendsRodux).Reducers.FriendCount
local FFlagRemoveUnusedFriendCountRoduxSlice = require(CorePackages.Workspace.Packages.SharedFlags).FFlagRemoveUnusedFriendCountRoduxSlice
local ConversationsSearch = require(ShareGame.Reducers.ConversationsSearch)
local DeviceInfo = require(ShareGame.Reducers.DeviceInfo)
local Invites = require(ShareGame.Reducers.Invites)
local GameInfo = require(ShareGame.Reducers.GameInfo)
local Page = require(ShareGame.Reducers.Page)
local Toasts = require(ShareGame.Reducers.Toasts)
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux
local u82 = ReducerDependencies.RoduxNetworking.installReducer()
local u84 = ShareLinksRodux.installReducer()

return function(a1, a2)
    -- Line: 27
    -- upvalues: ConversationsSearch (val), DeviceInfo (val), Invites (val), Page (val), PlaceInfosReducer (val)
    -- upvalues: Toasts (val), UserReducer (val), Friends (val), FFlagRemoveUnusedFriendCountRoduxSlice (val)
    -- upvalues: FriendCount (val), u84 (val), GameInfo (val), u82 (val)
    local v1 = a1 or {}
    return {
        ConversationsSearch = ConversationsSearch(v1.ConversationsSearch, a2),
        DeviceInfo = DeviceInfo(v1.DeviceInfo, a2),
        Invites = Invites(v1.Invites, a2),
        Page = Page(v1.Page, a2),
        PlaceInfos = PlaceInfosReducer(v1.PlaceInfos, a2),
        Toasts = Toasts(v1.Toasts, a2),
        Users = UserReducer(v1.Users, a2),
        Friends = Friends(v1.Friends, a2),
        FriendCount = if not FFlagRemoveUnusedFriendCountRoduxSlice then FriendCount(v1.FriendCount, a2) else nil,
        ShareLinks = u84(v1.ShareLinks, a2),
        GameInfo = GameInfo(v1.GameInfo, a2),
        NetworkStatus = u82(v1.NetworkStatus, a2),
    }
end