-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Common.Enums
-- Decompile time: 9.96 ms

local v1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FFlagAddIEMProfilePage = require(Parent.SharedFlags).FFlagAddIEMProfilePage
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local FFlagEnableProfileCompletion = require(Parent.SharedFlags).FFlagEnableProfileCompletion
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfilePlatformEnableMoments = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagUseUserCtaCommonEnums = require(Parent.SharedFlags).FFlagUseUserCtaCommonEnums
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local UserCtaCommon_2 = require(Parent.UserCtaCommon)
local UserCtaAction = if not FFlagUseUserCtaCommonEnums then
    nil
else
    UserCtaCommon_2.Enums.UserCtaAction

local function buildSharedProfileActions()
    -- Line: 181
    -- upvalues: UserCtaAction (val), FFlagFriendsCallingClientGate_DEV (val)
    -- upvalues: FFlagProfilePlatformEnableEditAppearanceMenu (val), FFlagProfilePlatformEditBackgroundMenuItem (val)
    -- upvalues: FFlagProfilePlatformEnableCurrencyTransfer (val), FFlagProfilePlatformEnableTradeItems (val)
    -- upvalues: FFlagJoinabilityCTARefactor (val)
    local v1 = table.clone(UserCtaAction)
    v1.Call = if not FFlagFriendsCallingClientGate_DEV then "" else UserCtaAction.Call
    v1.EditAppearance = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        ""
    else
        UserCtaAction.EditAppearance
    v1.EditEmotes = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        ""
    else
        UserCtaAction.EditEmotes
    v1.SwitchAvatar = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        ""
    else
        UserCtaAction.SwitchAvatar
    v1.EditBackground = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        ""
    else
        if not FFlagProfilePlatformEditBackgroundMenuItem then "" else UserCtaAction.EditBackground
    v1.CurrencyTransfer = if not FFlagProfilePlatformEnableCurrencyTransfer then
        ""
    else
        UserCtaAction.CurrencyTransfer
    v1.TradeItems = if not FFlagProfilePlatformEnableTradeItems then "" else UserCtaAction.TradeItems
    v1.ContextualOverflow = UserCtaAction.ContextualOverflow
    v1.PlayExperience = if not FFlagJoinabilityCTARefactor then "" else UserCtaAction.PlayExperience
    v1.ViewProfile = if not FFlagJoinabilityCTARefactor then "" else UserCtaAction.ViewProfile
    v1.UnlockExperience = if not FFlagJoinabilityCTARefactor then "" else UserCtaAction.UnlockExperience

    return v1
end

if not FFlagUseUserCtaCommonEnums then
    v1 = {
        AcceptFriendRequest = "AcceptFriendRequest",
        AcceptOffNetworkFriendRequest = "AcceptOffNetworkFriendRequest",
        AddFriend = "AddFriend",
        AddFriendFromContacts = "AddFriendFromContacts",
        AddFriendFromContactsSent = "AddFriendFromContactsSent",
        AddTrustedConnection = "AddTrustedConnection",
        AddTrustedConnectionViaLink = "AddTrustedConnectionViaLink",
        AddIncomingTrustedConnection = "AddIncomingTrustedConnection",
        PendingTrustedConnection = "PendingTrustedConnection",
        PendingIncomingTrustedConnection = "PendingIncomingTrustedConnection",
        Block = "Block",
        CannotAddFriend = "CannotAddFriend",
        Call = if not FFlagFriendsCallingClientGate_DEV then "" else "Call",
        Chat = "Chat",
        EditAlias = "EditAlias",
    }
    v1.EditAppearance = if not FFlagProfilePlatformEnableEditAppearanceMenu then "" else "EditAppearance"
    v1.EditAvatar = "EditAvatar"
    v1.EditLook = "EditLook"
    v1.EditEmotes = if not FFlagProfilePlatformEnableEditAppearanceMenu then "" else "EditEmotes"
    v1.SwitchAvatar = if not FFlagProfilePlatformEnableEditAppearanceMenu then "" else "SwitchAvatar"
    v1.EditBackground = if not FFlagProfilePlatformEnableEditAppearanceMenu then
        ""
    else
        if not FFlagProfilePlatformEditBackgroundMenuItem then "" else "EditBackground"
    v1.EditProfile = "EditProfile"
    v1.IgnoreFriendRequest = "IgnoreFriendRequest"
    v1.JoinExperience = "JoinExperience"
    v1.PendingFriendRequest = "PendingFriendRequest"
    v1.QrCode = "QrCode"
    v1.Report = "Report"
    v1.ShareProfile = "ShareProfile"
    v1.Unblock = "Unblock"
    v1.Unfriend = "Unfriend"
    v1.CopyLink = "CopyLink"
    v1.JoinCommunity = "JoinCommunity"
    v1.CancelJoinCommunityRequest = "CancelJoinCommunityRequest"
    v1.ViewCommunity = "ViewCommunity"
    v1.ViewFullProfile = "ViewFullProfile"
    v1.LeaveCommunity = "LeaveCommunity"
    v1.MakePrimaryCommunity = "MakePrimaryCommunity"
    v1.RemovePrimaryCommunity = "RemovePrimaryCommunity"
    v1.Follow = "Follow"
    v1.Unfollow = "Unfollow"
    v1.RemoveTrustedConnection = "RemoveTrustedConnection"
    v1.ViewPlatformProfile = "ViewPlatformProfile"
    v1.ViewAbout = "ViewAbout"
    v1.CurrencyTransfer = if not FFlagProfilePlatformEnableCurrencyTransfer then "" else "CurrencyTransfer"
    v1.TradeItems = if not FFlagProfilePlatformEnableTradeItems then "" else "TradeItems"
    v1.ContextualOverflow = "ContextualOverflow"
    v1.UnlockChat = "UnlockChat"
    v1.PlayExperience = if not FFlagJoinabilityCTARefactor then "" else "PlayExperience"
    v1.ViewProfile = ""
    v1.UnlockExperience = ""
