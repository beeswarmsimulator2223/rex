-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations
-- Decompile time: 4.42 ms

local CorePackages = game:GetService("CorePackages")
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableInExperienceAvatarSwitcher = SharedFlags.FFlagEnableInExperienceAvatarSwitcher
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagEnableOffersPrefetch = SharedFlags.FFlagEnableOffersPrefetch
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlags.FFlagIntegrateTraversalHistoryInSideSheet
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlags.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagEnableSideSheetRobuxWidget = require(script.Parent.Flags.FFlagEnableSideSheetRobuxWidget)
local v1 = game:DefineFastFlag("SideSheetCloseOtherWindows", false)
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagAddTraversalHistory = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal.Flags.FFlagAddTraversalHistory

if v1 or FFlagKeepSideSheetOpenBesideMenu then
    require(script.closeShopAndAvatarSwitcherOnSideSheet)()
end

if FFlagKeepSideSheetOpenBesideMenu then
    require(script.registerCloseWindowBesideSideSheet)()
end

local v2 = {OverflowMenu = require(script.OverflowMenu)}
v2.AssistantBuild = if not FFlagAppNavMyStatsTab then nil else require(script.AssistantBuild)
v2.Chat = require(script.ExpChat.ChatChromeIntegration)
v2.ConnectDropdown = if not FFlagRemoveFriendsChatUnibarEntrypoints then
    require(script.Connect.ConnectIconDropdown)
else
    if not FFlagExpChatCanShowFriendsTab then require(script.Connect.ConnectIconDropdown) else nil
v2.TrustAndSafety = require(script.TrustAndSafety)
v2.DummyWindow = require(script.DummyWindow)
v2.DummyWindow2 = require(script.DummyWindow2)
v2.ToggleMic = require(script.ToggleMic)
v2.JoinVoice = require(script.JoinVoice)
v2.SelfieView = require(script.SelfieView)
v2.CapturesEntrypoint = require(script.Captures.CapturesEntrypoint)
v2.AvatarSwitcherEntryPoint = if not FFlagEnableInExperienceAvatarSwitcher then
    nil
else
    require(script.AvatarSwitcher.AvatarSwitcherEntrypoint)
v2.MusicEntrypoint = require(script.MusicUtility.MusicEntrypoint)
v2.PartyEntrypoint = require(script.Party.PartyEntrypoint)
v2.PartyMic = require(script.Party.PartyMic)
v2.VRToggleButton = if not isInExperienceUIVREnabled then
    nil
else
    if not isSpatial() then nil else require(script.VRToggleButton)
v2.VRSafeBubble = if not isInExperienceUIVREnabled then
    nil
else
    if not isSpatial() then nil else require(script.VRSafeBubble)
v2.People = require(script.Pages.People)
v2.InviteFriends = if not FFlagAddInviteFriendsIntegration then
    nil
else
    require(script.Pages.InviteFriends)
v2.Settings = require(script.Pages.Settings)
v2.Gallery = require(script.Pages.Gallery)
v2.Help = require(script.Pages.Help)
v2.TraversalHistory = if not FFlagAddTraversalHistory then
    nil
else
    if not FFlagIntegrateTraversalHistoryInSideSheet then
        nil
    else
        require(script.Pages.TraversalHistory)
v2.LeaveConfirmation = if not isSideSheetEnabled then
    nil
else
    require(script.Pages.LeaveConfirmation)
v2.RespawnConfirmation = if not isSideSheetEnabled then
    nil
else
    require(script.Pages.RespawnConfirmation)
v2.RobuxWidget = if not FFlagEnableSideSheetRobuxWidget then
    nil
else
    if not isSideSheetEnabled then nil else require(script.RobuxWidget)
v2.ShopEntrypoint = if not FFlagEnableInExperienceShop then
    nil
else
    require(script.InExperienceShop.ShopEntrypoint)
v2.InitOffersPrefetch = if not FFlagEnableOffersPrefetch then
    nil
else
    require(script.InExperienceOffers.initOffersPrefetch)
v2.SwitchServer = if not isSideSheetEnabled then
    nil
else
    if isPioneerLaunch() then
        require(script.SwitchServer)
    else
        if not FFlagShowSwitchServerButton then nil else require(script.SwitchServer)
v2.AccountUpsell = if not isPioneerLaunch() then nil else require(script.AccountUpsell)

return v2