-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Analytics.EventStreamActionList
-- Decompile time: 76.47 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsConstants = require(script.Parent.AnalyticsConstants)
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.EventNames)
local FFlagProfilePlatformUseProfileTypeContext = require(ProfilePlatform.Flags.FFlagProfilePlatformUseProfileTypeContext)
local FFlagEnablePlatformProfileContextualMenuOption = require(Parent.SharedFlags).FFlagEnablePlatformProfileContextualMenuOption
local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagProfilePlatformEnableCurrencyTransfer = require(Parent.SharedFlags).FFlagProfilePlatformEnableCurrencyTransfer
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local FFlagProfileTradeItemsImpressionLogging = require(ProfilePlatform.Flags.FFlagProfileTradeItemsImpressionLogging)
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip

local function v1(a1) -- Line: 32
    return a1
end

local v2 = {}
v2[EventNames.ProfilePageLoadedWithData] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.PageLoad,
    formatRulesForAdditionalInfo = {
        friendStatus = v1,
        playerPresence = v1,
        absolutePosition = v1,
        isHomePageCarousel = v1,
        isRecommendation = v1,
        recommendationContextType = v1,
        recommendationRank = v1,
        recommendationSessionId = v1,
        source = v1,
        profileType = v1,
        shareLinkId = v1,
        primaryAction = v1,
    },
}
local ProfilePresenceLoaded = EventNames.ProfilePresenceLoaded
local v3 = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.PresenceLoaded,
    formatRulesForAdditionalInfo = {presenceType = v1, universeId = v1},
}
v2[ProfilePresenceLoaded] = v3
local ContextualMenuButtonCall = EventNames.ContextualMenuButtonCall

if not FFlagFriendsCallingClientGate_DEV then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Call}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[ContextualMenuButtonCall] = v3
v2[EventNames.ContextualMenuButtonChat] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Chat},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonIgnoreFriendRequest] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.IgnoreFriendRequest,
    },
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonReport] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Report},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonUnfriend] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Unfriend},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonBlock] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Block},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonSetAlias] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.SetAlias},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonCopyLink] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.CopyLink},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
local ContextualMenuButtonLeaveCommunity = EventNames.ContextualMenuButtonLeaveCommunity
v3 = {}
local CommunityProfile = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.LeaveCommunity}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[ContextualMenuButtonLeaveCommunity] = v3
v2[EventNames.ContextualMenuButtonUnfollow] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.Unfollow},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonRemoveTrustedConnection] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.RemoveTrustedConnection,
    },
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.ContextualMenuButtonAddTrustedConnection] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.AddTrustedConnection,
    },
    formatRulesForAdditionalInfo = {buttonSurface = v1, modalVariantOverride = v1},
}
v2[EventNames.ContextualMenuButtonAddIncomingTrustedConnection] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.AddIncomingTrustedConnection,
    },
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
local ContextualMenuButtonMakePrimaryCommunity = EventNames.ContextualMenuButtonMakePrimaryCommunity
v3 = {}
local CommunityProfile_2 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_2
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {
    optionType = "CTAType",
    btn = AnalyticsConstants.ContextualMenuButtons.MakePrimaryCommunity,
}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[ContextualMenuButtonMakePrimaryCommunity] = v3
local ContextualMenuButtonRemovePrimaryCommunity = EventNames.ContextualMenuButtonRemovePrimaryCommunity
v3 = {}
local CommunityProfile_3 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_3
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {
    optionType = "CTAType",
    btn = AnalyticsConstants.ContextualMenuButtons.RemovePrimaryCommunity,
}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[ContextualMenuButtonRemovePrimaryCommunity] = v3
local ContextualMenuButtonCurrencyTransfer = EventNames.ContextualMenuButtonCurrencyTransfer

if not FFlagProfilePlatformEnableCurrencyTransfer then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.CurrencyTransfer,
    }
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[ContextualMenuButtonCurrencyTransfer] = v3
local ContextualMenuButtonTradeItems = EventNames.ContextualMenuButtonTradeItems

