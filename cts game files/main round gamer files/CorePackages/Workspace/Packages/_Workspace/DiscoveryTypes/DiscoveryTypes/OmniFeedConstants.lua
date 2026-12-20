-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.OmniFeedConstants
-- Decompile time: 6.70 ms

local Parent = script:FindFirstAncestor("DiscoveryTypes").Parent
local FFlagLuaAppHeaderButtonText = require(Parent.SharedFlags).FFlagLuaAppHeaderButtonText
local FFlagLuaAppRfySignalApportioningIxp = require(Parent.SharedFlags).FFlagLuaAppRfySignalApportioningIxp
local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = require(Parent.SharedFlags).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local FFlagLuaAppRfyRevealRows = require(Parent.SharedFlags).FFlagLuaAppRfyRevealRows
local FFlagLuaAppSortHeaderAnchorTag = require(Parent.SharedFlags).FFlagLuaAppSortHeaderAnchorTag
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppSupportHomeBackToTop = (require(Parent.SharedFlags)).FFlagLuaAppSupportHomeBackToTop
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint

require(script.Parent.RoduxTypes)

return {
    EventContext = "HomeOmniFeed",
    OmniSortRetrievalStatus = {Exception = "Exception", Success = "Success"},
    GlobalLayoutDataKeys = {
        JYFRefresh = "JYFRefresh",
        ShowBackToTop = if not FFlagLuaAppSupportHomeBackToTop then nil else "showBackToTop",
    },
    TopicLayoutDataKeys = {
        PersonalizedRecommendationsSurfaceKey = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
            nil
        else
            "personalizedRecommendationsSurfaceKey",
        PYMKFindFriendsEnabled = "PYMKFindFriendsEnabled",
        PYMKSeeAllEnabled = "PYMKSeeAllEnabled",
        JYFFindFriendsEnabled = "JYFFindFriendsEnabled",
        ComponentType = "componentType",
        PlayerCountStyle = "playerCountStyle",
        IsSponsoredFooterAllowed = "isSponsoredFooterAllowed",
        LinkPath = "linkPath",
        SubtitleLinkPath = "subtitleLinkPath",
        HideSeeAll = "hideSeeAll",
        InfoText = "infoText",
        EndTimestamp = "endTimestamp",
        CountdownString = "countdownString",
        PlayButtonStyle = "playButtonStyle",
        BackgroundImageAssetId = "backgroundImageAssetId",
        HeaderButtonText = if not FFlagLuaAppHeaderButtonText then nil else "headerButtonText",
        HideTileMetadata = "hideTileMetadata",
        HideTileTitle = "hideTileTitle",
        ContainedTile = "containedTile",
        HasPrevalidatedVideoGamePlayability = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then nil else "hasPrevalidatedVideoGamePlayability",
        EnableExplicitFeedback = "enableExplicitFeedback",
        EnableSignalApportioning = if not FFlagLuaAppRfySignalApportioningIxp then nil else "enableSignalApportioning",
        SponsoredUserCohort = "sponsoredUserCohort",
        EnableSponsoredFeedback = "enableSponsoredFeedback",
        EnableCollectionGrid = "enableCollectionGrid",
        SortHeaderAnchorTag = if not FFlagLuaAppSortHeaderAnchorTag then nil else "sortHeaderAnchorTag",
        InitialFeedVisibleRows = if not FFlagLuaAppRfyRevealRows then nil else "initialFeedVisibleRows",
        VisibleRowsPerReveal = if not FFlagLuaAppRfyRevealRows then nil else "visibleRowsPerReveal",
        EnableReportAd = "enableReportAd",
        EnableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else "enableReportExperience",
        IsSponsoredRatingFooterAllowed = "isSponsoredRatingFooterAllowed",
        AmpUpsellFeatureName = "ampUpsellFeatureName",
        AmpUpsellNamespace = "ampUpsellNamespace",
        EnableInstantPlay = if not FFlagLuaAppContinueSortInstantPlay then nil else "enableInstantPlay",
        InstantPlayTreatment = if not FFlagLuaAppContinueSortInstantPlay then nil else "instantPlayTreatment",
    },
    ComponentTypeDataKeys = {EventTile = "EventTile", GridTile = "GridTile", AppGameTileNoMetadata = "AppGameTileNoMetadata"},
    ItemLayoutDataKeys = {Footer = "Footer"},
    OmniRecommendationsRequestIntent = {
        ManualRefresh = "manualRefresh",
        AutoRefresh = "autoRefresh",
        FriendPresenceChange = "friendPresenceChange",
        LogIn = "logIn",
        LoadMore = "loadMore",
        GameExit = "gameExit",
        AmpUpsellFeatureGranted = "ampUpsellFeatureGranted",
        OptionSelector = "optionSelector",
    },
    ContentGroupType = {Game = "Game", Text = "Text", User = "User"},
    OmniFeedPageSection = {Header = "Header"},
}