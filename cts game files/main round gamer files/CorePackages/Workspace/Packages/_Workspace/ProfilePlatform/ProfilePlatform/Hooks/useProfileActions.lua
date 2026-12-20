-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileActions
-- Decompile time: 47.09 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Navigation = require(Parent.Navigation)
local SocialExperienceJoin = require(Parent.SocialExperienceJoin)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableFriendsWidgetDeepLink = SharedFlags.FFlagEnableFriendsWidgetDeepLink
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useNavigation = Navigation.useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local ProfileShareLinks = require(Parent.ProfileShareLinks)
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useAboutSections = require(ProfilePlatform.Hooks.useAboutSections)
local useActionsComponentRequest = require(ProfilePlatform.Hooks.useActionsComponentRequest)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileJson = require(ProfilePlatform.Hooks.useProfileJson)
local viewerOwnsOpenCommunity = require(ProfilePlatform.Utils.viewerOwnsOpenCommunity)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileShareLink = ProfileShareLinks.Hooks.useProfileShareLink
local useShortUrl = ProfileShareLinks.Hooks.useShortUrl
local useGetOrGenerateLinkUrl = ProfileShareLinks.Hooks.useGetOrGenerateLinkUrl
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local useIsCallButtonDisabled = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(Parent.FriendsCalling.useIsCallButtonDisabled)
local FFlagProfilePlatformAddTC = SharedFlags.FFlagProfilePlatformAddTC
local FFlagEnablePlatformProfileContextualMenuOption = require(Parent.SharedFlags).FFlagEnablePlatformProfileContextualMenuOption
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local FFlagProfilePlatformRefreshActionsRespectPolicies = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local FFlagProfilePlatformEnableCurrencyTransfer = SharedFlags.FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagProfilePlatformEnableEditLook = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditLook)
local FFlagHideLeaveFromOpenCommunityOwner = require(ProfilePlatform.Flags.FFlagHideLeaveFromOpenCommunityOwner)
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy
local ProfileActions = require(ProfilePlatform.Components.CTARow.ProfileActions)

require(Parent.GenericAbuseReporting.AbuseVector)

local FFlagProfilePlatformEnableUserFollow = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableUserFollow)
local u150 = tostring((DateTime.now()).UnixTimestampMillis)
local u151 = {skipFetch = true}

