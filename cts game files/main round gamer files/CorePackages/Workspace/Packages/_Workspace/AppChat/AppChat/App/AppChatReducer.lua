-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.AppChatReducer
-- Decompile time: 5.66 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GameDetailRodux = require(Parent.GameDetailRodux)
local Http = require(Parent.Http)
local PlayabilityRodux = require(Parent.PlayabilityRodux)
local Rodux = require(Parent.Rodux)
local Constants = require(Parent.SquadsCore.Constants)
local installReducer = require(Parent.SquadsCore.installReducer)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagRemoveUnusedFriendCountRoduxSlice = (require(Parent.SharedFlags)).FFlagRemoveUnusedFriendCountRoduxSlice
local FormFactorReducer = require(Parent.FormFactor).FormFactorReducer
local UserLib = require(Parent.UserLib)
local GameDetailReducer = GameDetailRodux.GameDetails.GameDetailReducer
local FetchingStatus = Http.Reducers.FetchingStatus
local UserReducer = UserLib.Reducers.UserReducer
local LocalUserIdReducer = UserLib.Reducers.LocalUserIdReducer
local PlayabilityStatusReducer = PlayabilityRodux.PlayabilityStatus.PlayabilityStatusReducer
local SocialBlockingModal = require(Parent.SocialBlockingModal)
local installReducer_2 = require(AppChat.installReducer)
local ScreenSize = require(AppChat.installReducer.ScreenSize)
local FriendCount = (require(Parent.LegacyFriendsRodux)).Reducers.FriendCount
local PlayerContextualMenu = require(Parent.PlayerContextualMenu)
local SquadLocation = require(Parent.SquadsCore.Enums).SquadLocation
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local combineReducers = Rodux.combineReducers
local v1 = {
    PlayerContextualMenu = PlayerContextualMenu.installReducer(),
    EventReceievers = Rodux.combineReducers({NetworkStatus = require(AppChat.Http.RoduxNetworking).installReducer()}),
    ChatAppReducer = installReducer_2(),
    FetchingStatus = FetchingStatus,
    GameDetails = GameDetailReducer,
    LocalUserId = LocalUserIdReducer,
    FriendCount = if not FFlagRemoveUnusedFriendCountRoduxSlice then FriendCount else nil,
    PlayabilityStatus = PlayabilityStatusReducer,
    ScreenSize = if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then nil else ScreenSize,
    FormFactor = FormFactorReducer,
    Users = UserReducer,
}
local RODUX_KEY = Constants.RODUX_KEY
v1[RODUX_KEY] = if not GetFFlagIsSquadEnabled() then
    nil
else
    installReducer(SquadLocation.InExperience)
v1[SocialBlockingModal.RoduxKey] = (SocialBlockingModal.installReducer())

return (combineReducers(v1))