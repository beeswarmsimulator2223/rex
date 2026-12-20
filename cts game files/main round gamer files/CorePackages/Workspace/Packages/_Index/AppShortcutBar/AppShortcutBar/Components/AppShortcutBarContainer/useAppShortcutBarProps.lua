-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcutBarContainer.useAppShortcutBarProps
-- Decompile time: 40.25 ms

local UserInputService = game:GetService("UserInputService")
local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

require(AppShortcutBar.Components.AppShortcutBar)

local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local Responsive = require(Parent.Responsive)
local useHeldProgressByEvent = require(AppShortcutBar.Hooks.AppShortcutBarContext).useHeldProgressByEvent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLastInputMethod = require(Parent.FocusNavigationUtils).useLastInputMethod
local useDesignTokens = require(Parent.Style).useDesignTokens
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useSignalState = require(Parent.SignalsReact).useSignalState
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local useIsRealGamepadConnected = require(Parent.RoactUtils).Hooks.useIsRealGamepadConnected
local useExternalEvent = require(Parent.RoactUtils).Hooks.useExternalEvent
local Display = require(Parent.Display)
local u85 = game:DefineFastFlag("NoShortcutBarWithTvRemote", false)
local FFlagStickyShortcutBarTvRemoteWithGamepad = require(AppShortcutBar.Flags).FFlagStickyShortcutBarTvRemoteWithGamepad
local FFlagShortcutBarPlatformGamepadIcons = require(AppShortcutBar.Flags).FFlagShortcutBarPlatformGamepadIcons
local SharedFlags = require(Parent.SharedFlags)
local FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad = SharedFlags.FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad
local FFlagAXMigrateEmoteMenuFromRoactGamepad = SharedFlags.FFlagAXMigrateEmoteMenuFromRoactGamepad
local FFlagAXMigrateAdjustAccessoryViewToFocusNavigation = SharedFlags.FFlagAXMigrateAdjustAccessoryViewToFocusNavigation
local FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation = SharedFlags.FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation
local FFlagLuaAppResponsiveEnginePreferredInput = SharedFlags.FFlagLuaAppResponsiveEnginePreferredInput
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlags.FFlagEnableStickyShortcutBarOnAllPlatforms
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local u105 = {
    [Enum.KeyCode.Thumbstick1] = {
        vertical = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Vertical.png",
        horizontal = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Horizontal.png",
    },
}
u105[Enum.KeyCode.Thumbstick2] = {
    vertical = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Vertical.png",
    horizontal = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Horizontal.png",
}
local u110 = {
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonL3,
    Enum.KeyCode.ButtonR3,
    Enum.KeyCode.Thumbstick1,
    Enum.KeyCode.Thumbstick2,
    Enum.KeyCode.ButtonStart,
    Enum.KeyCode.Slash,
    Enum.KeyCode.Escape,
    Enum.KeyCode.LeftBracket,
    Enum.KeyCode.PageUp,
    Enum.KeyCode.RightBracket,
    Enum.KeyCode.PageDown,
}
local u125 = {
    FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest,
    FocusNavigationEventNameEnum.HoldToAcceptFriendRequest,
    FocusNavigationEventNameEnum.HoldToAddFriend,
    FocusNavigationEventNameEnum.HoldToJoinEvent,
    FocusNavigationEventNameEnum.HoldToUnfollowEvent,
    FocusNavigationEventNameEnum.HoldToNotifyMe,
    FocusNavigationEventNameEnum.HoldToPlay,
    FocusNavigationEventNameEnum.HoldToJoinFriend,
    FocusNavigationEventNameEnum.Play,
    FocusNavigationEventNameEnum.Search,
    FocusNavigationEventNameEnum.SeeAll,
    FocusNavigationEventNameEnum.DisplayStatsAndInfo,
    FocusNavigationEventNameEnum.AcceptFriendRequest,
    FocusNavigationEventNameEnum.AddFriend,
    FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest,
    FocusNavigationEventNameEnum.IgnoreFriendRequest,
    FocusNavigationEventNameEnum.ViewProfile,
    FocusNavigationEventNameEnum.OpenQuickMenu,
    FocusNavigationEventNameEnum.NavigateBack,
    FocusNavigationEventNameEnum.ScrollUp,
    FocusNavigationEventNameEnum.ScrollDown,
}

table.insert(u125, FocusNavigationEventNameEnum.Confirm)
table.insert(u125, FocusNavigationEventNameEnum.SelectItem)
table.insert(u125, FocusNavigationEventNameEnum.OpenItemDetailsPage)
table.insert(u125, FocusNavigationEventNameEnum.ToggleTryOnManager)