return function(a1)
    -- Line: 68
    -- upvalues: useLocalUserId (val), useDispatch (val), useNavigation (val), useProfileWrapperContext (val)
    -- upvalues: useProfileAnalyticsContext (val), useShortUrl (val), useGetOrGenerateLinkUrl (val), useEffectOnce (val)
    -- upvalues: React (val), u150 (val), TextKeys (val), useLocalization (val), Enums (val)
    -- upvalues: FFlagProfilePlatformAddTC (val), FFlagProfilePlatformEnableEditAppearanceMenu (val)
    -- upvalues: FFlagProfilePlatformEditBackgroundMenuItem (val), FFlagProfilePlatformEnableEditLook (val)
    -- upvalues: FFlagJoinabilityCTAContextCopy (val), FFlagJoinabilityCTARefactor (val)
    -- upvalues: FFlagProfilePlatformNewProfileHeader (val), FFlagEnablePlatformProfileContextualMenuOption (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val), FFlagProfilePlatformEnableTradeItems (val)
    -- upvalues: FFlagProfilePlatformEnableUserFollow (val), useGetPresenceByUserId (val), u151 (val)
    -- upvalues: useAboutSections (val), FFlagProfileAboutDetailsUseSheet (val)
    -- upvalues: FFlagProfilePlatformRefreshActionsRespectPolicies (val), useActionsComponentRequest (val)
    -- upvalues: FFlagHideLeaveFromOpenCommunityOwner (val), useProfileJson (val), viewerOwnsOpenCommunity (val)
    -- upvalues: FFlagEnableFriendsWidgetDeepLink (val), FFlagFriendsCallingClientGate_DEV (val)
    -- upvalues: useIsCallButtonDisabled (val), useJoinUserInExperience (val), useProfileShareLink (val), Contexts (val)
    -- upvalues: ProfileActions (val)
    local v1
    local v2 = useLocalUserId()
    local v3 = useDispatch()
    local v4 = useNavigation()
    local u8 = useProfileWrapperContext()
    local navigateToTransfer = u8.navigateTo and u8.navigateTo.navigateToTransfer or nil
    local v5 = useProfileAnalyticsContext()
    local u16 = useShortUrl()

    useEffectOnce(useGetOrGenerateLinkUrl(), not (u16 ~= nil))

    local v6 = {u16}
    local v7 = React.useMemo(
        function() -- Line: 82; upvalues: u16 (val), u150 (upval)
            return string.format("%s&source=ProfileShare&stamp=%s", u16 or "", u150)
        end,
        v6
    )
    local AcceptFriend = TextKeys.AcceptFriend
    local AddFriend = TextKeys.AddFriend
    local v8 = {
        [Enums.ProfileActions.AcceptFriendRequest] = AcceptFriend,
        [Enums.ProfileActions.AcceptOffNetworkFriendRequest] = AcceptFriend,
        [Enums.ProfileActions.AddFriend] = AddFriend,
        [Enums.ProfileActions.AddFriendFromContacts] = AddFriend,
    }
    v8[Enums.ProfileActions.AddFriendFromContactsSent] = TextKeys.PendingRequest
    local AddTrustedConnection = Enums.ProfileActions.AddTrustedConnection
    v8[AddTrustedConnection] = if not FFlagProfilePlatformAddTC then nil else TextKeys.AddTrustedConnection
    local AddIncomingTrustedConnection = Enums.ProfileActions.AddIncomingTrustedConnection
    v8[AddIncomingTrustedConnection] = if not FFlagProfilePlatformAddTC then
        nil
    else
        TextKeys.AcceptTrustedConnection
    v8[Enums.ProfileActions.Block] = TextKeys.Block
    v8[Enums.ProfileActions.CannotAddFriend] = AddFriend
    v8[Enums.ProfileActions.Chat] = TextKeys.Chat
    v8[Enums.ProfileActions.UnlockChat] = TextKeys.UnlockChat
    v8[Enums.ProfileActions.EditAlias] = TextKeys.CustomizeName
    local EditAppearance = Enums.ProfileActions.EditAppearance
    v8[EditAppearance] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        nil
    else
        TextKeys.EditAppearance
    local EditEmotes = Enums.ProfileActions.EditEmotes
    v8[EditEmotes] = if not FFlagProfilePlatformEnableEditAppearanceMenu then nil else TextKeys.EditEmotes
    local SwitchAvatar = Enums.ProfileActions.SwitchAvatar
    v8[SwitchAvatar] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        nil
    else
        TextKeys.SwitchAvatar
    local EditBackground = Enums.ProfileActions.EditBackground
    v8[EditBackground] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        nil
    else
        if not FFlagProfilePlatformEditBackgroundMenuItem then nil else TextKeys.EditBackground
    v8[Enums.ProfileActions.EditAvatar] = TextKeys.EditAvatar
    local EditLook = Enums.ProfileActions.EditLook
    v8[EditLook] = if not FFlagProfilePlatformEnableEditLook then nil else TextKeys.EditLook
    v8[Enums.ProfileActions.EditProfile] = TextKeys.EditProfile
    v8[Enums.ProfileActions.IgnoreFriendRequest] = TextKeys.IgnoreFriendRequest
    v8[Enums.ProfileActions.JoinExperience] = TextKeys.Join
    local PlayExperience = Enums.ProfileActions.PlayExperience
    v8[PlayExperience] = if not FFlagJoinabilityCTAContextCopy then
        if not FFlagJoinabilityCTARefactor then nil else TextKeys.Join
    else
        TextKeys.Play
    v8[Enums.ProfileActions.PendingFriendRequest] = TextKeys.PendingRequest
    v8[Enums.ProfileActions.QrCode] = TextKeys.ToQRCode
    v8[Enums.ProfileActions.Report] = TextKeys.Report
    v8[Enums.ProfileActions.ShareProfile] = TextKeys.ShareProfile
    v8[Enums.ProfileActions.Unblock] = TextKeys.Unblock
    v8[Enums.ProfileActions.Unfriend] = TextKeys.Unfriend
    v8[Enums.ProfileActions.CopyLink] = TextKeys.CopyLink
    v8[Enums.ProfileActions.JoinCommunity] = TextKeys.JoinCommunity
    v8[Enums.ProfileActions.CancelJoinCommunityRequest] = TextKeys.CancelJoinCommunityRequest
    v8[Enums.ProfileActions.ViewCommunity] = TextKeys.ViewCommunity
    v8[Enums.ProfileActions.ViewFullProfile] = TextKeys.ViewFullProfile
    v8[Enums.ProfileActions.LeaveCommunity] = TextKeys.LeaveCommunity
    v8[Enums.ProfileActions.MakePrimaryCommunity] = TextKeys.MakePrimaryCommunity
    v8[Enums.ProfileActions.RemovePrimaryCommunity] = TextKeys.RemovePrimaryCommunity
    v8[Enums.ProfileActions.Follow] = TextKeys.Follow
    v8[Enums.ProfileActions.Unfollow] = TextKeys.Unfollow
    v8[Enums.ProfileActions.RemoveTrustedConnection] = TextKeys.RemoveTrustedConnection
    local ViewAbout = Enums.ProfileActions.ViewAbout
    v8[ViewAbout] = if not FFlagProfilePlatformNewProfileHeader then nil else TextKeys.AboutThisProfile
    local ViewPlatformProfile = Enums.ProfileActions.ViewPlatformProfile
    v8[ViewPlatformProfile] = if not FFlagEnablePlatformProfileContextualMenuOption then
        nil
    else
        TextKeys.ViewPlatformProfile
    local CurrencyTransfer = Enums.ProfileActions.CurrencyTransfer
    v8[CurrencyTransfer] = if not FFlagProfilePlatformEnableCurrencyTransfer then
        nil
    else
        TextKeys.CurrencyTransfer
    local TradeItems = Enums.ProfileActions.TradeItems
    v8[TradeItems] = if not FFlagProfilePlatformEnableTradeItems then nil else TextKeys.TradeItems
    v8.friendAcceptedToast = TextKeys.FriendAdded
    v8.friendRemovedToast = TextKeys.FriendRemoved
    v8.trustedConnectionRemovedToast = TextKeys.TrustedConnectionRemoved
    v8.friendRequestSentToast = TextKeys.FriendRequestSent
    v8.friendRequestIgnoredToast = TextKeys.RequestIgnored
    v8.followedToast = if not FFlagProfilePlatformEnableUserFollow then nil else TextKeys.Followed
    v8.unfollowedToast = if not FFlagProfilePlatformEnableUserFollow then nil else TextKeys.Unfollowed
    v8.userBlockedToast = TextKeys.UserBlocked
    v8.blockLimitReachedToast = TextKeys.BlockLimitReached
    v8.blocktargetAlreadyBlockedToast = TextKeys.BlockTargetAlreadyBlocked
    v8.blockedOnPlatformToast = TextKeys.UnblockTargetBlockedOnPlatform
    v8.unblockTargetNotBlockedToast = TextKeys.UnblockTargetNotBlocked
    v8.unblockTargetParentManagedToast = TextKeys.UnblockTargetParentManaged
    v8.somethingIsWrongToast = TextKeys.SomethingIsWrong
    v8.alreadyFriendError = TextKeys.AlreadyFriendError
    v8.defaultFriendingError = TextKeys.DefaultFriendingError
    v8.invalidNicknameError = TextKeys.InvalidNicknameError
    v8.invalidTargetUserError = TextKeys.InvalidTargetUserError
    v8.maxFriendsError = TextKeys.MaxFriendsError
    v8.unauthorizedError = TextKeys.UnauthorizedError
    v8.userBannedError = TextKeys.UserBannedError
    v8.userBlockedError = TextKeys.UserBlockedError
    v8.userNotPassedCaptchaError = TextKeys.UserNotPassedCaptchaError
    v8.tooManyRequestsError = TextKeys.TooManyRequestsError
    local v9 = useLocalization(v8)
    local useCallback = React.useCallback
    local v10 = {u8.navigateTo.previousView}
    v8 = useCallback(
        function() -- Line: 183; upvalues: u8 (val)
            u8.navigateTo.previousView(true)
        end,
        v10
    )
    local profileId = u8.profileId
    local profileType = u8.profileType
    local v11 = useGetPresenceByUserId(profileId, u151)
    local aboutSections = nil
    local profileName = nil

    if FFlagProfilePlatformNewProfileHeader then
        v1 = useAboutSections()
        aboutSections = v1.aboutSections
        profileName = if not FFlagProfileAboutDetailsUseSheet then nil else v1.profileName
    end

    v1 = if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else useActionsComponentRequest()
    local v12 = if not FFlagHideLeaveFromOpenCommunityOwner then nil else useProfileJson()
    local v13 = if not FFlagHideLeaveFromOpenCommunityOwner then
        false
    else
        if profileType ~= Enums.ProfileTypes.Community then
            false
        else
            viewerOwnsOpenCommunity(v12, v2)
    local v14 = FFlagEnableFriendsWidgetDeepLink
        and u8.sourceInfo.source == Enums.Sources.FriendsWidget
    local v15 = if not FFlagFriendsCallingClientGate_DEV then false else useIsCallButtonDisabled()
    local v16 = useJoinUserInExperience(
        profileId,
        {
            isHomePageCarousel = u8.sourceInfo.source == Enums.Sources.HomepageFriendsCarousel,
            homepageCarouselAbsolutePosition = u8.sourceInfo.homepageCarouselAbsolutePosition,
            analyticProps = if not v14 then nil else {context = Enums.Sources.FriendsWidget},
            joinAttemptOrigin = if not v14 then nil else Enums.Sources.FriendsWidget,
            openGameDetailsPeekViewClosed = v8,
            presence = v11,
        }
    )
    local qRCodePage = u8.navigateTo.qRCodePage
    local editUsername = u8.navigateTo.editUsername
    local editEmotes = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        nil
    else
        u8.navigateTo.editEmotes
    local switchAvatar = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        nil
    else
        u8.navigateTo.switchAvatar
    local editAvatar = u8.navigateTo.editAvatar
    local u575 = {
        localized = v9,
        analytics = v5,
        buttonSurface = a1,
        profileWrapperContext = u8,
        navigateTo = u8.navigateTo,
        dispatch = v3,
        profileId = profileId,
        localUserId = v2,
        navigation = v4,
        profileType = profileType,
        experienceUtilities = v16,
        profileShareLink = useProfileShareLink({context = Contexts.ProfileCard}),
        PROFILE_SHARE_LINK_URL = v7,
    }
    u575.aboutSections = if not FFlagProfilePlatformNewProfileHeader then nil else aboutSections
    u575.aboutProfileName = if not FFlagProfileAboutDetailsUseSheet then nil else profileName
    u575.actionsComponentRequest = if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else v1
    u575.viewerOwnsOpenCommunity = v13
    u575.isCallButtonDisabled = if not FFlagFriendsCallingClientGate_DEV then nil else v15
    local useMemo_2 = React.useMemo
    local v17 = {}
    local joinExperience = v16.joinExperience
    local playExperience = if not FFlagJoinabilityCTARefactor then nil else v16.playExperience
    local isLoading = v16.isLoading
    v17[1] = v3
    v17[2] = profileId
    v17[3] = u8
    v17[4] = if not FFlagProfilePlatformEnableCurrencyTransfer then nil else navigateToTransfer
    v17[5] = qRCodePage
    v17[6] = v9
    v17[7] = v2
    v17[8] = v4
    v17[9] = editUsername
    v17[10] = joinExperience
    v17[11] = playExperience
    v17[12] = isLoading
    v17[13] = v5
    v17[14] = a1
    v17[15] = if not FFlagProfilePlatformNewProfileHeader then nil else aboutSections
    v17[16] = if not FFlagProfileAboutDetailsUseSheet then nil else profileName
    local isInExperience = v16.isInExperience
    v17[17] = profileType
    v17[18] = editAvatar
    v17[19] = if not FFlagProfilePlatformEnableEditAppearanceMenu then nil else editEmotes
    v17[20] = if not FFlagProfilePlatformEnableEditAppearanceMenu then nil else switchAvatar
    v17[21] = v7
    v17[22] = isInExperience
    v17[23] = u575
    v17[24] = if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else v1
    v17[25] = v13

    return (useMemo_2(
        function() -- Line: 258; upvalues: ProfileActions (upval), u575 (val)
            local v1
            local v2 = {}

            for i, j in ProfileActions do
                v1 = j(u575)

                if v1 ~= nil then
                    v2[i] = v1
                end
            end

            return v2
        end,
        v17
    ))
end