else
    v1 = buildSharedProfileActions()
end

return {
    Components = {
        About = "About",
        Actions = "Actions",
        CoverPhoto = "CoverPhoto",
        CurrentlyWearing = "CurrentlyWearing",
        FavoriteExperiences = "FavoriteExperiences",
        Store = "Store",
        SocialLinks = "SocialLinks",
        UserProfileHeader = "UserProfileHeader",
        ViewFullProfile = "ViewFullProfile",
        Inventory = "Inventory",
        CommunityProfileHeader = "CommunityProfileHeader",
        Experiences = "Experiences",
        ContactProfileHeader = "ContactProfileHeader",
        ContactDescription = "ContactDescription",
        CommunityLocked = "CommunityLocked",
        CommunityDeactivated = "CommunityDeactivated",
        ProfileBackground = "ProfileBackground",
        Events = "Events",
        CurrentlyPlaying = "CurrentlyPlaying",
        Friends = "Friends",
        Announcements = "Announcements",
        GroupForumsDiscovery = "ForumsDiscovery",
        SeededPymk = "DynamicPymk",
        ViewMore = "ViewMore",
        PlayerBadges = "PlayerBadges",
        ProfileCompletion = if not FFlagEnableProfileCompletion then "" else "ProfileCompletion",
        Moments = if not FFlagProfilePlatformEnableMoments then "" else "UserMoments",
    },
    ProfileActions = v1,
    DisabledReasons = {
        BannedFromCommunity = "BannedFromCommunity",
        CommunityIsClosed = "CommunityIsClosed",
        MaxCommunitiesJoined = "MaxCommunitiesJoined",
        InsufficientVerificationLevelLow = "InsufficientVerificationLevelLow",
        InsufficientVerificationLevelMedium = "InsufficientVerificationLevelMedium",
        InsufficientVerificationLevelHigh = "InsufficientVerificationLevelHigh",
        AccountCreatedLessThanOneDay = "AccountCreatedLessThanOneDay",
        AccountCreatedLessThanThreeDays = "AccountCreatedLessThanThreeDays",
        AccountCreatedLessThanOneWeek = "AccountCreatedLessThanOneWeek",
        AccountCreatedLessThanOneMonth = "AccountCreatedLessThanOneMonth",
        AccountCreatedLessThanThreeMonths = "AccountCreatedLessThanThreeMonths",
    },
    ProfileTypes = {User = "User", Community = "Community", Contact = "Contact"},
    Sources = {
        HomepageFriendsCarousel = "HomepageFriendsCarousel",
        OffNetworkFriendRequest = "OffNetworkFriendRequest",
        PlayerSearch = "PlayerSearch",
        ProfileDeepLink = "ProfileDeepLink",
        FriendsWidget = "FriendsWidget",
        ProfileShare = "ProfileShare",
        QrCode = "QrCode",
        HomepageAd = "HomepageAd",
        ItemDetailsPage = "ItemDetailsPage",
        MutualConnectionsList = "MutualConnectionsList",
        JoinGameCard = "JoinGameCard",
        SchoolMemberList = "SchoolMemberList",
        InExperienceProfile = if not FFlagAddIEMProfilePage then "" else "InExperienceProfile",
        MomentsFeed = if not FFlagProfilePlatformEnableMoments then "" else "MomentsFeed",
    },
    ContextualTypes = {
        AccountDeleted = "AccountDeleted",
        Presence = "Presence",
        IsYourself = "IsYourself",
        PreviousUsername = "PreviousUsername",
        YouAreFollowing = "YouAreFollowing",
        FollowsYou = "FollowsYou",
        MutualFriends = "MutualFriends",
        PlayedTogether = "PlayedTogether",
        OffNetworkFriendRequest = "OffNetworkFriendRequest",
        SentFromQrCode = "SentFromQrCode",
        SentFromExperience = "SentFromExperience",
    },
    PresenceTypes = {Online = "Online", Offline = "Offline", InGame = "InGame", InStudio = "InStudio"},
    Screens = {
        ProfileMain = "ProfileMain",
        ItemDetails = "ItemDetails",
        ItemOrBundleDetails = "ItemOrBundleDetails",
        EditProfilePage = "EditProfilePage",
        EditDisplayNameErrorModal = "EditDisplayNameErrorModal",
        UsernameInsufficientFundsModal = "UsernameInsufficientFundsModal",
        SetAliasModal = "SetAliasModal",
        SetNicknameModal = "SetNicknameModal",
        ContextualMenu = "ContextualMenu",
        EditProfileBackground = "EditProfileBackground",
        CommunityVerificationModal = "CommunityVerificationModal",
        PurchaseConfirmationModal = "PurchaseConfirmationModal",
        TransferRobuxFlow = if not FFlagProfilePlatformEnableCurrencyTransfer then "" else "TransferRobuxFlow",
        InsufficientRobuxDialog = if not FFlagSocialEnableProfileInspectAndBuy then "" else "InsufficientRobuxDialog",
        InspectAvatarSheet = if not FFlagSocialEnableProfileInspectAndBuy then "" else "InspectAvatarSheet",
        MomentsAll = if not FFlagProfilePlatformEnableMoments then "" else "MomentsAll",
        MomentsFeed = if not FFlagProfilePlatformEnableMoments then "" else "MomentsFeed",
    },
    NameTypes = {Alias = "Alias", DisplayName = "DisplayName", Username = "Username"},
    ButtonSurface = {Actions = "Actions", ContextualMenu = "ContextualMenu"},
    ItemTypes = {Asset = "Asset", Bundle = "Bundle"},
    FriendStatus = {
        Self = "self",
        NotFriends = "nonfriend",
        Friends = "friend",
        RequestSent = "requestSent",
        RequestReceived = "requestReceived",
        Ineligible = "ineligible",
        Unknown = "unknown",
    },
    PriceLineContentType = {Price = "price", Text = "text"},
    SocialMediaTypes = {
        Twitter = "twitter",
        Facebook = "facebook",
        Discord = "discord",
        YouTube = "youtube",
        Twitch = "twitch",
        Guilded = "guilded",
        X = "x",
    },
    ViewFullProfileTypes = {Profile = "Profile", Community = "Community"},
    ProfileFormFactor = {Wide = "Wide", PeekView = "PeekView"},
    ProfileTabVariants = {Default = "Default", MeTab = "MeTab"},
    ProfileAvatarLayoutVariant = {Default = "Default", MeTabMobile = "MeTabMobile"},
    LoadingState = {Failed = "Failed", Finished = "Finished", Loading = "Loading"},
    SocialCountEnableKeys = {
        IsFriendsCountEnabled = "isFriendsCountEnabled",
        IsFollowersCountEnabled = "isFollowersCountEnabled",
        IsFollowingsCountEnabled = "isFollowingsCountEnabled",
        IsMutualFriendsCountEnabled = "isMutualFriendsCountEnabled",
    },
}