if not FFlagProfilePlatformEnableTradeItems then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.TradeItems}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[ContextualMenuButtonTradeItems] = v3
local ContextualMenuTradeItemsImpression = EventNames.ContextualMenuTradeItemsImpression

if not FFlagProfilePlatformEnableTradeItems or not FFlagProfileTradeItemsImpressionLogging then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.UserSeen}
    v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.ContextualMenuButtons.TradeItems}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[ContextualMenuTradeItemsImpression] = v3
local CTAButtonOpenEditProfilePage = EventNames.CTAButtonOpenEditProfilePage
v3 = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.OpenEditProfilePage},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[CTAButtonOpenEditProfilePage] = v3
local CTAButtonCall = EventNames.CTAButtonCall

if not FFlagFriendsCallingClientGate_DEV then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.CTAButtons.Call}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[CTAButtonCall] = v3
v2[EventNames.CTAButtonChat] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.Chat},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonUnlockChat] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.UnlockChat},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonUnfriend] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.Unfriend},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonUnblock] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.Unblock},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonAddFriend] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.AddFriend},
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        isHomePageCarousel = v1,
        isRecommendation = v1,
        recommendationContextType = v1,
        recommendationRank = v1,
        recommendationSessionId = v1,
        source = v1,
        contextualInfoType = v1,
        shareLinkId = v1,
        profileType = v1,
    },
}
v2[EventNames.CTAButtonAddFriendFromContacts] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.AddFriendFromContacts},
    formatRulesForAdditionalInfo = {shareLinkId = v1},
}
v2[EventNames.CTAButtonAcceptFriendRequest] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.AcceptFriendRequest},
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        contextualInfoType = v1,
        isHomePageCarousel = v1,
        isRecommendation = v1,
        recommendationContextType = v1,
        recommendationRank = v1,
        recommendationSessionId = v1,
        source = v1,
        buttonSurface = v1,
        shareLinkId = v1,
        profileType = v1,
    },
}
v2[EventNames.CTAButtonEditAvatar] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.EditAvatar},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonEditLook] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.EditLook},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonShareProfile] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.ShareProfile},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
v2[EventNames.CTAButtonShareProfileQRCode] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.CTAButtons.ShareProfileQRCode},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
local CTAButtonJoinCommunity = EventNames.CTAButtonJoinCommunity
v3 = {}
local CommunityProfile_4 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_4
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.JoinCommunity}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[CTAButtonJoinCommunity] = v3
v2[EventNames.CTAButtonFollow] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.Follow},
    formatRulesForAdditionalInfo = {buttonSurface = v1},
}
local CTAButtonViewCommunity = EventNames.CTAButtonViewCommunity
v3 = {}
local CommunityProfile_5 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_5
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.ViewCommunity}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[CTAButtonViewCommunity] = v3
local CTAButtonViewFullProfile = EventNames.CTAButtonViewFullProfile
v3 = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.ViewFullProfile},
    formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1},
}
v2[CTAButtonViewFullProfile] = v3
local CTAButtonCurrencyTransfer = EventNames.CTAButtonCurrencyTransfer

if not FFlagProfilePlatformEnableCurrencyTransfer then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.CurrencyTransfer}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[CTAButtonCurrencyTransfer] = v3
local CTAButtonTradeItems = EventNames.CTAButtonTradeItems

