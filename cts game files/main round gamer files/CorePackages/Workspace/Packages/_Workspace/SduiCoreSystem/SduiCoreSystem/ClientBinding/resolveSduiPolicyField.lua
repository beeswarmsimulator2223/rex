-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.resolveSduiPolicyField
-- Decompile time: 9.23 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SduiPolicyFieldKey = require(SduiCoreSystem.ClientBinding.SduiPolicyFieldKey)

require(Parent.UniversalAppPolicy)

local FFlagSduiConditionalPropsAppPolicyCondition = require(Parent.SharedFlags).FFlagSduiConditionalPropsAppPolicyCondition

return function(a1, a2)
    -- Line: 18
    -- upvalues: FFlagSduiConditionalPropsAppPolicyCondition (val), SduiPolicyFieldKey (val)
    -- types: a2: string
    if FFlagSduiConditionalPropsAppPolicyCondition then
        if a2 == SduiPolicyFieldKey.showInContextPersonalizedRecommendationsSearchOmnisearchExperiences then
            return true, a1.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
        end

        if a2 == SduiPolicyFieldKey.showInContextPersonalizedRecommendationsSearchPowerSearch then
            return true, a1.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
        end

        if a2 == SduiPolicyFieldKey.showInContextPersonalizedRecommendationsSearchMarketplace then
            return true, a1.getShowInContextPersonalizedRecommendationsSearchMarketplace()
        end

        if a2 == SduiPolicyFieldKey.showInContextPersonalizedRecommendationsSearchOmnisearchGameItems then
            return true, a1.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
        end

        if a2 == SduiPolicyFieldKey.showInContextPersonalizedRecommendationsSettings then
            return true, a1.getShowInContextPersonalizedRecommendationsSettings()
        end
    end

    if a2 == SduiPolicyFieldKey.SearchBar then
        return true, a1.getSearchBar()
    end

    if a2 == SduiPolicyFieldKey.GameDetailsMorePage then
        return true, a1.getGameDetailsMorePage()
    end

    if a2 == SduiPolicyFieldKey.GameDetailsSubtitle then
        return true, a1.getGameDetailsSubtitle()
    end

    if a2 == SduiPolicyFieldKey.GameDetailsPlayWithFriends then
        return true, a1.getGameDetailsPlayWithFriends()
    end

    if a2 == SduiPolicyFieldKey.ShowGlobalCounters then
        return true, a1.getShowGlobalCounters()
    end

    if a2 == SduiPolicyFieldKey.GameInfoList then
        return true, a1.getGameInfoList()
    end

    if a2 == SduiPolicyFieldKey.GamePlaysAndRatings then
        return true, a1.getGamePlaysAndRatings()
    end

    if a2 == SduiPolicyFieldKey.GameReportingDisabled then
        return true, a1.getGameReportingDisabled()
    end

    if a2 == SduiPolicyFieldKey.RecommendedGames then
        return true, a1.getRecommendedGames()
    end

    if a2 == SduiPolicyFieldKey.SocialLinks then
        return true, a1.getSocialLinks()
    end

    if a2 == SduiPolicyFieldKey.SocialGroupLinks then
        return true, a1.getSocialGroupLinks()
    end

    if a2 == SduiPolicyFieldKey.CommunityLinksEnabled then
        return true, a1.getCommunityLinksEnabled()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowBadges then
        return true, a1.getGameInfoShowBadges()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowCreated then
        return true, a1.getGameInfoShowCreated()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowGamepasses then
        return true, a1.getGameInfoShowGamepasses()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowGenre then
        return true, a1.getGameInfoShowGenre()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowSubgenre then
        return true, a1.getGameInfoShowSubgenre()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowMaxPlayers then
        return true, a1.getGameInfoShowMaxPlayers()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowServers then
        return true, a1.getGameInfoShowServers()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowUpdated then
        return true, a1.getGameInfoShowUpdated()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowAgeRecommendation then
        return true, a1.getGameInfoShowAgeRecommendation()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowVoiceAndChatFeatures then
        return true, a1.getGameInfoShowVoiceAndChatFeatures()
    end

    if a2 == SduiPolicyFieldKey.GameInfoShowChatFeatures then
        return true, a1.getGameInfoShowChatFeatures()
    end

    if a2 == SduiPolicyFieldKey.GameInfoListDeveloper then
        return true, a1.getGameInfoListDeveloper()
    end

    if a2 == SduiPolicyFieldKey.GameInfoListShowRNVDeveloper then
        return true, a1.getGameInfoListShowRNVDeveloper()
    end

    if a2 == SduiPolicyFieldKey.ShowPassesOnExperienceDetails then
        return true, a1.getShowPassesOnExperienceDetails()
    end

    if a2 == SduiPolicyFieldKey.EnableAggregateLikesFavoritesCount then
        return true, a1.getEnableAggregateLikesFavoritesCount()
    end

    if a2 == SduiPolicyFieldKey.ExperienceDetailsNoticeType then
        return true, a1.getExperienceDetailsNoticeType()
    end

    if a2 == SduiPolicyFieldKey.NotificationsCanReceiveExperience then
        return true, a1.getNotificationsCanReceiveExperience()
    end

    if a2 == SduiPolicyFieldKey.InviteFriendsDisabled then
        return true, a1.getInviteFriendsDisabled()
    end

    if a2 == SduiPolicyFieldKey.WebViewSupport then
        return true, a1.getWebViewSupport()
    end

    if a2 == SduiPolicyFieldKey.UseRoundedCorners then
        return true, a1.getUseRoundedCorners()
    end

    if a2 == SduiPolicyFieldKey.RenameFriendsToConnections then
        return true, a1.getRenameFriendsToConnections()
    end

    if a2 == SduiPolicyFieldKey.UseLuafiedReportFlow then
        return true, a1.getUseLuafiedReportFlow()
    end

    if a2 == SduiPolicyFieldKey.ExperienceInviteShareLinkEnabled then
        return true, a1.getExperienceInviteShareLinkEnabled()
    end

    if a2 == SduiPolicyFieldKey.ExperienceChatAvailability then
        return true, a1.getExperienceChatAvailability()
    end

    if a2 == SduiPolicyFieldKey.DisableIAPEntryPoint then
        return true, a1.getDisableIAPEntryPoint()
    end

    if a2 == SduiPolicyFieldKey.PurchasePromptIncludingWarning then
        return true, a1.getPurchasePromptIncludingWarning()
    end

    if a2 == SduiPolicyFieldKey.DisableResellingCollectiblesForCompliance then
        return true, a1.getDisableResellingCollectiblesForCompliance()
    end

    if a2 == SduiPolicyFieldKey.CatalogPremiumCategory then
        return true, a1.getCatalogPremiumCategory()
    end

    if a2 == SduiPolicyFieldKey.CatalogPremiumContent then
        return true, a1.getShowCatalogPremiumContent()
    end

    if a2 == SduiPolicyFieldKey.ShowVNGTosForRobuxUpsell then
        return true, a1.getShowVNGTosForRobuxUpsell()
    end

    if a2 == SduiPolicyFieldKey.ShouldUseDMCCALegalDisclosureInApp then
        return true, a1.getShouldUseDMCCALegalDisclosureInApp()
    end

    if a2 == SduiPolicyFieldKey.RedirectBuyRobuxToVNG then
        return true, a1.getRedirectBuyRobuxToVNG()
    end

    if a2 == SduiPolicyFieldKey.RobuxUpsellFlowMobile then
        return true, a1.getRobuxUpsellFlowMobile()
    end

    if a2 == SduiPolicyFieldKey.EnablePremiumUserFeatures then
        return true, a1.getEnablePremiumUserFeatures()
    end

    if a2 == SduiPolicyFieldKey.DisablePremiumEntrypoint then
        return true, a1.getDisablePremiumEntrypoint()
    end

    return false, nil
end