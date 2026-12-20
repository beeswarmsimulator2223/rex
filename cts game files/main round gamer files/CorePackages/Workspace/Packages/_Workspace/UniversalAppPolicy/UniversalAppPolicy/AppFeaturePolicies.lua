-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy.AppFeaturePolicies
-- Decompile time: 116.47 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local Cryo = require(Parent.Cryo)
local u27 = Cryo.Dictionary.values((require(Parent.Foundation)).Enums.ColorMode)
local CrossPlayCapabilities = require(script.Parent.Enum.CrossPlayCapabilities)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiConditionalPropsAppPolicyCondition = SharedFlags.FFlagSduiConditionalPropsAppPolicyCondition
local FFlagAXPersonalizedRecommendationsMenu = SharedFlags.FFlagAXPersonalizedRecommendationsMenu
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local isRunningInStudio = require(Parent.AppCommonLib).isRunningInStudio
local GetFFlagDisableCDLQrCodeForMaquettes = SharedFlags.GetFFlagDisableCDLQrCodeForMaquettes
local GetFFlagUseEnablePremiumUserFeaturesAppPolicy = SharedFlags.GetFFlagUseEnablePremiumUserFeaturesAppPolicy
local GetFFlagLuafiedReportEntryPoints = SharedFlags.GetFFlagLuafiedReportEntryPoints
local GetFFlagEnableAbuseReport10ft = SharedFlags.GetFFlagEnableAbuseReport10ft
local GetFFlagUseExternalBrowserForAgeGuidelines10ft = SharedFlags.GetFFlagUseExternalBrowserForAgeGuidelines10ft
local GetFFlagEnableGateNotificationPreferencesTab = SharedFlags.GetFFlagEnableGateNotificationPreferencesTab
local GetFFlagEnableSupportCenter = SharedFlags.GetFFlagEnableSupportCenter
local FFlagLuaAppHomeVngAppUpsell = SharedFlags.FFlagLuaAppHomeVngAppUpsell
local FFlagVngAppUpsellPcLayout = SharedFlags.FFlagVngAppUpsellPcLayout
local FFlagLuaAppParentUpsellPolicy = SharedFlags.FFlagLuaAppParentUpsellPolicy
local FFlagRenameParentEmailForVerificationUpsell = SharedFlags.FFlagRenameParentEmailForVerificationUpsell
local GetFFlagSeamlessVoiceConsentToastPolicy = SharedFlags.GetFFlagSeamlessVoiceConsentToastPolicy
local GetFFlagEnableMultiPageSignup = SharedFlags.GetFFlagEnableMultiPageSignup
local GetFIntExclusiveFallbackExclusiveUnderageCutoffForMultiPageSignup = SharedFlags.GetFIntExclusiveFallbackExclusiveUnderageCutoffForMultiPageSignup
local FFlagEnableMicrosoftStorePaymentsPlatform = SharedFlags.FFlagEnableMicrosoftStorePaymentsPlatform
local FFlagEnableMilkyWayPaymentsPlatformV2 = SharedFlags.FFlagEnableMilkyWayPaymentsPlatformV2
local FFlagAppIaScrollAwayGuac = SharedFlags.FFlagAppIaScrollAwayGuac
local FFlagEnableScreentimeMoreTimeOption = SharedFlags.FFlagEnableScreentimeMoreTimeOption
local FFlagEnableFriendsRenamingForAll = SharedFlags.FFlagEnableFriendsRenamingForAll
local FFlagGuacCanRenderTransferOnProfile = SharedFlags.FFlagGuacCanRenderTransferOnProfile
local FFlagEnableRadar = SharedFlags.FFlagEnableRadar
local FFlagEnableFaceIDTextOnAddAuthMethodPage = SharedFlags.FFlagEnableFaceIDTextOnAddAuthMethodPage
local FFlagEnableMorePageExitButtonSupport = SharedFlags.FFlagEnableMorePageExitButtonSupport
local FFlagEnableMorePageDirectionalLayoutRolloutFix = SharedFlags.FFlagEnableMorePageDirectionalLayoutRolloutFix
local FFlagAEGIS2UseGuacToShowEnabledMessage = SharedFlags.FFlagAEGIS2UseGuacToShowEnabledMessage
local FFlagAEGIS2UseGuacToShowFAEUpsell = SharedFlags.FFlagAEGIS2UseGuacToShowFAEUpsell
local u71 = SharedFlags.GetFFlagMacMenuBarContentUpdates()
local u77 = game:DefineFastFlag("LuaAppEnableRecommendedCarouselForDesktop", false)
local u83 = game:DefineFastFlag("DisableWebViewSupportInStudio", false)
local FFlagUsesCancelSearchAppPolicy = SharedFlags.FFlagUsesCancelSearchAppPolicy
local u90 = game:DefineFastFlag("DebugUseLegacyCrossPlayApi", false)
local u96 = game:DefineFastString("DebugOverrideCrossPlaySettingsKey", "")
local u102 = game:DefineFastString("DebugOverrideCrossPlayQueryParam", "")
local u108 = game:DefineFastFlag("DebugCrossPlaySystemUi", false)
local u114 = game:DefineFastString("DebugOverrideCrossPlayUri", "")
local u120 = game:DefineFastString("DebugMomentsFeatureList", "")
local u126 = game:DefineFastFlag("GuacAppPolicyDisableSignupCheckbox", false)
local u132 = game:DefineFastFlag("FlyoutDisablePremiumEntrypoint1", false)
local u138 = game:DefineFastFlag("GuacDisableBlackbirdEntrypoints", false)
local u144 = game:DefineFastFlag("DebugForceShowIllegalContentReportingUI", false)
local FFlagExpChatUseGuacForFOMOUpsell = SharedFlags.FFlagExpChatUseGuacForFOMOUpsell
local FFlagExpChatUseGuacForCrossAgeChat = SharedFlags.FFlagExpChatUseGuacForCrossAgeChat
local FFlagEnableAndroidTvAppPolicies = SharedFlags.FFlagEnableAndroidTvAppPolicies
local FFlagEnableCoreContentAccountType = SharedFlags.FFlagEnableCoreContentAccountType
local FFlagEnableFlyoutUncheckedBadge = SharedFlags.FFlagEnableFlyoutUncheckedBadge
local FFlagEnableNonFlyoutUncheckedBadge = SharedFlags.FFlagEnableNonFlyoutUncheckedBadge
local FFlagLuaAppSupportDisablePlayableWhenLoading = SharedFlags.FFlagLuaAppSupportDisablePlayableWhenLoading
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagAppChatOnConsoles = SharedFlags.FFlagAppChatOnConsoles
local u159 = game:DefineFastFlag("UseOriginalPlatformChatPolicy", false)
local FFlagFriendsChatEnableConversationConsent = SharedFlags.FFlagFriendsChatEnableConversationConsent
local FFlagFriendsChatDiscloseUpdateSecondVersion = SharedFlags.FFlagFriendsChatDiscloseUpdateSecondVersion
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate
local FFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlags.FFlagAddPinExperienceTargetDestinationGUACPolicy
local FFlagFriendsChatSuggestedUsers = SharedFlags.FFlagFriendsChatSuggestedUsers

game:DefineFastFlag("BehaviorCollectionControlEnabled", false)
game:DefineFastFlag("LuaAppPromotionalEmailsCheckboxEnabledInAppPolicy", false)

local GetFFlagNotificationsComplianceShouldRestrictStream = SharedFlags.GetFFlagNotificationsComplianceShouldRestrictStream