if not FFlagProfilePlatformEnableTradeItems then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.TradeItems}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[CTAButtonTradeItems] = v3
local CTAButtonCancelJoinCommunityRequest = EventNames.CTAButtonCancelJoinCommunityRequest
v3 = {}
local CommunityProfile_6 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_6
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {optionType = "CTAType", btn = AnalyticsConstants.CTAButtons.CancelJoinCommunityRequest}
v3.formatRulesForAdditionalInfo = {buttonSurface = v1, btnContext = v1}
v2[CTAButtonCancelJoinCommunityRequest] = v3
v2[EventNames.SchoolButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.School},
}
v2[EventNames.FriendsButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Friends},
}
v2[EventNames.FollowersButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Followers},
}
v2[EventNames.FollowingsButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Following},
}
v2[EventNames.MutualFriendsButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.MutualFriends},
}
v2[EventNames.ViewPlayerProfileButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.ViewPlayerProfile},
    formatRulesForAdditionalInfo = {
        absolutePosition = v1,
        friendStatus = v1,
        isHomePageCarousel = v1,
        isRecommendation = v1,
        recommendationContextType = v1,
        recommendationRank = v1,
        recommendationSessionId = v1,
        source = v1,
        buttonSurface = v1,
    },
}
v2[EventNames.ViewMoreButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.ViewMore},
}
v2[EventNames.ContextualMenuButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.ContextualMenu},
}
v2[EventNames.GameDetailsButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.GameDetails},
}
v2[EventNames.EditDisplayNameButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.EditDisplayName},
    formatRulesForAdditionalInfo = {canSetDisplayName = v1},
}
v2[EventNames.SetAliasButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.SetAlias},
}
v2[EventNames.ProfileClosed] = {context = Contexts.PlayerProfile, eventType = EventTypes.Dismissed}
v2[EventNames.StoreHeaderButton] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.StoreHeader},
}
v2[EventNames.FavoriteExperienceOpened] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.FavoriteExperience},
    formatRulesForAdditionalInfo = {experienceId = v1, positionInComponent = v1},
}
v2[EventNames.FavoriteExperienceSeeAll] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.FavoriteExperienceSeeAll},
}
local ExperienceOpened = EventNames.ExperienceOpened
v3 = {}
local CommunityProfile_7 = if not FFlagProfilePlatformUseProfileTypeContext then
    Contexts.PlayerProfile
else
    Contexts.CommunityProfile
v3.context = CommunityProfile_7
v3.eventType = EventTypes.ButtonClick
v3.additionalInfo = {btn = AnalyticsConstants.Btns.Experience}
v3.formatRulesForAdditionalInfo = {experienceId = v1, positionInComponent = v1}
v2[ExperienceOpened] = v3
v2[EventNames.EventOpened] = {
    context = Contexts.CommunityProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Event},
    formatRulesForAdditionalInfo = {virtualEventId = v1},
}
v2[EventNames.EventRSVP] = {
    context = Contexts.CommunityProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.EventRSVP},
    formatRulesForAdditionalInfo = {virtualEventId = v1, status = v1},
}
v2[EventNames.EventJoined] = {
    context = Contexts.CommunityProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.EventJoin},
    formatRulesForAdditionalInfo = {virtualEventId = v1},
}
local CatalogItemOpened = EventNames.CatalogItemOpened
v2[CatalogItemOpened] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.ViewCatalogItem},
    formatRulesForAdditionalInfo = if not FFlagProfilePlatformUseCatalogItemOpenedNewFields then
        {itemId = v1, positionInComponent = v1, component = v1}
    else
        {btnContext = v1, btnUnitId = v1, btnSortPosition = v1},
}
local UsernameCopied = EventNames.UsernameCopied
v3 = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Username},
}
v2[UsernameCopied] = v3
local ContextualMenuButtonViewPlatformProfile = EventNames.ContextualMenuButtonViewPlatformProfile

if not FFlagEnablePlatformProfileContextualMenuOption then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {
        optionType = "CTAType",
        btn = AnalyticsConstants.ContextualMenuButtons.ViewPlatformProfile,
    }
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[ContextualMenuButtonViewPlatformProfile] = v3
local CTAButtonEditAppearance = EventNames.CTAButtonEditAppearance