if FFlagEnableSplitPane then
    table.insert(u125, FocusNavigationEventNameEnum.CollapseAvatar)
    table.insert(u125, FocusNavigationEventNameEnum.ExpandAvatar)
end

local u171 = {
    [Enum.KeyCode.ButtonA] = true,
    [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.ButtonX] = true,
    [Enum.KeyCode.ButtonY] = true,
    [Enum.KeyCode.ButtonL1] = true,
    [Enum.KeyCode.ButtonL2] = true,
    [Enum.KeyCode.ButtonL3] = true,
    [Enum.KeyCode.ButtonR1] = true,
    [Enum.KeyCode.ButtonR2] = true,
    [Enum.KeyCode.ButtonR3] = true,
    [Enum.KeyCode.ButtonSelect] = true,
    [Enum.KeyCode.ButtonStart] = true,
    [Enum.KeyCode.DPadDown] = true,
    [Enum.KeyCode.DPadLeft] = true,
    [Enum.KeyCode.DPadRight] = true,
    [Enum.KeyCode.DPadUp] = true,
    [Enum.KeyCode.Thumbstick1] = true,
    [Enum.KeyCode.Thumbstick2] = true,
}
local u208 = {
    [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.ButtonL1] = true,
    [Enum.KeyCode.ButtonR1] = true,
}
local u215 = {
    [Enum.KeyCode.ButtonA] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png",
    [Enum.KeyCode.ButtonB] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png",
    [Enum.KeyCode.ButtonY] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonY.png",
    [Enum.KeyCode.ButtonX] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png",
    [Enum.KeyCode.ButtonL3] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonL3.png",
    [Enum.KeyCode.ButtonR3] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonR3.png",
    [Enum.KeyCode.Thumbstick1] = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick1Directional.png",
    [Enum.KeyCode.Thumbstick2] = "rbxasset://textures/ui/Controls/DesignSystem/Thumbstick2Directional.png",
    [Enum.KeyCode.ButtonStart] = "rbxasset://textures/ui/Controls/DesignSystem/ButtonStart.png",
}
local v1 = {}
local ButtonA = Enum.KeyCode.ButtonA
v1[ButtonA] = (UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA))
local u241 = {}
local ButtonY = Enum.KeyCode.ButtonY
local v2 = {}
v2[FocusNavigationEventNameEnum.Search] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.DisplayStatsAndInfo] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.OpenLayeredClothingSortResetPrompt] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.OpenLayeredMakeupSortResetPrompt] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.SortAndFiltersReset] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.WearAfterPurchase] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.FormPeekViewReset] = u215[Enum.KeyCode.ButtonY]
local AdjustAccessoryViewReset = FocusNavigationEventNameEnum.AdjustAccessoryViewReset
v2[AdjustAccessoryViewReset] = if not FFlagAXMigrateAdjustAccessoryViewToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonY]
local ManageOutfitsRename = FocusNavigationEventNameEnum.ManageOutfitsRename
v2[ManageOutfitsRename] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.OpenItemDetailsPeekView] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.CloseItemDetailsPeekView] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.ToggleTryOn] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.ToggleTryOnManager] = u215[Enum.KeyCode.ButtonY]
v2[FocusNavigationEventNameEnum.RemoveClothingTile] = u215[Enum.KeyCode.ButtonY]
u241[ButtonY] = v2
local ButtonX = Enum.KeyCode.ButtonX
v2 = {}
v2[FocusNavigationEventNameEnum.Play] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.SeeAll] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.AcceptFriendRequest] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.AddFriend] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.OpenBuyCatalogItemPrompt] = u215[Enum.KeyCode.ButtonX]
local OpenItemDetailsPage_2 = FocusNavigationEventNameEnum.OpenItemDetailsPage
v2[OpenItemDetailsPage_2] = if not FFlagAXMigrateEmoteMenuFromRoactGamepad then
    nil
else
    u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.SortAndFiltersApply] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.SaveAsCharacter] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.FormPeekViewApply] = u215[Enum.KeyCode.ButtonX]
local ManageOutfitsDelete = FocusNavigationEventNameEnum.ManageOutfitsDelete
v2[ManageOutfitsDelete] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.OpenItemDetailsPrompt] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.UpdateOutfit] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.IgnoreFriendRequest] = u215[Enum.KeyCode.ButtonX]
v2[FocusNavigationEventNameEnum.ViewProfile] = u215[Enum.KeyCode.ButtonX]
u241[ButtonX] = v2
local ButtonA_3 = Enum.KeyCode.ButtonA
v2 = {}
local PlayVideo = FocusNavigationEventNameEnum.PlayVideo
v2[PlayVideo] = if not FFlagLuaAppMediaGalleryGamepadSupport then
    nil
else
    u215[Enum.KeyCode.ButtonA]