return function(a1)
    -- Line: 88
    -- upvalues: IsVRAppBuild (val), u77 (val), isSubjectToDesktopPolicies (val), u159 (val)
    -- upvalues: FFlagAppChatOnConsoles (val), FFlagAppIaScrollAwayGuac (val), isTenFootInterface (val)
    -- upvalues: isRunningInStudio (val), u83 (val), GetFFlagLuafiedReportEntryPoints (val)
    -- upvalues: GetFFlagEnableAbuseReport10ft (val), GetFFlagSeamlessVoiceConsentToastPolicy (val)
    -- upvalues: FFlagAEGIS2UseGuacToShowEnabledMessage (val), FFlagAEGIS2UseGuacToShowFAEUpsell (val)
    -- upvalues: FFlagExpChatUseGuacForFOMOUpsell (val), FFlagExpChatUseGuacForCrossAgeChat (val)
    -- upvalues: GetFFlagDisableCDLQrCodeForMaquettes (val), Cryo (val), u27 (val), u90 (val), u108 (val), u114 (val)
    -- upvalues: CrossPlayCapabilities (val), u96 (val), u102 (val), GetFFlagUseEnablePremiumUserFeaturesAppPolicy (val)
    -- upvalues: GetFFlagUseExternalBrowserForAgeGuidelines10ft (val), FFlagEnableRadar (val)
    -- upvalues: FFlagGuacCanRenderTransferOnProfile (val), GetFFlagEnableGateNotificationPreferencesTab (val)
    -- upvalues: UserInputService (val), FFlagLuaAppHomeVngAppUpsell (val), FFlagVngAppUpsellPcLayout (val)
    -- upvalues: FFlagLuaAppParentUpsellPolicy (val), FFlagLuaAppSupportDisablePlayableWhenLoading (val)
    -- upvalues: GetFFlagNotificationsComplianceShouldRestrictStream (val), u144 (val)
    -- upvalues: FFlagRenameParentEmailForVerificationUpsell (val), FFlagFriendsChatDiscloseUpdateSecondVersion (val)
    -- upvalues: FFlagFriendsChatEnableConversationConsent (val), FFlagFriendsChatHasFriendsGate (val)
    -- upvalues: FFlagFriendsChatSuggestedUsers (val), FFlagEnableAndroidTvAppPolicies (val)
    -- upvalues: GetFFlagEnableMultiPageSignup (val)
    -- upvalues: GetFIntExclusiveFallbackExclusiveUnderageCutoffForMultiPageSignup (val)
    -- upvalues: FFlagEnableMicrosoftStorePaymentsPlatform (val), FFlagEnableFriendsRenamingForAll (val)
    -- upvalues: FFlagEnableMilkyWayPaymentsPlatformV2 (val), FFlagEnableScreentimeMoreTimeOption (val), u132 (val)
    -- upvalues: u138 (val), u126 (val), FFlagEnableFaceIDTextOnAddAuthMethodPage (val)
    -- upvalues: FFlagEnableMorePageExitButtonSupport (val), FFlagEnableMorePageDirectionalLayoutRolloutFix (val)
    -- upvalues: u120 (val), FFlagSduiConditionalPropsAppPolicyCondition (val)
    -- upvalues: FFlagAXPersonalizedRecommendationsMenu (val), GetFFlagEnableSupportCenter (val)
    -- upvalues: FFlagEnableCoreContentAccountType (val), FFlagEnableFlyoutUncheckedBadge (val)
    -- upvalues: FFlagEnableNonFlyoutUncheckedBadge (val), u71 (val), FFlagUsesCancelSearchAppPolicy (val)
    -- upvalues: FFlagAppNavMyStatsTab (val), FFlagAddPinExperienceTargetDestinationGUACPolicy (val)
    local function getVRDefaultPolicy(a1_2, a2) -- Line: 89; upvalues: a1 (val), IsVRAppBuild (upval)
        if a1[a1_2] ~= nil then
            return a1[a1_2]
        end

        if IsVRAppBuild() then
            return a2
        end

        return not a2
    end

    local v1 = {
        getFriendFinder = function() -- Line: 100; upvalues: a1 (val)
            return a1.FriendFinder or false
        end,
        getGameDetailsMorePage = function() -- Line: 103; upvalues: a1 (val)
            return a1.GameDetailsMorePage or false
        end,
        getGameDetailsSubtitle = function() -- Line: 106; upvalues: a1 (val)
            return a1.GameDetailsSubtitle or false
        end,
        getShowGlobalCounters = function() -- Line: 109; upvalues: a1 (val)
            return a1.GameDetailsShowGlobalCounters or false
        end,
        getGameDetailsPlayWithFriends = function() -- Line: 112; upvalues: a1 (val)
            return a1.GameDetailsPlayWithFriends or false
        end,
        getGameInfoList = function() -- Line: 115; upvalues: a1 (val)
            return a1.GameInfoList or false
        end,
        getGamePlaysAndRatings = function() -- Line: 118; upvalues: a1 (val)
            return a1.GamePlaysAndRatings or false
        end,
        getNotifications = function() -- Line: 121; upvalues: a1 (val)
            return a1.Notifications or false
        end,
        getRecommendedGames = function() -- Line: 124; upvalues: u77 (upval), a1 (val), isSubjectToDesktopPolicies (upval)
            if u77 then
                return a1.RecommendedGames or false
            end

            if isSubjectToDesktopPolicies() then
                return false
            end

            return a1.RecommendedGames or false
        end,
        getSearchBar = function() -- Line: 134; upvalues: a1 (val)
            return a1.SearchBar or false
        end,
        getMorePageContent = function() -- Line: 137; upvalues: u159 (upval), a1 (val), FFlagAppChatOnConsoles (upval)
            if u159 then
                return a1.MorePageContent
            end

            if FFlagAppChatOnConsoles then
                return a1.MorePageContent2
            end

            return a1.MorePageContent
        end,
        getAboutPageType = function() -- Line: 146; upvalues: a1 (val)
            return a1.AboutPageType or "CJVAbout"
        end,
        getSettingsPageType = function() -- Line: 149; upvalues: a1 (val)
            return a1.SettingsPageType or "Settings"
        end,
        getSocialLinks = function() -- Line: 152; upvalues: a1 (val)
            return a1.SocialLinks or false
        end,
        getSocialGroupLinks = function() -- Line: 155; upvalues: a1 (val)
            return a1.SocialGroupLinks or false
        end,
        getCommunityLinksEnabled = function() -- Line: 158; upvalues: a1 (val)
            return a1.CommunityLinksEnabled or false
        end,
        getGameInfoShowBadges = function() -- Line: 161; upvalues: a1 (val)
            return a1.GameInfoShowBadges or false
        end,
        getGameInfoShowCreated = function() -- Line: 164; upvalues: a1 (val)
            return a1.GameInfoShowCreated or false
        end,
        getGameInfoShowGamepasses = function() -- Line: 167; upvalues: a1 (val)
            return a1.GameInfoShowGamepasses or false
        end,
        getGameInfoShowGenre = function() -- Line: 170; upvalues: a1 (val)
            return a1.GameInfoShowGenre or false
        end,
        getGameInfoShowSubgenre = function() -- Line: 173; upvalues: a1 (val)
            return a1.GameInfoShowSubgenre or false
        end,
        getGameInfoShowMaxPlayers = function() -- Line: 176; upvalues: a1 (val)
            return a1.GameInfoShowMaxPlayers or false
        end,
        getGameInfoShowServers = function() -- Line: 179; upvalues: a1 (val)
            return a1.GameInfoShowServers or false
        end,
        getGameInfoShowUpdated = function() -- Line: 182; upvalues: a1 (val)
            return a1.GameInfoShowUpdated or false
        end,
        getGameInfoShowAgeRecommendation = function() -- Line: 185; upvalues: a1 (val)
            if a1.GameInfoShowAgeRecommendation == nil then
                return true
            end

            return a1.GameInfoShowAgeRecommendation
        end,
        getGameInfoShowVoiceAndChatFeatures = function() -- Line: 191; upvalues: a1 (val)
            if a1.GameInfoShowVoiceAndChatFeatures == nil then
                return true
            end

            return a1.GameInfoShowVoiceAndChatFeatures
        end,
        getSiteMessageBanner = function() -- Line: 197; upvalues: a1 (val)
            return a1.SiteMessageBanner or false
        end,
        getAlertRateLimit = function() -- Line: 200; upvalues: a1 (val)
            return a1.AlertRateLimit or 300
        end,
        getSearchAutoComplete = function() -- Line: 204; upvalues: a1 (val)
            return a1.SearchAutoComplete or false
        end,
        getShowStudioCTA = function() -- Line: 207; upvalues: a1 (val)
            return a1.ShowStudioCTA or false
        end,
    }
    v1.getAppIaScrollAwayEnabled = if not FFlagAppIaScrollAwayGuac then
        nil
    else
        function() -- Line: 211; upvalues: a1 (val)
            return a1.AppIaScrollAwayEnabled or false
        end

    function v1.getUseOmniRecommendation() -- Line: 215; upvalues: a1 (val)
        if a1.UseOmniRecommendation == nil then
            return true
        end

        return a1.UseOmniRecommendation
    end

    function v1.getUseWidthBasedFormFactorRule() -- Line: 223; upvalues: a1 (val)
        return a1.UseWidthBasedFormFactorRule or false
    end

    function v1.getShowYouTubeAgeAlert() -- Line: 226; upvalues: a1 (val)
        if a1.ShowYouTubeAgeAlert == nil then
            return true
        end

        return a1.ShowYouTubeAgeAlert
    end

    function v1.getShowVideoThumbnails() -- Line: 232; upvalues: a1 (val)
        return a1.ShowVideoThumbnails or false
    end

    function v1.getHomeIcon() -- Line: 235; upvalues: a1 (val)
        return a1.HomeIcon or "LuaApp/icons/ic-roblox-close"
    end

    function v1.getGameInfoListShowRNVDeveloper() -- Line: 238; upvalues: a1 (val)
        return a1.GameInfoListShowRNVDeveloper or false
    end

    function v1.getGameInfoListDeveloper() -- Line: 241; upvalues: a1 (val)
        return a1.GameInfoListDeveloper or false
    end

    function v1.getShowDisplayName() -- Line: 244; upvalues: a1 (val)
        if a1.ShowDisplayName == nil then
            return true
        end

        return a1.ShowDisplayName
    end

    function v1.getShowAlias() -- Line: 250; upvalues: a1 (val)
        if a1.ShowUserAlias == nil then
            return true
        end

        return a1.ShowUserAlias
    end

    function v1.getCatalogReportingDisabled() -- Line: 256; upvalues: a1 (val)
        return a1.CatalogReportingDisabled or false
    end

    function v1.getGameReportingDisabled() -- Line: 259; upvalues: a1 (val)
        return a1.GameReportingDisabled or false
    end

    function v1.getGamesPageCreationCenterTitle() -- Line: 262; upvalues: a1 (val)
        return a1.GamesPageCreationCenterTitle or false
    end

    function v1.shouldUseExternalBrowserForDisclaimerLinks() -- Line: 265; upvalues: a1 (val)
        return a1.UseExternalBrowserForDisclaimerLinks or false
    end

    function v1.shouldUseExternalBrowserForMorePageItem() -- Line: 268; upvalues: a1 (val)
        return a1.UseExternalBrowserForMoreLinks or false
    end

    function v1.getCatalogShow3dView() -- Line: 271; upvalues: a1 (val)
        return a1.CatalogShow3dView or false
    end

    function v1.getItemDetailsFullView() -- Line: 274; upvalues: a1 (val)
        return a1.ItemDetailsFullView or false
    end

    function v1.getCatalogCommunityCreations() -- Line: 277; upvalues: a1 (val)
        return a1.CatalogCommunityCreations or false
    end

    function v1.getCatalogPremiumCategory() -- Line: 280; upvalues: a1 (val)
        return a1.CatalogPremiumCategory or false
    end

    function v1.getShowCatalogPremiumContent() -- Line: 283; upvalues: a1 (val)
        return a1.CatalogPremiumContent or false
    end

    function v1.getRobloxCreatedItemsCreatedByLuobu() -- Line: 286; upvalues: a1 (val)
        if a1.RobloxCreatedItemsCreatedByLuobu == nil then
            return true
        end

        return a1.RobloxCreatedItemsCreatedByLuobu
    end

    function v1.getHomePageFriendSection() -- Line: 292; upvalues: a1 (val)
        return a1.HomePageFriendSection or false
    end

    function v1.getHomePageProfileLink() -- Line: 295; upvalues: a1 (val)
        return a1.HomePageProfileLink or false
    end

    function v1.getPurchasePromptIncludingWarning() -- Line: 298; upvalues: a1 (val)
        if a1.PurchasePromptIncludingWarning == nil then
            return true
        end

        return a1.PurchasePromptIncludingWarning
    end

    function v1.getCheckUserAgreementsUpdatedOnLogin() -- Line: 304; upvalues: a1 (val)
        if a1.CheckUserAgreementsUpdatedOnLogin == nil then
            return true
        end

        return a1.CheckUserAgreementsUpdatedOnLogin
    end

    function v1.getAddUserAgreementIdsToSignupRequest() -- Line: 310; upvalues: a1 (val)
        return a1.AddUserAgreementIdsToSignupRequest or false
    end

    function v1.RequireExplicitVoiceConsent() -- Line: 313; upvalues: a1 (val)
        return a1.RequireExplicitVoiceConsent or false
    end

    function v1.getRequireExplicitAvatarVideoConsent() -- Line: 316; upvalues: a1 (val)
        return a1.RequireExplicitAvatarVideoConsent or false
    end

    function v1.getShowVoiceUpsellV2() -- Line: 319; upvalues: a1 (val)
        return a1.ShowVoiceUpsellV2 or false
    end

    function v1.getShouldShowGroupsTile() -- Line: 322; upvalues: a1 (val)
        return a1.ShouldShowGroupsTile or false
    end

    function v1.useLuobuAuthentication() -- Line: 325; upvalues: a1 (val)
        return a1.UseLuobuAuthentication or false
    end

    function v1.useWechatQQAuthentication() -- Line: 328; upvalues: a1 (val)
        return a1.UseWechatQQAuthentication or false
    end

    function v1.useMSDKWebAuthentication() -- Line: 331; upvalues: a1 (val)
        return a1.UseMSDKWebAuthentication or false
    end

    function v1.getQrFriendingEnabled() -- Line: 334; upvalues: a1 (val)
        return a1.QrFriendingEnabled or false
    end

    function v1.getShouldShowCameraPermissionInAgreementsPrompt() -- Line: 337; upvalues: a1 (val)
        return a1.ShouldShowCameraPermissionInAgreementsPrompt or false
    end

    function v1.getExperienceInviteShareLinkEnabled() -- Line: 340; upvalues: a1 (val)
        return a1.ExperienceInviteShareLinkEnabled or false
    end

    function v1.getCsatSurveyRestrictTextInput() -- Line: 343; upvalues: a1 (val)
        return a1.CsatSurveyRestrictTextInput or false
    end

    function v1.useGridPageLayout()
        -- Line: 346
        -- upvalues: IsVRAppBuild (upval), a1 (val), isSubjectToDesktopPolicies (upval)
        if not IsVRAppBuild() then
            if a1.UseGridPageLayout == nil then
                return isSubjectToDesktopPolicies()
            end

            return a1.UseGridPageLayout
        end

        if a1.UseGridPageLayout ~= nil then
            return a1.UseGridPageLayout
        end

        if IsVRAppBuild() then
            return true
        end

        return false
    end

    function v1.usePhoneSearchDiscoverEntry() -- Line: 357; upvalues: a1 (val), isSubjectToDesktopPolicies (upval)
        if a1.UsePhoneSearchDiscoverEntry == nil then
            return not isSubjectToDesktopPolicies()
        end

        return a1.UsePhoneSearchDiscoverEntry
    end

    function v1.getShouldSystemBarUsuallyBePresent()
        -- Line: 364
        -- upvalues: IsVRAppBuild (upval), a1 (val), isTenFootInterface (upval)
        if not IsVRAppBuild() then
            if isTenFootInterface() then
                return true
            end

            return a1.ShouldSystemBarUsuallyBePresent or false
        end

        if a1.ShouldSystemBarUsuallyBePresentForVR ~= nil then
            return a1.ShouldSystemBarUsuallyBePresentForVR
        end

        if IsVRAppBuild() then
            return true
        end

        return false
    end

    function v1.getContactImporterEnabled() -- Line: 377; upvalues: isSubjectToDesktopPolicies (upval), a1 (val)
        if isSubjectToDesktopPolicies() then
            return false
        end

        return a1.ContactImporterEnabled or false
    end

    function v1.getShouldShowSettingsPermissionsAdditionalInstructions() -- Line: 385; upvalues: a1 (val)
        return a1.shouldShowSettingsPermissionsAdditionalInstructions or false
    end

    function v1.getUseVRFTUXPanel() -- Line: 389; upvalues: a1 (val), IsVRAppBuild (upval)
        if a1.UseVRFTUXPanel ~= nil then
            return a1.UseVRFTUXPanel
        end

        if IsVRAppBuild() then
            return true
        end

        return false
    end

    function v1.getWebViewSupport()
        -- Line: 392
        -- upvalues: isRunningInStudio (upval), u83 (upval), a1 (val), IsVRAppBuild (upval)
        if isRunningInStudio() then
            if u83 then
                return false
            end

            return true
        end

        if a1.EnableWebViewSupport ~= nil then
            return a1.EnableWebViewSupport
        end

        if IsVRAppBuild() then
            return false
        end

        return true
    end

    function v1.getUseLuafiedReportFlow()
        -- Line: 403
        -- upvalues: IsVRAppBuild (upval), GetFFlagLuafiedReportEntryPoints (upval), a1 (val)
        -- upvalues: GetFFlagEnableAbuseReport10ft (upval)
        if IsVRAppBuild() and GetFFlagLuafiedReportEntryPoints() then
            if a1.UseLuafiedReportFlow ~= nil then
                return a1.UseLuafiedReportFlow
            end

            if IsVRAppBuild() then
                return true
            end

            return false
        end

        if GetFFlagEnableAbuseReport10ft() then
            return a1.UseLuafiedReportFlow or false
        end

        return nil
    end

    function v1.getThrottleFramerate() -- Line: 412; upvalues: a1 (val), IsVRAppBuild (upval)
        if a1.ThrottleFramerate ~= nil then
            return a1.ThrottleFramerate
        end

        if IsVRAppBuild() then
            return false
        end

        return true
    end

    function v1.getUseRoundedCorners() -- Line: 415; upvalues: IsVRAppBuild (upval), a1 (val)
        if not IsVRAppBuild() then
            return false
        end

        if a1.UseRoundedCorners ~= nil then
            return a1.UseRoundedCorners
        end

        if IsVRAppBuild() then
            return true
        end

        return false
    end

    function v1.getGameInfoShowChatFeatures() -- Line: 422
        return false
    end

    function v1.getDisplayCheckboxInVoiceConsent()
        -- Line: 425
        -- upvalues: GetFFlagSeamlessVoiceConsentToastPolicy (upval), a1 (val)
        if GetFFlagSeamlessVoiceConsentToastPolicy() then
            return a1.DisplayCheckboxInVoiceConsent or false
        end

        return false
    end

    function v1.getExperienceChatAvailability() -- Line: 431; upvalues: a1 (val)
        return a1.ExperienceChatAvailability or "unknown"
    end

    function v1.getInCommsRegionBubble()
        -- Line: 434
        -- upvalues: FFlagAEGIS2UseGuacToShowEnabledMessage (upval), a1 (val)
        if FFlagAEGIS2UseGuacToShowEnabledMessage then
            return a1.InCommsRegionBubble or false
        end

        return false
    end

    function v1.getShowInExpFAEUpsell() -- Line: 440; upvalues: FFlagAEGIS2UseGuacToShowFAEUpsell (upval), a1 (val)
        if FFlagAEGIS2UseGuacToShowFAEUpsell then
            return a1.ShowInExpFAEUpsell or false
        end

        return false
    end

    function v1.getUseAmpV2WizardForVpc() -- Line: 448; upvalues: a1 (val)
        return a1.UseAmpV2WizardForVpc or false
    end

    function v1.getAmpV2VpcExcludedRequestTypes() -- Line: 453; upvalues: a1 (val)
        return a1.AmpV2VpcExcludedRequestTypes or {}
    end

    function v1.getShowFOMOUpsell() -- Line: 456; upvalues: FFlagExpChatUseGuacForFOMOUpsell (upval), a1 (val)
        if FFlagExpChatUseGuacForFOMOUpsell then
            return a1.ShowFOMOUpsell or false
        end

        return false
    end

    function v1.getShowCrossAgeChat() -- Line: 463; upvalues: FFlagExpChatUseGuacForCrossAgeChat (upval), a1 (val)
        if FFlagExpChatUseGuacForCrossAgeChat then
            return a1.ShowCrossAgeExpChat or false
        end

        return false
    end

    function v1.getCanSeeChatTerminology() -- Line: 470; upvalues: a1 (val)
        return a1.canSeeChatTerminology or false
    end

    function v1.getPartyChatReactionsEligible() -- Line: 475; upvalues: a1 (val)
        return a1.PartyChatReactionsEligible == true
    end

    function v1.getAllowCameraMovements() -- Line: 478; upvalues: a1 (val), IsVRAppBuild (upval)
        if a1.AllowCameraMovements ~= nil then
            return a1.AllowCameraMovements
        end

        if IsVRAppBuild() then
            return false
        end

        return true
    end

    function v1.getShouldSkipAvatarLandingPage() -- Line: 481; upvalues: a1 (val), IsVRAppBuild (upval)
        if a1.ShouldSkipAvatarLandingPage ~= nil then
            return a1.ShouldSkipAvatarLandingPage
        end

        if IsVRAppBuild() then
            return true
        end

        return false
    end

    function v1.getShowPassesOnExperienceDetails() -- Line: 484; upvalues: a1 (val)
        return a1.ShowPassesOnExperienceDetails or false
    end

    function v1.getDisableCDLQrCodeForMaquettes()
        -- Line: 487
        -- upvalues: GetFFlagDisableCDLQrCodeForMaquettes (upval), a1 (val)
        if GetFFlagDisableCDLQrCodeForMaquettes() then
            return a1.DisableCDLQrCodeForMaquettes
        end

        return false
    end

    function v1.getDisableIAPEntryPoint() -- Line: 494; upvalues: a1 (val)
        return a1.DisableIAPEntryPoint or false
    end

    function v1.getEnforceAgeRestrictedLogin() -- Line: 497; upvalues: a1 (val)
        return a1.EnforceAgeRestrictedLogin or false
    end

    function v1.getUrlAuthRoutes() -- Line: 500; upvalues: a1 (val)
        local Routes = a1.Routes or {}

        if Routes then
            return Routes.auth or {}
        end

        return {}
    end

    function v1.getShowDisconnectButton() -- Line: 509; upvalues: a1 (val)
        return a1.ShowDisconnectButton or false
    end

    function v1.getUseSingleSignOn() -- Line: 512; upvalues: isRunningInStudio (upval), a1 (val)
        if isRunningInStudio() then
            return false
        end

        return a1.UseSingleSignOn or false
    end

    function v1.getGridCarouselSeeAllTilesEnabled() -- Line: 519; upvalues: a1 (val)
        return a1.UseGridCarouselSeeAllTiles or false
    end

    function v1.getSearchWithoutNavigatingEnabled() -- Line: 522; upvalues: isTenFootInterface (upval), a1 (val)
        if isTenFootInterface() then
            return false
        end

        return a1.SingleSearchPageNoNavigation or false
    end

    function v1.getGameListCategoryScrollListEnabled() -- Line: 528; upvalues: a1 (val)
        return a1.GetGamesListCategoryTabs or false
    end

    function v1.getForceTheme() -- Line: 531; upvalues: Cryo (upval), u27 (upval), a1 (val)
        local v1 = Cryo.List.map(
            u27,
            function(a1) -- Line: 532
                return a1:lower()
            end
        )

        if a1.ForceTheme and Cryo.List.find(v1, a1.ForceTheme:lower()) then
            return a1.ForceTheme
        end

        return nil
    end

    function v1.enableExperienceDetailsPanel() -- Line: 541; upvalues: a1 (val)
        return a1.EnableExperienceDetailsPanel or false
    end

    function v1.getDisableRegularLogin() -- Line: 544; upvalues: a1 (val)
        return not a1.EnableWebViewSupport and not a1.EnableRegularLoginWithoutWebViewSupport
            or false
    end

    function v1.getAllowPlatformAccountSwitching() -- Line: 547; upvalues: a1 (val)
        return a1.AllowPlatformAccountSwitching or false
    end

    function v1.useLegacyCrossPlayApi() -- Line: 550; upvalues: u90 (upval), a1 (val)
        return u90 or a1.useLegacyCrossPlayApi or false
    end

    function v1.useCrossPlaySystemUi() -- Line: 553; upvalues: u108 (upval), a1 (val)
        return u108 or a1.useCrossPlaySystemUi or false
    end

    function v1.getCrossPlayUri() -- Line: 556; upvalues: u114 (upval), a1 (val)
        if u114 ~= "" then
            return u114
        end

        return a1.crossPlayUri or ""
    end

    function v1.getCrossPlayCapabilities()
        -- Line: 563
        -- upvalues: Cryo (upval), a1 (val), CrossPlayCapabilities (upval)
        return Cryo.List.foldLeft(
            a1.crossPlayCapabilities or {},
            function(a1, a2) -- Line: 564; upvalues: Cryo (upval), CrossPlayCapabilities (upval)
                if Cryo.List.find(a1, a2) then
                    return a1
                end

                return Cryo.List.join(
                    a1,
                    {CrossPlayCapabilities[a2]}
                )
            end,
            {}
        )
    end

    function v1.getCrossPlaySettingsKey() -- Line: 574; upvalues: u96 (upval), a1 (val)
        if u96 ~= "" then
            return u96
        end

        return a1.crossPlaySettingsKey or ""
    end

    function v1.getCrossPlayQueryParam() -- Line: 581; upvalues: u102 (upval), a1 (val)
        if u102 ~= "" then
            return u102
        end

        return a1.crossPlayQueryParam or ""
    end

    function v1.getPromotionalEmailsCheckboxEnabled() -- Line: 588; upvalues: a1 (val)
        if game:GetFastFlag("LuaAppPromotionalEmailsCheckboxEnabledInAppPolicy") then
            return a1.PromotionalEmailsCheckboxEnabled or false
        end

        return false
    end

    function v1.getPromotionalEmailsOptInByDefault() -- Line: 595; upvalues: a1 (val)
        if game:GetFastFlag("LuaAppPromotionalEmailsCheckboxEnabledInAppPolicy") then
            return a1.PromotionalEmailsOptInByDefault or false
        end

        return false
    end

    function v1.getSupportsOverscan() -- Line: 602; upvalues: a1 (val)
        return a1.SupportsOverscan or false
    end

    function v1.getUseConsoleGameJoinCard() -- Line: 605; upvalues: a1 (val)
        return a1.UseConsoleGameJoinCard or false
    end

    function v1.getPlatformDisplayName() -- Line: 608; upvalues: a1 (val)
        return a1.platformDisplayName or ""
    end

    function v1.getPlatformAccountName() -- Line: 611; upvalues: a1 (val)
        return a1.platformAccountName or nil
    end

    function v1.getSupportsProfileSwitching() -- Line: 614; upvalues: a1 (val)
        return a1.supportsProfileSwitching or false
    end

    function v1.getMountAllOmniFeedItems() -- Line: 617; upvalues: a1 (val)
        return a1.mountAllOmniFeedItems or false
    end

    function v1.getFriendCodeQrCodeScannerEnabled() -- Line: 620; upvalues: a1 (val)
        return a1.FriendCodeQrCodeScannerEnabled or false
    end

    function v1.getInviteFriendsDisabled() -- Line: 623; upvalues: a1 (val)
        return a1.InviteFriendsDisabled or false
    end

    function v1.getRealNamesInDisplayNamesEnabled() -- Line: 626; upvalues: a1 (val)
        return a1.RealNamesInDisplayNamesEnabled or false
    end

    function v1.getProfileShareLinkEnabled() -- Line: 629; upvalues: a1 (val)
        return a1.ProfileShareLinkEnabled
    end

    function v1.getProfileCopyLinkEnabled() -- Line: 632; upvalues: a1 (val)
        return a1.ProfileCopyLinkEnabled
    end

    function v1.getEnablePremiumUserFeatures()
        -- Line: 635
        -- upvalues: GetFFlagUseEnablePremiumUserFeaturesAppPolicy (upval), a1 (val)
        if GetFFlagUseEnablePremiumUserFeaturesAppPolicy() then
            return a1.EnablePremiumUserFeatures or false
        end

        return nil
    end

    function v1.getEnableDualLogin() -- Line: 641; upvalues: a1 (val)
        return a1.enableDualLogin or false
    end

    function v1.getUseExternalBrowserForAgeGuidelines()
        -- Line: 645
        -- upvalues: GetFFlagUseExternalBrowserForAgeGuidelines10ft (upval), a1 (val)
        if GetFFlagUseExternalBrowserForAgeGuidelines10ft() then
            return a1.UseExternalBrowserForAgeGuidelines or false
        end

        return nil
    end

    function v1.getEnableHomePageAgeBlock() -- Line: 652; upvalues: a1 (val)
        return a1.EnableHomePageAgeBlock or false
    end

    function v1.getEnableUAppAccessBlock() -- Line: 655; upvalues: a1 (val)
        return a1.EnableUAppAccessBlock or false
    end

    function v1.getUAppBlockPageTextMapKey() -- Line: 658; upvalues: a1 (val)
        return a1.UAppBlockPageTextMapKey or nil
    end

    function v1.getUAppBlockPageShouldDisableLogOut() -- Line: 661; upvalues: a1 (val)
        return a1.UAppBlockPageShouldDisableLogOut or nil
    end

    function v1.getContactsToastEnabled() -- Line: 664; upvalues: a1 (val)
        return a1.ContactsToastEnabled or false
    end

    function v1.getEnableProfileQrCode() -- Line: 667; upvalues: a1 (val)
        return a1.EnableProfileQrCode or false
    end

    v1.getEnableRadar = if not FFlagEnableRadar then
        nil
    else
        function() -- Line: 671; upvalues: a1 (val)
            return a1.EnableRadar or false
        end

    function v1.getCanRenderTransferOnProfile()
        -- Line: 675
        -- upvalues: FFlagGuacCanRenderTransferOnProfile (upval), a1 (val)
        if FFlagGuacCanRenderTransferOnProfile then
            return a1.CanRenderTransferOnProfile or false
        end

        return false
    end

    function v1.getShowVNGLoginWithExistingAccountQuickLoginButton() -- Line: 681; upvalues: a1 (val)
        return a1.ShowVNGLoginWithExistingAccountQuickLoginButton or false
    end

    function v1.getUseCrossDeviceLoginByDefault() -- Line: 684; upvalues: a1 (val)
        return a1.UseCrossDeviceLoginByDefault or false
    end

    function v1.getShowVNGAge12Badge() -- Line: 687; upvalues: a1 (val)
        return a1.ShowVNGAge12Badge or false
    end

    function v1.getShowBrazilContentRatingLogo() -- Line: 690; upvalues: a1 (val)
        return a1.ShowBrazilContentRatingLogo or false
    end

    function v1.getUseVNGUserAgreementPopup() -- Line: 693; upvalues: a1 (val)
        return a1.UseVNGUserAgreementPopup or false
    end

    function v1.getRedirectBuyRobuxToVNG() -- Line: 696; upvalues: a1 (val)
        return a1.RedirectBuyRobuxToVNG or false
    end

    function v1.getShowVNGTosForRobuxUpsell() -- Line: 699; upvalues: a1 (val)
        return a1.ShowVNGTosForRobuxUpsell or false
    end

    function v1.getBlockVNGU12SignUpOnClientSide() -- Line: 702; upvalues: a1 (val)
        return a1.BlockVNGU12SignUpOnClientSide or false
    end

    function v1.getMetaSignupMinimumAge() -- Line: 707; upvalues: IsVRAppBuild (upval), a1 (val)
        if not IsVRAppBuild() then
            return nil
        end

        return tonumber(a1.MetaSignupMinimumAge) or 10
    end

    function v1.getUseAgeInput() -- Line: 713; upvalues: a1 (val)
        return a1.UseAgeInput or false
    end

    function v1.getLoginUsernameOnly() -- Line: 716; upvalues: a1 (val)
        return a1.LoginUsernameOnly or false
    end

    function v1.getDisableEmailOTPLogin() -- Line: 719; upvalues: a1 (val)
        return a1.DisableEmailOTPLogin or false
    end

    function v1.getDisableLoginForgotButton() -- Line: 722; upvalues: a1 (val)
        return a1.DisableLoginForgotButton or false
    end

    function v1.getDisableLogOutEmailUpsell() -- Line: 725; upvalues: a1 (val)
        return a1.DisableLogOutEmailUpsell or false
    end

    function v1.getVerifiedSignupCountry() -- Line: 728; upvalues: a1 (val)
        return a1.verifiedSignupCountry or false
    end

    function v1.getParentalConsentAgreementId() -- Line: 732; upvalues: a1 (val)
        return a1.parentalConsentAgreementId or ""
    end

    function v1.getIsStrictComplianceEnabled() -- Line: 736; upvalues: a1 (val)
        return a1.isStrictComplianceEnabled or false
    end

    function v1.getUseKoreaKISAUserAgreementPopup() -- Line: 740; upvalues: a1 (val)
        return a1.useKoreaKISAUserAgreementPopup or false
    end

    function v1.getEnableNotificationPreferencesPage()
        -- Line: 744
        -- upvalues: GetFFlagEnableGateNotificationPreferencesTab (upval), a1 (val)
        if GetFFlagEnableGateNotificationPreferencesTab() then
            return a1.EnableNotificationPreferencesPage or false
        end

        return nil
    end

    function v1.getVNGFormRequired() -- Line: 751; upvalues: a1 (val)
        return a1.VNGFormRequired or false
    end

    function v1.getUpsellVoiceForPhoneVerification() -- Line: 754; upvalues: a1 (val)
        return a1.UpsellVoiceForPhoneVerification or false
    end

    function v1.getIsLinkedVRModeAvailable() -- Line: 757; upvalues: UserInputService (upval)
        local Platform = UserInputService:GetPlatform()
        local v1 = true

        if Platform ~= Enum.Platform.Windows then
            v1 = Platform == Enum.Platform.UWP
        end

        return v1
    end

    function v1.getShouldShowPhoneUpsell() -- Line: 761; upvalues: a1 (val)
        return a1.ShouldShowPhoneUpsell or false
    end

    function v1.getTermsOfUseLink() -- Line: 764; upvalues: a1 (val)
        return a1.TermsOfUseLink or ""
    end

    function v1.getPrivacyPolicyLink() -- Line: 767; upvalues: a1 (val)
        return a1.PrivacyPolicyLink or ""
    end

    function v1.getVngAppUpsell() -- Line: 770; upvalues: FFlagLuaAppHomeVngAppUpsell (upval), a1 (val)
        if FFlagLuaAppHomeVngAppUpsell then
            return a1.VngAppUpsell or false
        end

        return false
    end

    v1.getVngAppUpsellPcLayout = if not FFlagVngAppUpsellPcLayout then
        nil
    else
        function() -- Line: 778; upvalues: a1 (val)
            return a1.VngAppUpsellPcLayout or false
        end

    function v1.getShouldHideContactImporterUpsell() -- Line: 782; upvalues: a1 (val)
        return a1.ShouldHideContactImporterUpsell or false
    end

    function v1.getContactImporterEncouraged() -- Line: 785; upvalues: a1 (val)
        return a1.contactImporterEncouraged or false
    end

    function v1.getFriendRequestNicknamesEnabled() -- Line: 788
        return false
    end

    v1.getShouldShowVpcPlayButtonUpsells = if not FFlagLuaAppParentUpsellPolicy then
        nil
    else
        function() -- Line: 792; upvalues: a1 (val)
            return a1.shouldShowVpcPlayButtonUpsells or false
        end
    v1.getDisablePlayableWhenLoading = if not FFlagLuaAppSupportDisablePlayableWhenLoading then
        nil
    else
        function() -- Line: 797; upvalues: a1 (val)
            return a1.DisablePlayableWhenLoading or false
        end

    function v1.getRenamePaymentsToSpendingTab() -- Line: 801; upvalues: a1 (val)
        return a1.renamePaymentsToSpendingTab or false
    end

    function v1.getNotificationsCanReceiveStream()
        -- Line: 806
        -- upvalues: GetFFlagNotificationsComplianceShouldRestrictStream (upval), a1 (val)
        if GetFFlagNotificationsComplianceShouldRestrictStream() then
            return a1.notificationsCanAccessStream or false
        end

        return nil
    end

    function v1.getNotificationsCanReceivePush() -- Line: 813; upvalues: a1 (val)
        return a1.notificationsCanAccessPush or false
    end

    function v1.getPushNotificationsUpsell() -- Line: 816; upvalues: a1 (val)
        return a1.ShouldShowPushNotificationsUpsell or false
    end

    function v1.getNotificationsCanReceiveExperience() -- Line: 819; upvalues: a1 (val)
        if a1.notificationsCanAccessExperience == nil then
            return true
        end

        return a1.notificationsCanAccessExperience
    end

    function v1.getDisableResellingCollectiblesForCompliance() -- Line: 825; upvalues: a1 (val)
        return a1.DisableResellingCollectiblesForCompliance or false
    end

    function v1.getShowIllegalContentReportingUI() -- Line: 828; upvalues: u144 (upval), a1 (val)
        return u144 or a1.ShowIllegalContentReportingUI or false
    end

    function v1.getEligibleForContentPostFeed() -- Line: 831; upvalues: a1 (val)
        return a1.EligibleForContentPostFeed or false
    end

    function v1.getEligibleForExternalContentSharing() -- Line: 834; upvalues: a1 (val)
        return a1.EligibleForExternalContentSharing or false
    end

    function v1.getEnableContinuousLoad() -- Line: 837; upvalues: a1 (val)
        return a1.EnableContinuousLoad or false
    end

    function v1.getEnableAggregateLikesFavoritesCount() -- Line: 840; upvalues: a1 (val)
        return a1.EnableAggregateLikesFavoritesCount or false
    end

    function v1.getShowUpdatedCameraPath() -- Line: 843; upvalues: a1 (val)
        return a1.showUpdatedCameraPath or false
    end

    function v1.getRenameParentEmailForVerificationUpsell()
        -- Line: 846
        -- upvalues: FFlagRenameParentEmailForVerificationUpsell (upval), a1 (val)
        if FFlagRenameParentEmailForVerificationUpsell() then
            return a1.renameParentEmailForVerificationUpsell or false
        end

        return false
    end

    function v1.getKeystrokeCollectionEnabled() -- Line: 853; upvalues: a1 (val)
        if game:GetFastFlag("BehaviorCollectionControlEnabled") then
            return a1.EnableKeystrokeCollection or false
        end

        return false
    end

    function v1.getCanUsePlatformChat() -- Line: 861; upvalues: u159 (upval), a1 (val), FFlagAppChatOnConsoles (upval)
        if u159 then
            return a1.CanUsePlatformChat or false
        end

        if FFlagAppChatOnConsoles then
            return a1.CanUsePlatformChat2 or false
        end

        return a1.CanUsePlatformChat or false
    end

    function v1.getCanSeeChatTab() -- Line: 871; upvalues: u159 (upval), a1 (val), FFlagAppChatOnConsoles (upval)
        if u159 then
            return a1.CanSeeChatTab or false
        end

        if FFlagAppChatOnConsoles then
            return a1.CanSeeChatTab2 or false
        end

        return a1.CanSeeChatTab or false
    end

    function v1.getCanSeeFriendsTab()
        -- Line: 885
        -- upvalues: FFlagFriendsChatDiscloseUpdateSecondVersion (upval)
        -- upvalues: FFlagFriendsChatEnableConversationConsent (upval), FFlagFriendsChatHasFriendsGate (upval)
        -- upvalues: FFlagFriendsChatSuggestedUsers (upval), a1 (val)
        local v1 = {
            ContextCard = true,
            VR = false,
            Console = false,
            Gamepad = false,
            ContextCardUkCopy = FFlagFriendsChatDiscloseUpdateSecondVersion,
            ConversationConsent = FFlagFriendsChatEnableConversationConsent,
            FriendCountGate = FFlagFriendsChatHasFriendsGate and not FFlagFriendsChatSuggestedUsers,
        }

        for i, j in a1.FriendsTabRequiredCapabilities or {} do
            if not v1[j] then
                return false
            end
        end

        return true
    end

    function v1.getHidesGamesTab() -- Line: 907; upvalues: FFlagEnableAndroidTvAppPolicies (upval), a1 (val)
        if FFlagEnableAndroidTvAppPolicies then
            return a1.HidesGamesTab or false
        end

        return false
    end

    function v1.getShowDisclaimerLinkForUnderageSignupsOnAllSignupPages()
        -- Line: 915
        -- upvalues: GetFFlagEnableMultiPageSignup (upval), a1 (val)
        if not GetFFlagEnableMultiPageSignup()
            or a1.ShowTermsAndPrivacyPolicyLinksForAllPagesU13Signup == nil then
            return true
        end

        return a1.ShowTermsAndPrivacyPolicyLinksForAllPagesU13Signup
    end

    function v1.getAgeCutoffForShowDisclaimerLinkForUnderageSignupsOnAllSignupPages()
        -- Line: 924
        -- upvalues: GetFIntExclusiveFallbackExclusiveUnderageCutoffForMultiPageSignup (upval)
        -- upvalues: GetFFlagEnableMultiPageSignup (upval), a1 (val)
        local v1 = GetFIntExclusiveFallbackExclusiveUnderageCutoffForMultiPageSignup()

        if not GetFFlagEnableMultiPageSignup()
            or a1.AgeCutoffForShowDisclaimerLinkForUnderageSignupsOnAllSignupPages == nil then
            return v1
        end

        return a1.AgeCutoffForShowDisclaimerLinkForUnderageSignupsOnAllSignupPages
    end

    function v1.getRobuxUpsellFlowMobile() -- Line: 934; upvalues: a1 (val)
        return a1.useMobileRobuxUpsellFlow or false
    end

    function v1.getUsePaymentPlatformMicrosoftStore()
        -- Line: 937
        -- upvalues: FFlagEnableMicrosoftStorePaymentsPlatform (upval), a1 (val)
        if FFlagEnableMicrosoftStorePaymentsPlatform then
            return a1.usePaymentPlatformMicrosoftStore or false
        end

        return false
    end

    function v1.getMicSettingsDirectionsLocaleKey() -- Line: 944; upvalues: a1 (val)
        return a1.micSettingsDirectionsLocaleKey or nil
    end

    function v1.getMicSettingsDeeplinkDirectionsLocaleKey() -- Line: 947; upvalues: a1 (val)
        return a1.micSettingsDeeplinkDirectionsLocaleKey or nil
    end

    function v1.getRequiresAppRestartOnMicAccessChange() -- Line: 950; upvalues: a1 (val)
        return a1.requiresAppRestartOnMicAccessChange or false
    end

    function v1.getRenameFriendsToConnections()
        -- Line: 953
        -- upvalues: FFlagEnableFriendsRenamingForAll (upval), a1 (val)
        if FFlagEnableFriendsRenamingForAll then
            return true
        end

        return a1.renameFriendsToConnections or false
    end

    function v1.getShareSheetEnabled() -- Line: 959; upvalues: a1 (val)
        return a1.shareSheetEnabled or false
    end

    function v1.getShowAppIconSetting() -- Line: 962; upvalues: a1 (val)
        return a1.ShowAppIconSetting or false
    end

    function v1.getAppThemesAccess() -- Line: 966; upvalues: a1 (val)
        return a1.AppThemesAccess
    end

    function v1.getCanAccessTrustedContacts() -- Line: 969; upvalues: a1 (val)
        return a1.canAccessTrustedContacts or false
    end

    function v1.getExperienceDetailsNoticeType() -- Line: 972; upvalues: a1 (val)
        return a1.experienceDetailsNoticeType or nil
    end

    function v1.getRequiresOSAFriendingEducation() -- Line: 975; upvalues: a1 (val)
        return a1.requiresOSAFriendingEducation or false
    end

    function v1.getSocialGraphSyncEnabled() -- Line: 978; upvalues: a1 (val)
        return a1.SocialGraphSyncEnabled or false
    end

    function v1.getAccountDisambiguationDisabled() -- Line: 981; upvalues: a1 (val)
        return a1.AccountDisambiguationDisabled or false
    end

    function v1.getHasWebViewSupportForFAE() -- Line: 984; upvalues: a1 (val)
        return a1.hasWebViewSupportForFAE or false
    end

    function v1.getLinkedAuthEndpointsEnabled() -- Line: 987; upvalues: a1 (val)
        return a1.LinkedAuthEndpointsEnabled or false
    end

    function v1.getLinkingPlatform() -- Line: 990; upvalues: a1 (val)
        return a1.LinkingPlatform or nil
    end

    function v1.getUsePaymentPlatformMilkyWayStore()
        -- Line: 993
        -- upvalues: FFlagEnableMilkyWayPaymentsPlatformV2 (upval), a1 (val)
        if FFlagEnableMilkyWayPaymentsPlatformV2 then
            return a1.usePaymentPlatformMilkyWayStore or false
        end

        return false
    end

    function v1.getScreentimeMoreTimeOptionEnabled()
        -- Line: 999
        -- upvalues: FFlagEnableScreentimeMoreTimeOption (upval), a1 (val)
        if FFlagEnableScreentimeMoreTimeOption then
            return a1.ScreentimeMoreTimeOptionEnabled or false
        end

        return false
    end

    function v1.getDisablePremiumEntrypoint() -- Line: 1005; upvalues: u132 (upval), a1 (val)
        if u132 then
            return a1.DisablePremiumEntrypoint or a1.DisablePremiumEntryPoint or false
        end

        return false
    end

    function v1.getDisableBlackbirdEntrypoints() -- Line: 1011; upvalues: u138 (upval), a1 (val)
        if u138 then
            return a1.DisableBlackbirdEntrypoints or false
        end

        return false
    end

    function v1.getEnableGiftcardsWithRedeem() -- Line: 1017; upvalues: a1 (val)
        return a1.EnableGiftcardsWithRedeem or false
    end

    function v1.getGiftCardSourceRefOverride() -- Line: 1020; upvalues: a1 (val)
        return a1.GiftCardSourceRefOverride or ""
    end

    function v1.getSignupCheckboxDisabled() -- Line: 1023; upvalues: u126 (upval), a1 (val)
        if u126 then
            return a1.DisableSignupCheckbox or false
        end

        return false
    end

    function v1.getShouldShowFaceIDText()
        -- Line: 1029
        -- upvalues: FFlagEnableFaceIDTextOnAddAuthMethodPage (upval), a1 (val)
        if FFlagEnableFaceIDTextOnAddAuthMethodPage then
            return a1.ShouldShowFaceIDText or false
        end

        return false
    end

    function v1.getExcludeCrossDeviceSignIn() -- Line: 1036; upvalues: a1 (val)
        return a1.ExcludeCrossDeviceSignIn or false
    end

    function v1.getExcludePasskeyLogin() -- Line: 1039; upvalues: a1 (val)
        return a1.ExcludePasskeyLogin or false
    end

    function v1.getExcludeExternalIdentityLogin() -- Line: 1042; upvalues: a1 (val)
        return a1.ExcludeExternalIdentityLogin ~= false
    end

    function v1.getExternalIdentityAppleUsesBrowserSignIn() -- Line: 1045; upvalues: a1 (val)
        return a1.ExternalIdentityAppleUsesBrowserSignIn or false
    end

    function v1.getExcludeExternalIdentityOtherSignInOptions() -- Line: 1048; upvalues: a1 (val)
        return a1.ExcludeExternalIdentityOtherSignInOptions ~= false
    end

    function v1.getExcludeUsernamePasswordSignIn() -- Line: 1052; upvalues: a1 (val)
        return a1.ExcludeUsernamePasswordSignIn or false
    end

    function v1.getExcludeEmailPasswordSignIn() -- Line: 1055; upvalues: a1 (val)
        return a1.ExcludeEmailPasswordSignIn or false
    end

    function v1.getExcludePhoneNumberPasswordSignIn() -- Line: 1058; upvalues: a1 (val)
        return a1.ExcludePhoneNumberPasswordSignIn or false
    end

    function v1.getExcludeAccountSwitcher() -- Line: 1061; upvalues: a1 (val)
        return a1.ExcludeAccountSwitcher or false
    end

    function v1.getAccountSwitcherEnabled() -- Line: 1064; upvalues: a1 (val)
        return a1.AccountSwitcherEnabled or false
    end

    function v1.getAccountPickerEnabled() -- Line: 1067; upvalues: a1 (val)
        return a1.AccountPickerEnabled or false
    end

    function v1.getExcludeUsernameUpdateModeration() -- Line: 1070; upvalues: a1 (val)
        return a1.ExcludeUsernameUpdateModeration or false
    end

    v1.getMorePageExitButtonEnabled = if not FFlagEnableMorePageExitButtonSupport then
        nil
    else
        function() -- Line: 1074; upvalues: a1 (val)
            return a1.MorePageExitButtonEnabled or false
        end
    v1.getMoreGridDirectionalLayoutPreferred = if not FFlagEnableMorePageDirectionalLayoutRolloutFix then
        nil
    else
        function() -- Line: 1079; upvalues: a1 (val)
            return a1.MoreGridDirectionalLayoutPreferred or false
        end

    function v1.getShouldUseDMCCALegalDisclosureInApp() -- Line: 1083; upvalues: a1 (val)
        return a1.ShouldUseDMCCALegalDisclosureInApp or false
    end

    function v1.getCanAccessParty() -- Line: 1086; upvalues: a1 (val)
        if a1.CanAccessParty == nil then
            return true
        end

        return a1.CanAccessParty
    end

    function v1.getRedeemTileEnabled() -- Line: 1092; upvalues: a1 (val)
        return a1.RedeemTileEnabled or false
    end

    function v1.getMomentsFeatureList() -- Line: 1096; upvalues: u120 (upval), a1 (val)
        if u120 and u120 ~= "" then
            return string.split(u120, ",")
        end

        if a1.MomentsFeatureList ~= nil then
            return a1.MomentsFeatureList
        end

        return {}
    end

    function v1.getShowInContextPersonalizedRecommendationsMomentsFeed() -- Line: 1102; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsMomentsFeed or false
    end

    v1.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences = if not FFlagSduiConditionalPropsAppPolicyCondition then
        nil
    else
        function() -- Line: 1106; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsSearchOmnisearchExperiences or false
        end
    v1.getShowInContextPersonalizedRecommendationsSearchPowerSearch = if not FFlagSduiConditionalPropsAppPolicyCondition then
        nil
    else
        function() -- Line: 1111; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsSearchPowerSearch or false
        end
    v1.getShowInContextPersonalizedRecommendationsSearchMarketplace = if FFlagSduiConditionalPropsAppPolicyCondition then
        function() -- Line: 1117; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsSearchMarketplace or false
        end
    else
        if not FFlagAXPersonalizedRecommendationsMenu then
            nil
        else
            function() -- Line: 1117; upvalues: a1 (val)
                return a1.showInContextPersonalizedRecommendationsSearchMarketplace or false
            end
    v1.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems = if not FFlagSduiConditionalPropsAppPolicyCondition then
        nil
    else
        function() -- Line: 1122; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsSearchOmnisearchGameItems or false
        end
    v1.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou = if not FFlagSduiConditionalPropsAppPolicyCondition then
        nil
    else
        function() -- Line: 1127; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsHomeRecommendedForYou or false
        end

    function v1.getShowInContextPersonalizedRecommendationsSettings() -- Line: 1131; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsSettings or false
    end

    function v1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow()
        -- Line: 1134
        -- upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow or false
    end

    function v1.getShowInContextPersonalizedRecommendationsHomePeopleYouMayKnow() -- Line: 1137; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsHomePeopleYouMayKnow or false
    end

    function v1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsSearch() -- Line: 1140; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsFriendsAddFriendsSearch or false
    end

    function v1.getShowInContextPersonalizedRecommendationsSearchOmnisearchPeople() -- Line: 1143; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsSearchOmnisearchPeople or false
    end

    function v1.getShowInContextPersonalizedRecommendationsExperienceDetailsStore() -- Line: 1146; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsExperienceDetailsStore or false
    end

    v1.getSupportCenterEnabled = if not GetFFlagEnableSupportCenter() then
        nil
    else
        function() -- Line: 1150; upvalues: a1 (val)
            return a1.SupportCenterEnabled or false
        end

    function v1.getShouldUseVibrationInsteadOfHaptics() -- Line: 1154; upvalues: a1 (val)
        return a1.ShouldUseVibrationInsteadOfHaptics or false
    end

    function v1.getRawPolicy() -- Line: 1157; upvalues: a1 (val)
        return a1
    end

    function v1.getStickyShortcutBarEnabled() -- Line: 1160; upvalues: a1 (val)
        return a1.StickyShortcutBarEnabled or false
    end

    v1.getAccountType = if not FFlagEnableCoreContentAccountType then
        nil
    else
        function() -- Line: 1164; upvalues: a1 (val)
            return a1.AccountType
        end

    function v1.getCoreContentBadgeText() -- Line: 1168; upvalues: a1 (val)
        return a1.CoreContentBadgeText
    end

    v1.getShowUncheckedBadge = if FFlagEnableFlyoutUncheckedBadge then
        function() -- Line: 1172; upvalues: a1 (val)
            return a1.ShowUncheckedBadge
        end
    else
        if not FFlagEnableNonFlyoutUncheckedBadge then
            nil
        else
            function() -- Line: 1172; upvalues: a1 (val)
                return a1.ShowUncheckedBadge
            end

    function v1.getShowUncheckedBadgeForAccountSwitcher() -- Line: 1176; upvalues: a1 (val)
        return a1.ShowUncheckedBadge
    end

    function v1.getShowGameAgeRating() -- Line: 1179; upvalues: a1 (val)
        return a1.ShowGameAgeRating or false
    end

    function v1.getDefaultTheme() -- Line: 1182; upvalues: a1 (val)
        return a1.DefaultTheme
    end

    v1.getDevicePreferencesPersistentPresenceVariant = if not u71 then
        nil
    else
        function() -- Line: 1186; upvalues: a1 (val)
            return a1.DevicePreferencesPersistentPresenceVariant
        end
    v1.getCancelSearchOnLostFocus = if not FFlagUsesCancelSearchAppPolicy then
        nil
    else
        function() -- Line: 1191; upvalues: a1 (val)
            if a1.CancelSearchOnLostFocus == nil then
                return true
            end

            return a1.CancelSearchOnLostFocus
        end
    v1.getCanViewBuild = if not FFlagAppNavMyStatsTab then
        nil
    else
        function() -- Line: 1199; upvalues: a1 (val)
            return a1.CanViewBuild or false
        end
    v1.getCanUseBuild = if not FFlagAppNavMyStatsTab then
        nil
    else
        function() -- Line: 1204; upvalues: a1 (val)
            return a1.CanUseBuild or false
        end

    function v1.getCanViewBuildComingSoon() -- Line: 1208; upvalues: a1 (val)
        return a1.CanViewBuildComingSoon or false
    end

    function v1.getEnableInAppFeedbackAbuseReport() -- Line: 1211; upvalues: a1 (val)
        return a1.EnableInAppFeedbackAbuseReport or false
    end

    function v1.getShouldFullscreenElementsIgnoreSafeArea() -- Line: 1214; upvalues: a1 (val)
        return a1.ShouldFullscreenElementsIgnoreSafeArea or false
    end

    v1.getPinExperienceTargetDestination = if not FFlagAddPinExperienceTargetDestinationGUACPolicy then
        nil
    else
        function() -- Line: 1218; upvalues: a1 (val)
            return a1.PinExperienceTargetDestination or "HomeScreen"
        end

    function v1.getFlyoutSidePanelEnabled() -- Line: 1222; upvalues: a1 (val)
        return a1.FlyoutSidePanelEnabled or false
    end

    function v1.getLearnPlaceEnabled() -- Line: 1225; upvalues: a1 (val)
        return a1.LearnPlaceEnabled or false
    end

    function v1.getShowInContextPersonalizedRecommendationsInExperienceShop() -- Line: 1228; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsInExperienceShopRecommendedItems or false
    end

    function v1.getShowInContextPersonalizedRecommendationsInExperienceBuyRobux() -- Line: 1231; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsInExperienceBuyRobux or false
    end

    function v1.getShowInContextPersonalizedRecommendationsExperienceDetailsBuyRobux()
        -- Line: 1234
        -- upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsExperienceDetailsBuyRobux or false
    end

    function v1.getShowInContextPersonalizedRecommendationsMarketplaceBuyRobux() -- Line: 1237; upvalues: a1 (val)
        return a1.showInContextPersonalizedRecommendationsMarketplaceBuyRobux or false
    end

    v1.getShowInContextPersonalizedRecommendationsMarketplaceHome = if not FFlagAXPersonalizedRecommendationsMenu then
        nil
    else
        function() -- Line: 1241; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsMarketplaceHome or false
        end
    v1.getShowInContextPersonalizedRecommendationsAvatarCustomize = if not FFlagAXPersonalizedRecommendationsMenu then
        nil
    else
        function() -- Line: 1246; upvalues: a1 (val)
            return a1.showInContextPersonalizedRecommendationsAvatarCustomize or false
        end

    return v1
end