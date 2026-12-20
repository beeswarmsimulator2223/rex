-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform
-- Decompile time: 20.38 ms

local ProfileWrapperContext = require(script.Contexts.ProfileWrapperContext)
local Enums = require(script.Common.Enums)
local Types = require(script.Common.Types)
local getProfilePlatform = require(script.Networking.getProfilePlatform)
local refreshProfilePlatformActionInfo = require(script.Networking.refreshProfilePlatformActionInfo)
local SharedFlags = require(script.Parent.SharedFlags)
local FFlagMoveInExperienceModeToEditProfile = SharedFlags.FFlagMoveInExperienceModeToEditProfile
local FFlagAddIEMProfilePage = SharedFlags.FFlagAddIEMProfilePage
local FFlagTCUpdateProfileCTAButton = SharedFlags.FFlagTCUpdateProfileCTAButton
local FFlagEnableRecentActivityInspectAndBuy = SharedFlags.FFlagEnableRecentActivityInspectAndBuy
local FFlagProfilePlatformEnableMoments = require(script.Flags.FFlagProfilePlatformEnableMoments)
local v1 = {
    ["jest.config"] = script["jest.config"],
    RoduxKey = require(script.Common.Constants).RODUX_KEY,
    installReducer = require(script.Rodux.installReducer),
    EnableCommunityProfilePageIXP = require(script.Flags.EnableCommunityProfilePageIXP),
    EventNames = require(script.Analytics.EventNames),
    LoadingStagesExtension = require(script.Analytics.LoadingStagesExtension),
    initializeProfileAnalytics = require(script.Analytics.initializeProfileAnalytics),
    ProfilePlatformNavigator = require(script.Navigation.ProfilePlatformNavigatorWithProviders),
    ProfileWrapperContext = ProfileWrapperContext,
    ProfileTypes = Enums.ProfileTypes,
    Components = Enums.Components,
}
v1.CurrentlyWearing = if not FFlagAddIEMProfilePage then
    nil
else
    require(script.Components.CurrentlyWearing)
v1.UserLists = require(script.Components.UserProfileHeader.SocialChipCountsRow.UserLists)
v1.AvatarHeadshotComponent = if not FFlagAddIEMProfilePage then
    nil
else
    require(script.Components.UserProfileHeader.AvatarHeadshotComponent)
v1.SocialChipCountsRow = if not FFlagAddIEMProfilePage then
    nil
else
    require(script.Components.UserProfileHeader.SocialChipCountsRow).SocialChipCountsRowContainer
v1.AboutDetailsSheet = require(script.Components.AboutDetailsSheet)
v1.RecentActivityInspectAndBuy = if not FFlagEnableRecentActivityInspectAndBuy then
    nil
else
    require(script.Components.RecentActivityInspectAndBuy.RecentActivityInspectAndBuyContainer)
v1.MomentsFeedPage = if not FFlagProfilePlatformEnableMoments then
    nil
else
    require(script.Components.Moments.MomentsFeedPage)
v1.useDynamicSizeMargin = if not FFlagAddIEMProfilePage then
    nil
else
    require(script.Hooks.useDynamicSizeMargin)
v1.useProfileJsonComponent = if not FFlagAddIEMProfilePage then
    nil
else
    require(script.Hooks.useProfileJsonComponent)
v1.Screens = Enums.Screens
v1.Sources = Enums.Sources
v1.DisabledReasons = Enums.DisabledReasons
v1.ProfileActions = Enums.ProfileActions
v1.getProfilePlatform = if FFlagMoveInExperienceModeToEditProfile then
    getProfilePlatform
else
    if not FFlagAddIEMProfilePage then nil else getProfilePlatform
v1.refreshProfilePlatformActionInfo = if not FFlagTCUpdateProfileCTAButton then
    nil
else
    refreshProfilePlatformActionInfo
v1.ProfilePlatformTypes = if not FFlagMoveInExperienceModeToEditProfile then nil else Types
v1.FFlagProfilePlatformEnableEditAppearanceMenu = require(script.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
v1.FFlagProfilePlatformEditBackgroundMenuItem = require(script.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
v1.FFlagProfilePlatformEnableMoments = require(script.Flags.FFlagProfilePlatformEnableMoments)
v1.FFlagProfilePlatformGracefulVisibility = require(script.Flags.FFlagProfilePlatformGracefulVisibility)

return v1