local PauseVideo = FocusNavigationEventNameEnum.PauseVideo
v2[PauseVideo] = if not FFlagLuaAppMediaGalleryGamepadSupport then
    nil
else
    u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToAddFriend] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToJoinEvent] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToNotifyMe] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToPlay] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.HoldToJoinFriend] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.SelectItem] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.SlotEmote] = u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.UnslotEmote] = u215[Enum.KeyCode.ButtonA]
local EquipSlotsSelectSlot = FocusNavigationEventNameEnum.EquipSlotsSelectSlot
v2[EquipSlotsSelectSlot] = if not FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad then
    nil
else
    u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.Confirm] = u215[Enum.KeyCode.ButtonA]
local SelectOutfit = FocusNavigationEventNameEnum.SelectOutfit
v2[SelectOutfit] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonA]
local UnselectOutfit = FocusNavigationEventNameEnum.UnselectOutfit
v2[UnselectOutfit] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonA]
v2[FocusNavigationEventNameEnum.SelectClothingTile] = u215[Enum.KeyCode.ButtonA]
u241[ButtonA_3] = v2
local ButtonB = Enum.KeyCode.ButtonB
v2 = {}
v2[FocusNavigationEventNameEnum.CancelAndReset] = u215[Enum.KeyCode.ButtonB]
u241[ButtonB] = v2
local ButtonR3 = Enum.KeyCode.ButtonR3
v2 = {}
v2[FocusNavigationEventNameEnum.ExitAvatarFullView] = u215[Enum.KeyCode.ButtonR3]
v2[FocusNavigationEventNameEnum.Fullscreen] = u215[Enum.KeyCode.ButtonR3]
v2[FocusNavigationEventNameEnum.ExitFullscreen] = u215[Enum.KeyCode.ButtonR3]
local CollapseAvatar_2 = FocusNavigationEventNameEnum.CollapseAvatar
v2[CollapseAvatar_2] = if not FFlagEnableSplitPane then nil else u215[Enum.KeyCode.ButtonR3]
local ExpandAvatar_2 = FocusNavigationEventNameEnum.ExpandAvatar
v2[ExpandAvatar_2] = if not FFlagEnableSplitPane then nil else u215[Enum.KeyCode.ButtonR3]
u241[ButtonR3] = v2
local ButtonL3 = Enum.KeyCode.ButtonL3
v2 = {}
v2[FocusNavigationEventNameEnum.OpenCatalogContextMenu] = u215[Enum.KeyCode.ButtonL3]
v2[FocusNavigationEventNameEnum.OpenItemDetailsPage] = u215[Enum.KeyCode.ButtonL3]
local ManageOutfitsToggleMultiSelect = FocusNavigationEventNameEnum.ManageOutfitsToggleMultiSelect
v2[ManageOutfitsToggleMultiSelect] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonL3]
local ManageOutfitsCancelMultiSelect = FocusNavigationEventNameEnum.ManageOutfitsCancelMultiSelect
v2[ManageOutfitsCancelMultiSelect] = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    u215[Enum.KeyCode.ButtonL3]
v2[FocusNavigationEventNameEnum.OpenEditorDetailsPage] = u215[Enum.KeyCode.ButtonL3]
v2[FocusNavigationEventNameEnum.Mute] = u215[Enum.KeyCode.ButtonL3]
v2[FocusNavigationEventNameEnum.Unmute] = u215[Enum.KeyCode.ButtonL3]
u241[ButtonL3] = v2
local ButtonStart = Enum.KeyCode.ButtonStart
v2 = {}
v2[FocusNavigationEventNameEnum.OpenQuickMenu] = u215[Enum.KeyCode.ButtonStart]
u241[ButtonStart] = v2
local Thumbstick1 = Enum.KeyCode.Thumbstick1
v2 = {}
v2[FocusNavigationEventNameEnum.PanAvatar] = u215[Enum.KeyCode.Thumbstick1]
v2[FocusNavigationEventNameEnum.MoveClothingTile] = u215[Enum.KeyCode.Thumbstick1]
u241[Thumbstick1] = v2
local Thumbstick2 = Enum.KeyCode.Thumbstick2
v2 = {}
v2[FocusNavigationEventNameEnum.RotateAndZoomAvatar] = u215[Enum.KeyCode.Thumbstick2]
u241[Thumbstick2] = v2
local u598 = {}
local ButtonA_4 = Enum.KeyCode.ButtonA
local v3 = {}
v3[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToAddFriend] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToJoinEvent] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToNotifyMe] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToPlay] = v1[Enum.KeyCode.ButtonA]
v3[FocusNavigationEventNameEnum.HoldToJoinFriend] = v1[Enum.KeyCode.ButtonA]
u598[ButtonA_4] = v3
local u638 = {
    [FocusNavigationEventNameEnum.Fullscreen] = "Feature.ExperienceDetails.Action.FullScreen",
    [FocusNavigationEventNameEnum.ExitFullscreen] = "Feature.ExperienceDetails.Action.ExitFullScreen",
    [FocusNavigationEventNameEnum.Mute] = "Feature.ExperienceDetails.Action.Mute",
    [FocusNavigationEventNameEnum.Unmute] = "Feature.ExperienceDetails.Action.Unmute",
}
local v4 = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else "Feature.GameDetails.Action.PlayVideo"
u638[FocusNavigationEventNameEnum.PlayVideo] = v4
v4 = if not FFlagLuaAppMediaGalleryGamepadSupport then nil else "Feature.GameDetails.Action.PauseVideo"
u638[FocusNavigationEventNameEnum.PauseVideo] = v4
u638[FocusNavigationEventNameEnum.Search] = "CommonUI.Features.Label.ControllerBar.Search"
u638[FocusNavigationEventNameEnum.SeeAll] = "Feature.Home.ActionSeeAll"
u638[FocusNavigationEventNameEnum.Play] = "Common.VisitGame.Label.Play"
u638[FocusNavigationEventNameEnum.DisplayStatsAndInfo] = "Feature.GameDetails.Label.LearnMore"
u638[FocusNavigationEventNameEnum.HoldToPlay] = "CommonUI.Features.Label.ControllerBar.ToPlaySuffix"
u638[FocusNavigationEventNameEnum.HoldToJoinFriend] = "Feature.Profile.Action.JoinGame"
u638[FocusNavigationEventNameEnum.IgnoreTrustedFriendRequest] = "Feature.AddFriends.Action.IgnoreTrustedFriendRequest"
u638[FocusNavigationEventNameEnum.IgnoreFriendRequest] = "Feature.AddFriends.Action.IgnoreFriendRequest"
u638[FocusNavigationEventNameEnum.AcceptFriendRequest] = "CommonUI.Features.Label.AcceptFriend"
u638[FocusNavigationEventNameEnum.AddFriend] = "CommonUI.Features.Label.AddFriend"
u638[FocusNavigationEventNameEnum.HoldToAddFriend] = "CommonUI.Features.Label.AddFriend"
u638[FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = "CommonUI.Features.Label.AcceptFriend"
u638[FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = "Feature.Friends.TrustedFriend.AcceptTrustedRequest"
u638[FocusNavigationEventNameEnum.HoldToJoinEvent] = "Feature.VirtualEvents.JoinEvent"
u638[FocusNavigationEventNameEnum.HoldToUnfollowEvent] = "Feature.VirtualEvents.UnfollowEvent"
u638[FocusNavigationEventNameEnum.HoldToNotifyMe] = "Feature.VirtualEvents.NotifyMe"
u638[FocusNavigationEventNameEnum.OpenQuickMenu] = "Feature.Catalog.Heading.QuickMenu"
u638[FocusNavigationEventNameEnum.ScrollUp] = "Feature.Accessibility.Action.ScrollUp"
u638[FocusNavigationEventNameEnum.ScrollDown] = "Feature.Accessibility.Action.ScrollDown"
u638[FocusNavigationEventNameEnum.NavigateBack] = "CommonUI.Controls.Action.Back"
u638[FocusNavigationEventNameEnum.OpenBuyCatalogItemPrompt] = "Feature.Catalog.Action.Buy"
u638[FocusNavigationEventNameEnum.OpenCatalogContextMenu] = "Feature.Catalog.Action.ItemOptions"
u638[FocusNavigationEventNameEnum.OpenItemDetailsPage] = "Feature.Catalog.Action.OpenDetails"
u638[FocusNavigationEventNameEnum.SelectItem] = "Feature.Avatar.Action.Select"
v4 = if not FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad then nil else "Feature.Avatar.Action.SelectSlot"
u638[FocusNavigationEventNameEnum.EquipSlotsSelectSlot] = v4
u638[FocusNavigationEventNameEnum.SlotEmote] = "Feature.Avatar.Action.SlotEmote"
u638[FocusNavigationEventNameEnum.UnslotEmote] = "Feature.Avatar.Action.UnslotEmote"
u638[FocusNavigationEventNameEnum.OpenEditorDetailsPage] = "Feature.Catalog.Action.OpenDetails"
u638[FocusNavigationEventNameEnum.PanAvatar] = "Feature.Avatar.Action.Pan"
u638[FocusNavigationEventNameEnum.RotateAndZoomAvatar] = "Feature.Avatar.Action.Rotate"
u638[FocusNavigationEventNameEnum.ExitAvatarFullView] = "Feature.Avatar.Action.DefaultView"
u638[FocusNavigationEventNameEnum.OpenLayeredClothingSortResetPrompt] = "CommonUI.Messages.Action.Reset"
u638[FocusNavigationEventNameEnum.OpenLayeredMakeupSortResetPrompt] = "CommonUI.Messages.Action.Reset"
u638[FocusNavigationEventNameEnum.SortAndFiltersApply] = "CommonUI.Messages.Action.Apply"
u638[FocusNavigationEventNameEnum.SortAndFiltersReset] = "CommonUI.Messages.Action.Reset"
u638[FocusNavigationEventNameEnum.SaveAsCharacter] = "Feature.Avatar.Heading.SaveCostume"
u638[FocusNavigationEventNameEnum.WearAfterPurchase] = "Feature.Avatar.Heading.WearConfirmation"
u638[FocusNavigationEventNameEnum.Confirm] = "CommonUI.Controls.Action.Confirm"
u638[FocusNavigationEventNameEnum.FormPeekViewApply] = "CommonUI.Messages.Action.Apply"
u638[FocusNavigationEventNameEnum.FormPeekViewReset] = "CommonUI.Messages.Action.Reset"
v4 = if not FFlagAXMigrateAdjustAccessoryViewToFocusNavigation then nil else "CommonUI.Messages.Action.Reset"
u638[FocusNavigationEventNameEnum.AdjustAccessoryViewReset] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.SelectMultipleItems"
u638[FocusNavigationEventNameEnum.ManageOutfitsToggleMultiSelect] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.CancelSelection"
u638[FocusNavigationEventNameEnum.ManageOutfitsCancelMultiSelect] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.Delete"
u638[FocusNavigationEventNameEnum.ManageOutfitsDelete] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.Rename"
u638[FocusNavigationEventNameEnum.ManageOutfitsRename] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.Select"
u638[FocusNavigationEventNameEnum.SelectOutfit] = v4
v4 = if not FFlagAXMigrateManageOutfitPageInputBindingsToFocusNavigation then
    nil
else
    "Feature.Avatar.Action.Unselect"
u638[FocusNavigationEventNameEnum.UnselectOutfit] = v4
u638[FocusNavigationEventNameEnum.OpenItemDetailsPeekView] = "Feature.Catalog.Action.OpenDetails"
u638[FocusNavigationEventNameEnum.CloseItemDetailsPeekView] = "Feature.Catalog.Action.CloseDetails"
u638[FocusNavigationEventNameEnum.OpenItemDetailsPrompt] = "Feature.Catalog.Action.Buy"
u638[FocusNavigationEventNameEnum.ToggleTryOn] = "Feature.Catalog.Label.TryOns"
u638[FocusNavigationEventNameEnum.UpdateOutfit] = "Feature.Avatar.Action.Update"
u638[FocusNavigationEventNameEnum.ToggleTryOnManager] = "Feature.Catalog.Label.TryOns"
u638[FocusNavigationEventNameEnum.SelectClothingTile] = "Feature.Avatar.Action.Select"
u638[FocusNavigationEventNameEnum.MoveClothingTile] = "Feature.Avatar.Title.Move"
u638[FocusNavigationEventNameEnum.RemoveClothingTile] = "Feature.Catalog.Action.Remove"
u638[FocusNavigationEventNameEnum.CancelAndReset] = "Feature.Catalog.Action.Cancel"
u638[FocusNavigationEventNameEnum.ViewProfile] = "Feature.Profile.Action.ViewProfile"
v4 = if not FFlagEnableSplitPane then nil else "Feature.SplitPane.Label.CollapseAvatar"
u638[FocusNavigationEventNameEnum.CollapseAvatar] = v4
v4 = if not FFlagEnableSplitPane then nil else "Feature.SplitPane.Label.ExpandAvatar"
u638[FocusNavigationEventNameEnum.ExpandAvatar] = v4
local u888 = {
    [FocusNavigationEventNameEnum.HoldToPlay] = "Common.VisitGame.Label.Play",
    [FocusNavigationEventNameEnum.HoldToJoinFriend] = "Feature.Profile.Action.JoinGame",
}
local u894 = {[FocusNavigationEventNameEnum.HoldToPlay] = "CommonUI.Features.Label.ControllerBar.HoldPrefix"}
local u897 = {
    [FocusNavigationEventNameEnum.HoldToAcceptTrustedFriendRequest] = true,
    [FocusNavigationEventNameEnum.HoldToAcceptFriendRequest] = true,
    [FocusNavigationEventNameEnum.HoldToAddFriend] = true,
    [FocusNavigationEventNameEnum.HoldToJoinEvent] = true,
    [FocusNavigationEventNameEnum.HoldToUnfollowEvent] = true,
    [FocusNavigationEventNameEnum.HoldToNotifyMe] = true,
    [FocusNavigationEventNameEnum.HoldToPlay] = true,
    [FocusNavigationEventNameEnum.HoldToJoinFriend] = true,
}

local function applyPlatformGamepadIcon(a1, a2, a3) -- Line: 396; types: a1: table, a3: table
    local v1 = a3[a2]

    if v1 then
        a1.icon = v1
        a1.isPlatformIcon = true
    end
end

local function getLegacyInputBindings(a1, a2, a3, a4)
    -- Line: 408
    -- upvalues: u105 (val), u215 (val), FFlagShortcutBarPlatformGamepadIcons (val)
    -- types: a4: table?
    if a2.axes then
        local vertical = a2.axes.vertical
        local horizontal = a2.axes.horizontal
        local v1 = u105[a1]
        local v2 = {}

        if vertical then
            table.insert(
                v2,
                {icon = v1.vertical, text = a3:Format(vertical.key)}
            )
        end

        if horizontal then
            table.insert(
                v2,
                {icon = v1.horizontal, text = a3:Format(horizontal.key)}
            )
        end

        return v2
    end

    if not a2.key then
        return {}
    end

    local v3 = {icon = u215[a1], text = a3:Format(a2.key)}

    if FFlagShortcutBarPlatformGamepadIcons and a4 then
        local v4 = a4[a1]

        if v4 then
            v3.icon = v4
            v3.isPlatformIcon = true
        end
    end

    return {v3}
end

local function selectRoactGamepadBindings(a1) -- Line: 449
    if a1.GamepadBottomBar then
        return a1.GamepadBottomBar.boundInputs
    end

    return nil
end

local function getPlatformGamepadImages() -- Line: 453; upvalues: u215 (val), UserInputService (val)
    local ImageForKeyCode
    local v1 = {}

    for i in u215 do
        if i ~= Enum.KeyCode.Thumbstick1 and i ~= Enum.KeyCode.Thumbstick2 then
            ImageForKeyCode = UserInputService:GetImageForKeyCode(i)

            if ImageForKeyCode ~= "" then
                v1[i] = ImageForKeyCode
            end
        end
    end

    return v1
end

local function usePlatformGamepadImages()
    -- Line: 469
    -- upvalues: React (val), getPlatformGamepadImages (val), useExternalEvent (val), UserInputService (val)
    local v1, u4 = React.useState(getPlatformGamepadImages)
    local v2 = React.useCallback(
        function() -- Line: 472; upvalues: u4 (val), getPlatformGamepadImages (upval)
            u4((getPlatformGamepadImages()))
        end,
        {}
    )

    useExternalEvent(UserInputService.GamepadConnected, v2)
    useExternalEvent(UserInputService.GamepadDisconnected, v2)

    return v1
end

local function getGamepadItems(a1, a2, a3, a4, a5, a6)
    -- Line: 482
    -- upvalues: u110 (val), u171 (val), u208 (val), getLegacyInputBindings (val), u241 (val), u598 (val), u888 (val)
    -- upvalues: u638 (val), u894 (val), u897 (val), FFlagShortcutBarPlatformGamepadIcons (val)
    -- upvalues: FocusNavigationEventNameEnum (val), u215 (val)
    -- types: a6: table?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
    local v17 = {}
    local v18 = u110
    local v19 = nil
    local v20 = nil
    local v21, v22, v23, v24, v25, v26 = a5, a1, a3, a6, a4, a2

    for i, j in v18, v19, v20 do
        if u171[j] then
            if not v25 then
                if not v25 then
                    v1 = v22[j]

                    if v1 then
                        v2 = u241[j]
                        v3 = if not v21 then nil else u598[j]
                        v4 = if not v21 then nil else if not v2 then nil else v2[v1]
                        v5 = if not v21 then nil else if not v3 then nil else v3[v1]
                        v6 = if not v21 then if not v2 then nil else v2[v1] else v5 or v4
                        v7 = if not v21 then nil else u888[v1]
                        v8 = u638[v1]
                        v9 = if not v21 then u638[v1] else v7 or v8
                        v10 = if not v9 then nil else v23:Format(v9)
                        v11 = u894[v1]
                        v12 = if not v11 then nil else v23:Format(v11)
                        v13 = v26[v1]
                        v14 = u897[v1]

                        if v6 and v10 then
                            v15 = {
                                icon = v6,
                                text = v10,
                                actionText = if not v21 then v12 else nil,
                                progress = v13,
                                hasProgress = v14,
                                inputKeyCode = if not v21 then nil else j,
                                eventName = if not v21 then nil else v1,
                            }

                            if FFlagShortcutBarPlatformGamepadIcons and v24 then
                                v16 = v24[j]

                                if v16 then
                                    v15.icon = v16
                                    v15.isPlatformIcon = true
                                end
                            end

                            table.insert(v17, v15)
                        end
                    end
                elseif not u208[j] then
                    v1 = v25[j]

                    if v1 then
                        for k, n in (getLegacyInputBindings(j, v1, v23, v24)) do
                            table.insert(v17, n)
                        end
                    end

                    v1 = v22[j]

                    if v1 then
                        v2 = u241[j]
                        v3 = if not v21 then nil else u598[j]
                        v4 = if not v21 then nil else if not v2 then nil else v2[v1]
                        v5 = if not v21 then nil else if not v3 then nil else v3[v1]
                        v6 = if not v21 then if not v2 then nil else v2[v1] else v5 or v4
                        v7 = if not v21 then nil else u888[v1]
                        v8 = u638[v1]
                        v9 = if not v21 then u638[v1] else v7 or v8
                        v10 = if not v9 then nil else v23:Format(v9)
                        v11 = u894[v1]
                        v12 = if not v11 then nil else v23:Format(v11)
                        v13 = v26[v1]
                        v14 = u897[v1]

                        if v6 and v10 then
                            v15 = {
                                icon = v6,
                                text = v10,
                                actionText = if not v21 then v12 else nil,
                                progress = v13,
                                hasProgress = v14,
                                inputKeyCode = if not v21 then nil else j,
                                eventName = if not v21 then nil else v1,
                            }

                            if FFlagShortcutBarPlatformGamepadIcons and v24 then
                                v16 = v24[j]

                                if v16 then
                                    v15.icon = v16
                                    v15.isPlatformIcon = true
                                end
                            end

                            table.insert(v17, v15)
                        end
                    end
                end
            elseif not u208[j] then
                if not v25 then
                    v1 = v22[j]

                    if v1 then
                        v2 = u241[j]
                        v3 = if not v21 then nil else u598[j]
                        v4 = if not v21 then nil else if not v2 then nil else v2[v1]
                        v5 = if not v21 then nil else if not v3 then nil else v3[v1]
                        v6 = if not v21 then if not v2 then nil else v2[v1] else v5 or v4
                        v7 = if not v21 then nil else u888[v1]
                        v8 = u638[v1]
                        v9 = if not v21 then u638[v1] else v7 or v8
                        v10 = if not v9 then nil else v23:Format(v9)
                        v11 = u894[v1]
                        v12 = if not v11 then nil else v23:Format(v11)
                        v13 = v26[v1]
                        v14 = u897[v1]

                        if v6 and v10 then
                            v15 = {
                                icon = v6,
                                text = v10,
                                actionText = if not v21 then v12 else nil,
                                progress = v13,
                                hasProgress = v14,
                                inputKeyCode = if not v21 then nil else j,
                                eventName = if not v21 then nil else v1,
                            }

                            if FFlagShortcutBarPlatformGamepadIcons and v24 then
                                v16 = v24[j]

                                if v16 then
                                    v15.icon = v16
                                    v15.isPlatformIcon = true
                                end
                            end

                            table.insert(v17, v15)
                        end
                    end
                elseif not u208[j] then
                    v1 = v25[j]

                    if v1 then
                        for m, i5 in (getLegacyInputBindings(j, v1, v23, v24)) do
                            table.insert(v17, i5)
                        end
                    end

                    v1 = v22[j]

                    if v1 then
                        v2 = u241[j]
                        v3 = if not v21 then nil else u598[j]
                        v4 = if not v21 then nil else if not v2 then nil else v2[v1]
                        v5 = if not v21 then nil else if not v3 then nil else v3[v1]
                        v6 = if not v21 then if not v2 then nil else v2[v1] else v5 or v4
                        v7 = if not v21 then nil else u888[v1]
                        v8 = u638[v1]
                        v9 = if not v21 then u638[v1] else v7 or v8
                        v10 = if not v9 then nil else v23:Format(v9)
                        v11 = u894[v1]
                        v12 = if not v11 then nil else v23:Format(v11)
                        v13 = v26[v1]
                        v14 = u897[v1]

                        if v6 and v10 then
                            v15 = {
                                icon = v6,
                                text = v10,
                                actionText = if not v21 then v12 else nil,
                                progress = v13,
                                hasProgress = v14,
                                inputKeyCode = if not v21 then nil else j,
                                eventName = if not v21 then nil else v1,
                            }

                            if FFlagShortcutBarPlatformGamepadIcons and v24 then
                                v16 = v24[j]

                                if v16 then
                                    v15.icon = v16
                                    v15.isPlatformIcon = true
                                end
                            end

                            table.insert(v17, v15)
                        end
                    end
                end
            end
        end
    end

    if v21 then
        v18 = v22[Enum.KeyCode.ButtonB]

        if v18 == FocusNavigationEventNameEnum.NavigateBack then
            v19 = {
                icon = u215[Enum.KeyCode.ButtonB],
                text = v23:Format(u638[v18]),
                inputKeyCode = Enum.KeyCode.ButtonB,
                eventName = v18,
            }

            if FFlagShortcutBarPlatformGamepadIcons and v24 then
                local v27 = v24[Enum.KeyCode.ButtonB]

                if v27 then
                    v19.icon = v27
                    v19.isPlatformIcon = true
                end
            end

            table.insert(v17, v19)
        end
    end

    return v17
end

local function getKeyboardItems(a1, a2, a3, a4)
    -- Line: 574
    -- upvalues: u171 (val), u125 (val), u638 (val), u894 (val), u897 (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}

    for i, j in a1 do
        if not u171[i] then
            if typeof(v9[j]) ~= "table" then
                v9[j] = {i}
            else
                table.insert(v9[j], i)
            end
        end
    end

    local v10 = nil
    local v11 = nil
    local v12, v13, v14 = a3, a2, a4

    for k, n in u125, v10, v11 do
        v1 = v9[n]

        if v1 then
            v2 = u638[n]
            v3 = if not v2 then nil else v12:Format(v2)
            v4 = u894[n]
            v5 = if not v4 then nil else v12:Format(v4)
            v6 = v13[n]
            v7 = u897[n]

            if v3 then
                table.insert(
                    v8,
                    {
                        icon = v1,
                        text = v3,
                        actionText = if not v14 then v5 else nil,
                        progress = v6,
                        hasProgress = v7,
                        inputKeyCode = if not v14 then nil else v1[1],
                        eventName = if not v14 then nil else n,
                    }
                )
            end
        end
    end

    return v8
end

local function useShortcutBarFrameProps()
    -- Line: 619
    -- upvalues: useDesignTokens (val), useSignalState (val), Display (val)
    local v1 = useDesignTokens()
    local v2 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)

    return {
        Position = UDim2.new(0.5, 0, 1, if not v1 then 0 else -v1.Size.Size_200 + v2.bottom),
        AnchorPoint = Vector2.new(0.5, 1),
    }
end

local function useShortcutBarItems()
    -- Line: 635
    -- upvalues: ReactFocusNavigation (val), React (val), LocalizationRoactContext (val), useHeldProgressByEvent (val)
    -- upvalues: useLastInputMethod (val), FFlagLuaAppResponsiveEnginePreferredInput (val), Responsive (val), u85 (val)
    -- upvalues: useIsTvRemoteDevice (val), FFlagStickyShortcutBarTvRemoteWithGamepad (val)
    -- upvalues: useIsRealGamepadConnected (val), FFlagShortcutBarPlatformGamepadIcons (val)
    -- upvalues: usePlatformGamepadImages (val), useSelector (val), selectRoactGamepadBindings (val), useAppPolicy (val)
    -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatforms (val), getGamepadItems (val), getKeyboardItems (val)
    local v1 = ReactFocusNavigation.useActiveEventMap()
    local v2 = React.useContext(LocalizationRoactContext)
    local v3 = useHeldProgressByEvent()
    local v4 = useLastInputMethod()
    local v5 = if not FFlagLuaAppResponsiveEnginePreferredInput then
        nil
    else
        Responsive.usePreferredInput()
    local v6 = if not u85 then nil else useIsTvRemoteDevice()
    local v7 = if not FFlagStickyShortcutBarTvRemoteWithGamepad then false else useIsRealGamepadConnected()
    local v8 = if not FFlagShortcutBarPlatformGamepadIcons then nil else usePlatformGamepadImages()
    local v9 = useSelector(selectRoactGamepadBindings)
    local v10 = useAppPolicy(function(a1) -- Line: 651
        return a1.getStickyShortcutBarEnabled()
    end)
        or FFlagEnableStickyShortcutBarOnAllPlatforms

    if FFlagShortcutBarPlatformGamepadIcons and not v10 then
        v8 = nil
    end

    if not (if not FFlagLuaAppResponsiveEnginePreferredInput then
        v4 == "Gamepad"
    else
        v5 == Responsive.Input.Directional) then
        return (getKeyboardItems(v1, v3, v2, v10))
    end

    if v6 and not v7 then
        return {}
    end

    return (getGamepadItems(v1, v3, v2, v9, v10, v8))
end

function useAppShortcutBarProps()
    -- Line: 683
    -- upvalues: useShortcutBarFrameProps (val), useShortcutBarItems (val), Cryo (val)
    return Cryo.Dictionary.union(
        useShortcutBarFrameProps(),
        {items = useShortcutBarItems()}
    )
end

return useAppShortcutBarProps