if not FFlagProfilePlatformEnableEditAppearanceMenu then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.CTAButtons.EditAppearance}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[CTAButtonEditAppearance] = v3
local EditAppearanceMenuEditAvatar = EventNames.EditAppearanceMenuEditAvatar

if not FFlagProfilePlatformEnableEditAppearanceMenu then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.EditAppearanceEditAvatar}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[EditAppearanceMenuEditAvatar] = v3
local EditAppearanceMenuEditEmote = EventNames.EditAppearanceMenuEditEmote

if not FFlagProfilePlatformEnableEditAppearanceMenu then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.EditAppearanceEditEmote}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[EditAppearanceMenuEditEmote] = v3
local EditAppearanceMenuSwitchAvatar = EventNames.EditAppearanceMenuSwitchAvatar

if not FFlagProfilePlatformEnableEditAppearanceMenu then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.EditAppearanceSwitchAvatar}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[EditAppearanceMenuSwitchAvatar] = v3
local EditAppearanceMenuEditBackground = EventNames.EditAppearanceMenuEditBackground

if not FFlagProfilePlatformEnableEditAppearanceMenu or not FFlagProfilePlatformEditBackgroundMenuItem then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.EditAppearanceEditBackground}
    v3.formatRulesForAdditionalInfo = {buttonSurface = v1}
end

v2[EditAppearanceMenuEditBackground] = v3
local InspectAvatarOpened = EventNames.InspectAvatarOpened

if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatar}
    v3.formatRulesForAdditionalInfo = {profileSessionId = v1, source = if not FFlagProfileInspectAvatarShopChip then nil else v1}
end

v2[InspectAvatarOpened] = v3
local InspectAvatarBuyClicked = EventNames.InspectAvatarBuyClicked

if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatarBuyItems}
    v3.formatRulesForAdditionalInfo = {
        profileSessionId = v1,
        itemIds = v1,
        totalPrice = v1,
        source = if not FFlagProfileInspectAvatarSpin then nil else v1,
    }
end

v2[InspectAvatarBuyClicked] = v3
local InspectAvatarPurchaseConfirmed = EventNames.InspectAvatarPurchaseConfirmed

if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatarConfirmBuy}
    v3.formatRulesForAdditionalInfo = {profileSessionId = v1, source = if not FFlagProfileInspectAvatarSpin then nil else v1}
end

v2[InspectAvatarPurchaseConfirmed] = v3
local InspectAvatarSpinStarted = EventNames.InspectAvatarSpinStarted

if not FFlagSocialEnableProfileInspectAndBuyAnalytics or not FFlagProfileInspectAvatarSpin then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.ButtonClick}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatarSpin}
    v3.formatRulesForAdditionalInfo = {profileSessionId = v1}
end

v2[InspectAvatarSpinStarted] = v3
local InspectAvatarCalloutsShown = EventNames.InspectAvatarCalloutsShown

if not FFlagSocialEnableProfileInspectAndBuyAnalytics or not FFlagProfileInspectAvatarSpin then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.UserSeen}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatarCallouts}
    v3.formatRulesForAdditionalInfo = {profileSessionId = v1, itemIds = v1, prices = v1, count = v1}
end

v2[InspectAvatarCalloutsShown] = v3
local InspectAvatarShopChipShown = EventNames.InspectAvatarShopChipShown

if not FFlagSocialEnableProfileInspectAndBuyAnalytics or not FFlagProfileInspectAvatarShopChip then
    v3 = nil
else
    v3 = {context = Contexts.PlayerProfile, eventType = EventTypes.UserSeen}
    v3.additionalInfo = {btn = AnalyticsConstants.Btns.InspectAvatarShopChip}
    v3.formatRulesForAdditionalInfo = {profileSessionId = v1}
end

v2[InspectAvatarShopChipShown] = v3
v2[EventNames.MomentsSeeAll] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.MomentsSeeAll},
}
v2[EventNames.MomentOpened] = {
    context = Contexts.PlayerProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = AnalyticsConstants.Btns.Moment},
}

return v2