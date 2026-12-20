-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiDataBinder
-- Decompile time: 82.01 ms

local LocalizationService = game:GetService("LocalizationService")
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.ServiceContractsProto)

local DataHydration = require(Parent.DataHydration)
require(Parent.Signals)

local Display = require(Parent.Display)
local Responsive = require(Parent.Responsive)
local SduiDataBindingResponsiveFieldName = require(SduiCoreSystem.ClientBinding.SduiDataBindingFieldNames).SduiDataBindingResponsiveFieldName
local tryGetPathFromData = require(SduiCoreSystem.ClientBinding.tryGetPathFromData)
local SduiDataBindingContentType = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local SduiDataBinderTransformUtils = require(SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils)
local getZendeskUrl = require(Parent.DiscoveryUtils).getZendeskUrl
local getSduiPolicyStore = require(SduiCoreSystem.ClientBinding.getSduiPolicyStore)
local resolveSduiPolicyField = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)
local getSduiServiceDependenciesStore = require(SduiCoreSystem.ClientBinding.getSduiServiceDependenciesStore)
local getSduiClientPageScope = require(SduiCoreSystem.ClientBinding.getSduiClientPageScope)
local SduiCapabilities = require(SduiCoreSystem.ClientBinding.SduiCapabilities)

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
require(SduiCoreSystem.SduiBuilderTypes)

local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpKeepFullPageOnPortraitRotation = SharedFlags.FFlagLuaAppEdpKeepFullPageOnPortraitRotation
local FFlagSduiMarketplaceCatalogCategorySupport = SharedFlags.FFlagSduiMarketplaceCatalogCategorySupport
local FFlagSduiMarketplaceCatalogSortSupport = SharedFlags.FFlagSduiMarketplaceCatalogSortSupport
local FFlagSduiAddMarketplaceEntityDataHydration = SharedFlags.FFlagSduiAddMarketplaceEntityDataHydration
local FFlagSduiAddCollectibleItemDataHydration = SharedFlags.FFlagSduiAddCollectibleItemDataHydration
local FFlagSduiLeaderboardComponent = SharedFlags.FFlagSduiLeaderboardComponent
local FFlagSduiCapabilityBindings = SharedFlags.FFlagSduiCapabilityBindings
local FFlagSduiSupportRatingNoPercent = SharedFlags.FFlagSduiSupportRatingNoPercent
local FFlagSduiAddMarketplaceItemFavoriteHydration = require(SduiCoreSystem.FFlagSduiAddMarketplaceItemFavoriteHydration)
local FFlagSduiUniverseOnlyFetchFetchableFields = SharedFlags.FFlagSduiUniverseOnlyFetchFetchableFields
local FFlagSduiBuyRobuxHydration = SharedFlags.FFlagSduiBuyRobuxHydration
local FFlagSduiToggleGamePassVote = SharedFlags.FFlagSduiToggleGamePassVote
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local DataStatus = DataHydration.DataHydrationTypes.DataStatus
local protobufTimestampToLocalTimeString = SduiDataBinderTransformUtils.protobufTimestampToLocalTimeString

local function updateBadgesInfoStore(a1) -- Line: 81; upvalues: DataHydration (val); types: a1: table
    DataHydration.Badges.getBadgeInfoStore(false).updateBadges(a1)
end

local function updateCreatorInfoStore(a1) -- Line: 85; upvalues: DataHydration (val); types: a1: table
    DataHydration.Creator.getCreatorInfoStore(false).updateCreatorInfos(a1)
end

local function updateGameInfos(a1) -- Line: 89; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getGameInfoStore(false).updateGameInfos(a1, false)
end

local function updateAgeRecommendations(a1) -- Line: 95; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getAgeRecommendationStore(false).updateAgeRecommendations(a1)
end

local function updateSocialLinkInfos(a1) -- Line: 99; upvalues: DataHydration (val); types: a1: table
    DataHydration.SocialLink.getSocialLinkInfoStore(false).updateSocialLinkInfos(a1)
end

local function updateMediaAssetStore(a1) -- Line: 103; upvalues: DataHydration (val); types: a1: table
    DataHydration.MediaAsset.getMediaAssetStore(false).updateMediaAssets(a1)
end

local function updateExperienceEventInfoStore(a1) -- Line: 107; upvalues: DataHydration (val); types: a1: table
    DataHydration.ExperienceEvents.getExperienceEventInfoStore(false).updateExperienceEventInfos(a1)
end

local function updateMarketplaceCatalogCategoryStore(a1)
    -- Line: 111
    -- upvalues: DataHydration (val)
    -- types: a1: table
    DataHydration.MarketplaceCatalogCategory.getMarketplaceCatalogCategoryStore(false).updateMarketplaceCatalogCategories(a1)
end

local function updateMarketplaceCatalogSortStore(a1) -- Line: 117; upvalues: DataHydration (val); types: a1: table
    DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).updateMarketplaceCatalogSorts(a1)
end

local function updateMarketplaceAssetInfoStore(a1) -- Line: 121; upvalues: DataHydration (val); types: a1: table
    DataHydration.MarketplaceAsset.getMarketplaceAssetStore(false).updateMarketplaceAssetInfos(a1)
end

local function updateMarketplaceBundleInfoStore(a1) -- Line: 125; upvalues: DataHydration (val); types: a1: table
    DataHydration.MarketplaceBundle.getMarketplaceBundleStore(false).updateMarketplaceBundleInfos(a1)
end

local function updateMarketplaceLookInfoStore(a1) -- Line: 129; upvalues: DataHydration (val); types: a1: table
    DataHydration.MarketplaceLook.getMarketplaceLookStore(false).updateMarketplaceLookInfos(a1)
end

local function updateMarketplaceAssetFavoriteStore(a1) -- Line: 133; upvalues: DataHydration (val); types: a1: table
    DataHydration.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore(false).updateItems(a1)
end

local function updateMarketplaceBundleFavoriteStore(a1)
    -- Line: 137
    -- upvalues: DataHydration (val)
    -- types: a1: table
    DataHydration.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore(false).updateItems(a1)
end

local function updateCollectibleItemInfoStore(a1) -- Line: 141; upvalues: DataHydration (val); types: a1: table
    DataHydration.CollectibleItem.getCollectibleItemStore(false).updateCollectibleItemInfos(a1)
end

local function updateLeaderboardStatsStore(a1) -- Line: 145; upvalues: DataHydration (val); types: a1: table
    DataHydration.LeaderboardStats.getLeaderboardStatsStore(false).updateLeaderboardStatsBatch(a1)
end

local function updateGamePassStore(a1) -- Line: 149; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getGamePassStore(false).updateGamePassInfos(a1)
end

local function updateGamePassVoteStore(a1) -- Line: 160; upvalues: DataHydration (val); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = {
            totalUpVotes = tonumber(j.totalUpVotes) or 0,
            totalDownVotes = tonumber(j.totalDownVotes) or 0,
            userVote = j.userVote,
        }
        v2[i] = v1
    end

    DataHydration.Game.getGamePassVoteStore(false).updateGamePassVotes(v2)
end

local function updatePlayabilityStore(a1) -- Line: 172; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getPlayabilityStore(false).updatePlayabilities(a1)
end

local function updateGameDeveloperProductStore(a1) -- Line: 176; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getGameDeveloperProductStore(false).updateGameDeveloperProductInfos(a1)
end

local function updateGameSubscriptionStore(a1) -- Line: 180; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfos(a1)
end

local function updateNotificationBadgeStore(a1) -- Line: 184; upvalues: DataHydration (val); types: a1: table
    DataHydration.NotificationBadge.getNotificationBadgeStore(false).updateNotificationBadges(a1)
end

local function updateBuyRobuxStores(a1) -- Line: 188; upvalues: DataHydration (val); types: a1: table
    local BuyRobux = DataHydration.BuyRobux

    if a1.buyRobuxOneTimeProduct then
        BuyRobux.getOneTimeProductStore(false).updateInfos(a1.buyRobuxOneTimeProduct)
    end

    if a1.buyRobuxSubscriptionProduct then
        BuyRobux.getSubscriptionProductStore(false).updateInfos(a1.buyRobuxSubscriptionProduct)
    end

    if a1.buyRobuxPendingTransfer then
        BuyRobux.getPendingTransferStore(false).updateInfos(a1.buyRobuxPendingTransfer)
    end

    if a1.buyRobuxBonusItem then
        BuyRobux.getBonusItemStore(false).updateInfos(a1.buyRobuxBonusItem)
    end
end

local function updateFavoritesStore(a1) -- Line: 209; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getFavoritesStore(false).updateItems(a1)
end

local function updateUserVoteStore(a1) -- Line: 213; upvalues: DataHydration (val); types: a1: table
    DataHydration.Game.getVotesStore(false).updateUserVoteItems(a1)
end

local function updateVoteCountsFromUniverses(a1) -- Line: 220; upvalues: DataHydration (val); types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = false

    for i, j in a1 do
        v1 = tonumber(j.totalUpVotes)
        v2 = tonumber(j.totalDownVotes)

        if v1 and v2 then
            v3[i] = {upVotes = v1, downVotes = v2}
            v4 = true
        end
    end

    if v4 then
        DataHydration.Game.getVotesStore(false).updateVoteItems(v3)
    end
end

local function updateGroupInfoStore(a1) -- Line: 240; upvalues: DataHydration (val); types: a1: table
    DataHydration.Group.getGroupInfoStore(false).updateGroupInfos(a1)
end

local function calculateBadgeDerivedField(a1, a2, a3)
    -- Line: 252
    -- upvalues: protobufTimestampToLocalTimeString (val)
    -- types: a1: string
    if a1 == "created_time_formatted" then
        local created_time = a2 and (a2.created_time or a2.createdTime)
        return created_time and protobufTimestampToLocalTimeString(created_time)
    end

    if a1 == "updated_time_formatted" then
        local updated_time = a2 and (a2.updated_time or a2.updatedTime)
        return updated_time and protobufTimestampToLocalTimeString(updated_time)
    end

    if a1 ~= "awarded_time_formatted" then
        return nil
    end

    local awarded_time = a2 and (a2.awarded_time or a2.awardedTime)

    return awarded_time and protobufTimestampToLocalTimeString(awarded_time)
end

local function calculateUniverseDerivedField(a1, a2, a3)
    -- Line: 275
    -- upvalues: DataHydration (val), FFlagSduiSupportRatingNoPercent (val), LocalizationService (val)
    -- upvalues: getZendeskUrl (val)
    -- types: a1: string
    local v1, v2

    if a1 == "rating_text_formatted_brief" then
        v1 = tonumber(a2.totalUpVotes) or 0
        v2 = tonumber(a2.totalDownVotes) or 0

        return DataHydration.Game.VotesUtils.getRatingDisplayText({
            upVotes = v1,
            downVotes = v2,
            rating = DataHydration.Game.VotesUtils.calculateRating(v1, v2),
        })
    end

    if FFlagSduiSupportRatingNoPercent and a1 == "rating_text_no_percent" then
        v1 = tonumber(a2.totalUpVotes) or 0
        v2 = tonumber(a2.totalDownVotes) or 0

        return DataHydration.Game.VotesUtils.getRatingDisplayText(
            {
                upVotes = v1,
                downVotes = v2,
                rating = DataHydration.Game.VotesUtils.calculateRating(v1, v2),
            },
            true
        )
    end

    if a1 == "refund_policy_learn_more_url" then
        return getZendeskUrl(nil, LocalizationService.RobloxLocaleId, a2 and a2.refund_article_id)
    end

    return nil
end

local function calculateAgeRecommendationDerivedField(a1, a2, a3)
    -- Line: 317
    -- upvalues: DataHydration (val)
    -- types: a1: string
    if a1 == "content_rating_image" then
        local igrsRating = a2 and a2.igrsRating
        return igrsRating
            and DataHydration.Game.AgeRecommendationUtils.getIgrsImage(igrsRating)
    end

    if a1 == "filtered_descriptors" then
        local v1 = {}

        if a2 and a2.descriptors then
            for k, n in a2.descriptors do
                if n.contains == true and n.displayName and n.displayName ~= "" then
                    table.insert(
                        v1,
                        {displayName = n.displayName}
                    )
                end
            end
        end

        return v1
    end

    if a1 ~= "contains_strong_language" then
        return nil
    end

    if a2 and a2.descriptors then
        for i, j in a2.descriptors do
            if j.contains == true and j.name == "strong-language" then
                return true
            end
        end
    end

    return false
end

local function getDataObjectSignal(a1, a2, a3, a4)
    -- Line: 354
    -- upvalues: DataHydration (val), SduiDataBindingContentType (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: FFlagSduiToggleGamePassVote (val), FFlagSduiMarketplaceCatalogCategorySupport (val)
    -- upvalues: FFlagSduiMarketplaceCatalogSortSupport (val), FFlagSduiAddMarketplaceEntityDataHydration (val)
    -- upvalues: FFlagSduiAddMarketplaceItemFavoriteHydration (val), FFlagSduiAddCollectibleItemDataHydration (val)
    -- upvalues: FFlagSduiLeaderboardComponent (val), FFlagSduiBuyRobuxHydration (val)
    -- types: a2: table, a3: string, a4: boolean?
    if a1 == "badge" then
        return DataHydration.Badges.getBadgeInfoStore(false).getBadgeInfo((tostring(a3)))
    end

    if a1 == "creator" then
        return DataHydration.Creator.getCreatorInfoStore(false).getCreatorInfo(a3)
    end

    if a1 == "universe" then
        if a4 then
            return DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(a3)
        end

        return DataHydration.Game.getGameInfoStore(false).getGameInfo(a3)
    end

    if a1 == "ageRecommendation" then
        if a4 then
            return DataHydration.Game.getAgeRecommendationStore(false).getAndFetchAgeRecommendation(a3)
        end

        return DataHydration.Game.getAgeRecommendationStore(false).getAgeRecommendation(a3)
    end

    if a1 == "socialLink" then
        return DataHydration.SocialLink.getSocialLinkInfoStore(false).getSocialLinkInfo(a3)
    end

    if a1 == "mediaAsset" then
        return DataHydration.MediaAsset.getMediaAssetStore(false).getMediaAsset(a3)
    end

    if a1 == "playability" then
        if a4 then
            return DataHydration.Game.getPlayabilityStore(false).getAndFetchPlayability((tostring(a3)))
        end

        return DataHydration.Game.getPlayabilityStore(false).getPlayability((tostring(a3)))
    end

    if a1 == SduiDataBindingContentType.universeUserVote then
        return DataHydration.Game.getVotesStore(false).getUserVote(a3)
    end

    if a1 == SduiDataBindingContentType.universeUserFavorite then
        if a4 then
            return DataHydration.Game.getFavoritesStore(false).getAndFetchFavorite(a3)
        end

        return DataHydration.Game.getFavoritesStore(false).getFavorite(a3)
    end

    if a1 == SduiDataBindingContentType.universeUserFollow then
        if a4 then
            return DataHydration.Game.getFollowingsStore(false).getAndFetchFollowing(a3)
        end

        return DataHydration.Game.getFollowingsStore(false).getFollowing(a3)
    end

    if a1 == SduiDataBindingContentType.universeUserVoteFeedbackMetadata then
        if a4 then
            return DataHydration.Game.getUserVoteFeedbackMetadataStore(false).getAndFetchUserVoteFeedbackMetadata((tostring(a3)))
        end

        return DataHydration.Game.getUserVoteFeedbackMetadataStore(false).getUserVoteFeedbackMetadata((tostring(a3)))
    end

    if FFlagEnableGroupSidebarSdui and a1 == SduiDataBindingContentType.community then
        return DataHydration.Group.getGroupInfoStore(false).getGroupInfo(a3)
    end

    if a1 == "gamePass" then
        return DataHydration.Game.getGamePassStore(false).getGamePassInfo((tostring(a3)))
    end

    if FFlagSduiToggleGamePassVote and a1 == SduiDataBindingContentType.gamePassVote then
        return DataHydration.Game.getGamePassVoteStore(false).getGamePassVote((tostring(a3)))
    end

    if a1 == "event" then
        return DataHydration.ExperienceEvents.getExperienceEventInfoStore(false).getExperienceEventInfo(a3)
    end

    if FFlagSduiMarketplaceCatalogCategorySupport and a1 == "marketplaceCatalogCategory" then
        return DataHydration.MarketplaceCatalogCategory.getMarketplaceCatalogCategoryStore(false).getMarketplaceCatalogCategory(a3)
    end

    if FFlagSduiMarketplaceCatalogSortSupport and a1 == "marketplaceCatalogSort" then
        return DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getMarketplaceCatalogSort(a3)
    end

    if a1 == "song" then
        return DataHydration.Song.getSongInfoStore(false).getSongInfo((tostring(a3)))
    end

    if FFlagSduiAddMarketplaceEntityDataHydration then
        if a1 == "marketplaceAsset" then
            return DataHydration.MarketplaceAsset.getMarketplaceAssetStore(false).getMarketplaceAssetInfo(a3)
        end

        if a1 == "marketplaceBundle" then
            return DataHydration.MarketplaceBundle.getMarketplaceBundleStore(false).getMarketplaceBundleInfo(a3)
        end

        if a1 == "marketplaceLook" then
            return DataHydration.MarketplaceLook.getMarketplaceLookStore(false).getMarketplaceLookInfo(a3)
        end
    end

    if FFlagSduiAddMarketplaceItemFavoriteHydration then
        local v1

        if a1 == SduiDataBindingContentType.marketplaceAssetUserFavorite then
            v1 = DataHydration.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore(false)

            if a4 then
                return (v1.getAndFetchFavorite((tostring(a3))))
            end

            return (v1.getFavorite((tostring(a3))))
        end

        if a1 == SduiDataBindingContentType.marketplaceBundleUserFavorite then
            v1 = DataHydration.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore(false)

            if a4 then
                return (v1.getAndFetchFavorite((tostring(a3))))
            end

            return (v1.getFavorite((tostring(a3))))
        end
    end

    if FFlagSduiAddCollectibleItemDataHydration and a1 == "collectibleItem" then
        return DataHydration.CollectibleItem.getCollectibleItemStore(false).getCollectibleItemInfo(a3)
    end

    if FFlagSduiLeaderboardComponent and a1 == "leaderboardStats" then
        return DataHydration.LeaderboardStats.getLeaderboardStatsStore(false).getLeaderboardStats((tostring(a3)))
    end

    if a1 == "gameDeveloperProduct" then
        return DataHydration.Game.getGameDeveloperProductStore(false).getGameDeveloperProductInfo((tostring(a3)))
    end

    if a1 == "gameSubscription" then
        return DataHydration.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo((tostring(a3)))
    end

    if a1 == "notificationBadge" then
        return DataHydration.NotificationBadge.getNotificationBadgeStore(false).getNotificationBadge((tostring(a3)))
    end

    if FFlagSduiBuyRobuxHydration then
        if a1 == "buyRobuxOneTimeProduct" then
            return DataHydration.BuyRobux.getOneTimeProductStore(false).getInfo((tostring(a3)))
        end

        if a1 == "buyRobuxSubscriptionProduct" then
            return DataHydration.BuyRobux.getSubscriptionProductStore(false).getInfo((tostring(a3)))
        end

        if a1 == "buyRobuxPendingTransfer" then
            return DataHydration.BuyRobux.getPendingTransferStore(false).getInfo((tostring(a3)))
        end

        if a1 == "buyRobuxBonusItem" then
            return DataHydration.BuyRobux.getBonusItemStore(false).getInfo((tostring(a3)))
        end
    end

    return nil
end

local u127 = {
    responsive = true,
    policy = true,
    clientPageScope = true,
    capability = if not FFlagSduiCapabilityBindings then nil else true,
}

local function calculateDerivedFieldValue(a1, a2, a3, a4)
    -- Line: 605
    -- upvalues: calculateBadgeDerivedField (val), calculateUniverseDerivedField (val)
    -- upvalues: calculateAgeRecommendationDerivedField (val), SduiDataBindingContentType (val), DataHydration (val)
    -- upvalues: FFlagSduiToggleGamePassVote (val), getSduiServiceDependenciesStore (val)
    -- types: a2: string
    if a1 == "badge" then
        return (calculateBadgeDerivedField(a2, a3, a4))
    end

    if a1 == "universe" then
        return calculateUniverseDerivedField(a2, a3, a4)
    end

    if a1 == "ageRecommendation" then
        return (calculateAgeRecommendationDerivedField(a2, a3, a4))
    end

    if a1 == SduiDataBindingContentType.universeUserVoteFeedbackMetadata then
        return DataHydration.Game.getUserVoteFeedbackMetadataStore(false).calculateDerivedField(a2, a3, a4)
    end

    if FFlagSduiToggleGamePassVote and a1 == SduiDataBindingContentType.gamePassVote then
        return DataHydration.Game.getGamePassVoteStore(false).calculateDerivedField(a2, a3, a4)
    end

    if a1 == "event" then
        return (DataHydration.ExperienceEvents.getExperienceEventInfoStore(false)).calculateDerivedField(a2, a3, a4, ((getSduiServiceDependenciesStore()).getDependencies("SduiDataBinder")).localization)
    end

    return nil
end

local function getUniverseIcon(a1, a2, a3) -- Line: 654; upvalues: DataHydration (val); types: a1: string
    local v1 = (DataHydration.Game.getGameIconStore(false)).getAndFetchGameIcon(tostring(a1), a3)
    local v2 = v1.data(a2)
    local v3 = v1.status(a2)

    if v2 and v2.url then
        return v2.url, v3
    end

    return nil, v3
end

local function getUniverseVoteRatingText(a1, a2, a3)
    -- Line: 676
    -- upvalues: DataHydration (val)
    -- types: a1: string, a3: boolean?
    local v1 = DataHydration.Game.getVotesStore(false).getVote(a1)
    local v2 = v1.data(a2)
    local v3 = v1.status(a2)
    local upVotes = if not v2 then 0 else v2.upVotes
    local downVotes = if not v2 then 0 else v2.downVotes

    return (DataHydration.Game.VotesUtils.getRatingDisplayText(
        {
            upVotes = upVotes,
            downVotes = downVotes,
            rating = DataHydration.Game.VotesUtils.calculateRating(upVotes, downVotes),
        },
        a3
    )), v3
end

local function resolveFieldFromData(a1, a2, a3, a4)
    -- Line: 695
    -- upvalues: tryGetPathFromData (val), calculateDerivedFieldValue (val)
    -- types: a2: table
    if a3 == nil then
        return false, nil
    end

    local v1, v2 = tryGetPathFromData(a3, a2, 2)

    if v1 then
        return true, v2
    end

    if #a2 ~= 2 then
        return false, nil
    end

    local v3 = calculateDerivedFieldValue(a1, a2[2], a3, a4)

    return v3 ~= nil, v3
end

local function getDataHydrationField(a1, a2, a3, a4, a5)
    -- Line: 718
    -- upvalues: getDataObjectSignal (val), tryGetPathFromData (val), calculateDerivedFieldValue (val)
    -- types: a2: table, a3: string, a5: boolean?
    if #a2 < 2 then
        return nil, nil
    end

    local v1 = getDataObjectSignal(a1, a2, a3, a5)

    if not v1 then
        error((("No available data object for %* %* for id: %*"):format(a1, table.concat(a2, "."), a3)))
    end

    local v2 = v1.data(a4)
    local v3 = v1.status(a4)

    if not v2 then
        return nil, v3
    end

    local v4, v5 = tryGetPathFromData(v2, a2, 2)

    if v4 then
        return v5, v3
    end

    if #a2 == 2 then
        return (calculateDerivedFieldValue(a1, a2[2], v2, a4)), v3
    end

    return nil, v3
end

local u162 = {badge = getDataHydrationField, creator = getDataHydrationField}

function u162.universe(a1, a2, a3, a4, a5)
    -- Line: 761
    -- upvalues: getUniverseIcon (val), DataHydration (val), getUniverseVoteRatingText (val)
    -- upvalues: FFlagSduiSupportRatingNoPercent (val), getDataHydrationField (val), tryGetPathFromData (val)
    -- upvalues: calculateDerivedFieldValue (val), FFlagSduiUniverseOnlyFetchFetchableFields (val), DataStatus (val)
    -- types: a2: table, a3: string, a5: boolean?
    local v1, v2, v3

    if #a2 == 2 then
        if a2[2] == "icon" then
            return getUniverseIcon(a3, a4)
        end

        if a2[2] == "largeIcon" then
            return getUniverseIcon(a3, a4, DataHydration.Game.GameIconSize.Large)
        end

        if a2[2] == "rating_text_formatted_brief" then
            return getUniverseVoteRatingText(a3, a4)
        end

        if FFlagSduiSupportRatingNoPercent and a2[2] == "rating_text_no_percent" then
            return getUniverseVoteRatingText(a3, a4, true)
        end
    end

    if not a5 then
        return getDataHydrationField(a1, a2, a3, a4, a5)
    end

    local v4 = DataHydration.Game.getGameInfoStore(false)
    local v5, v6 = v4.getGameInfo(a3)
    local v7 = v5.data(a4)
    local v8 = v5.status(a4)

    if v7 ~= nil then
        local v9
        v3, v9 = tryGetPathFromData(v7, a2, 2)

        if v3 then
            v1 = true
            v2 = v9
        elseif #a2 ~= 2 then
            v1 = false
            v2 = nil
        else
            local v10 = calculateDerivedFieldValue(a1, a2[2], v7, a4)
            v1 = v10 ~= nil
            v2 = v10
        end
    else
        v1 = false
        v2 = nil
    end

    if v1 then
        return v2, v8
    end

    v3 = if not FFlagSduiUniverseOnlyFetchFetchableFields then
        nil
    else
        not v4.fetchableFields or v4.fetchableFields[a2[2]] == true

    if not v6 then
        return nil, v8
    end

    if not FFlagSduiUniverseOnlyFetchFetchableFields then
        v4.getAndFetchGameInfo(a3)
        return nil, DataStatus.NotReady
    end

    if not FFlagSduiUniverseOnlyFetchFetchableFields then
        return nil, v8
    end

    if v7 ~= nil and not v3 then
        return nil, v8
    end

    v4.getAndFetchGameInfo(a3)

    return nil, DataStatus.NotReady
end

u162.ageRecommendation = getDataHydrationField
u162.mediaAsset = getDataHydrationField
u162.socialLink = getDataHydrationField
u162.event = getDataHydrationField
u162.marketplaceCatalogCategory = if not FFlagSduiMarketplaceCatalogCategorySupport then
    nil
else
    getDataHydrationField
u162.marketplaceCatalogSort = if not FFlagSduiMarketplaceCatalogSortSupport then nil else getDataHydrationField
u162.marketplaceAsset = if not FFlagSduiAddMarketplaceEntityDataHydration then nil else getDataHydrationField
u162.marketplaceBundle = if not FFlagSduiAddMarketplaceEntityDataHydration then nil else getDataHydrationField
u162.marketplaceLook = if not FFlagSduiAddMarketplaceEntityDataHydration then nil else getDataHydrationField
u162.marketplaceAssetUserFavorite = if not FFlagSduiAddMarketplaceItemFavoriteHydration then
    nil
else
    getDataHydrationField
u162.marketplaceBundleUserFavorite = if not FFlagSduiAddMarketplaceItemFavoriteHydration then
    nil
else
    getDataHydrationField
u162.collectibleItem = if not FFlagSduiAddCollectibleItemDataHydration then nil else getDataHydrationField
u162.leaderboardStats = if not FFlagSduiLeaderboardComponent then nil else getDataHydrationField
u162.song = getDataHydrationField
u162.gamePass = getDataHydrationField
u162.gamePassVote = if not FFlagSduiToggleGamePassVote then nil else getDataHydrationField
u162.gameDeveloperProduct = getDataHydrationField
u162.gameSubscription = getDataHydrationField
u162.playability = getDataHydrationField
u162.universeUserVote = getDataHydrationField
u162.universeUserFavorite = getDataHydrationField
u162.universeUserFollow = getDataHydrationField
u162.universeUserVoteFeedbackMetadata = getDataHydrationField
local UserProfile = DataHydration.UserProfile and DataHydration.UserProfile.resolveField
u162.userProfile = UserProfile
u162.community = if not FFlagEnableGroupSidebarSdui then nil else getDataHydrationField
u162.notificationBadge = getDataHydrationField
u162.buyRobuxOneTimeProduct = if not FFlagSduiBuyRobuxHydration then nil else getDataHydrationField
u162.buyRobuxSubscriptionProduct = if not FFlagSduiBuyRobuxHydration then nil else getDataHydrationField
u162.buyRobuxPendingTransfer = if not FFlagSduiBuyRobuxHydration then nil else getDataHydrationField
u162.buyRobuxBonusItem = if not FFlagSduiBuyRobuxHydration then nil else getDataHydrationField

return {
    updateDataStores = function(a1)
        -- Line: 888
        -- upvalues: DataHydration (val), updateVoteCountsFromUniverses (val), FFlagEnableGroupSidebarSdui (val)
        -- upvalues: FFlagSduiToggleGamePassVote (val), updateGamePassVoteStore (val)
        -- upvalues: FFlagSduiMarketplaceCatalogCategorySupport (val), FFlagSduiMarketplaceCatalogSortSupport (val)
        -- upvalues: FFlagSduiAddMarketplaceEntityDataHydration (val)
        -- upvalues: FFlagSduiAddMarketplaceItemFavoriteHydration (val), FFlagSduiAddCollectibleItemDataHydration (val)
        -- upvalues: FFlagSduiLeaderboardComponent (val), FFlagSduiBuyRobuxHydration (val), updateBuyRobuxStores (val)
        -- types: a1: table
        if a1.badge then
            local badge = a1.badge
            DataHydration.Badges.getBadgeInfoStore(false).updateBadges(badge)
        end

        if a1.creator then
            local creator = a1.creator
            DataHydration.Creator.getCreatorInfoStore(false).updateCreatorInfos(creator)
        end

        if a1.universe then
            local universe = a1.universe
            DataHydration.Game.getGameInfoStore(false).updateGameInfos(universe, false)
            updateVoteCountsFromUniverses(a1.universe)
        end

        if a1.ageRecommendation then
            local ageRecommendation = a1.ageRecommendation
            DataHydration.Game.getAgeRecommendationStore(false).updateAgeRecommendations(ageRecommendation)
        end

        if a1.socialLink then
            local socialLink = a1.socialLink
            DataHydration.SocialLink.getSocialLinkInfoStore(false).updateSocialLinkInfos(socialLink)
        end

        if a1.mediaAsset then
            local mediaAsset = a1.mediaAsset
            DataHydration.MediaAsset.getMediaAssetStore(false).updateMediaAssets(mediaAsset)
        end

        if a1.playability then
            local playability = a1.playability
            DataHydration.Game.getPlayabilityStore(false).updatePlayabilities(playability)
        end

        if a1.universeUserFavorite then
            local universeUserFavorite = a1.universeUserFavorite
            DataHydration.Game.getFavoritesStore(false).updateItems(universeUserFavorite)
        end

        if a1.universeUserVote then
            local universeUserVote = a1.universeUserVote
            DataHydration.Game.getVotesStore(false).updateUserVoteItems(universeUserVote)
        end

        if a1.userProfile then
            DataHydration.UserProfile.updateFromHydration(a1.userProfile)
        end

        if FFlagEnableGroupSidebarSdui and a1.community then
            local community = a1.community
            DataHydration.Group.getGroupInfoStore(false).updateGroupInfos(community)
        end

        if a1.gamePass then
            local gamePass = a1.gamePass
            DataHydration.Game.getGamePassStore(false).updateGamePassInfos(gamePass)
        end

        if FFlagSduiToggleGamePassVote and a1.gamePassVote then
            updateGamePassVoteStore(a1.gamePassVote)
        end

        if a1.event then
            local event = a1.event
            DataHydration.ExperienceEvents.getExperienceEventInfoStore(false).updateExperienceEventInfos(event)
        end

        if FFlagSduiMarketplaceCatalogCategorySupport and a1.marketplaceCatalogCategory then
            local marketplaceCatalogCategory = a1.marketplaceCatalogCategory
            DataHydration.MarketplaceCatalogCategory.getMarketplaceCatalogCategoryStore(false).updateMarketplaceCatalogCategories(marketplaceCatalogCategory)
        end

        if FFlagSduiMarketplaceCatalogSortSupport and a1.catalogSort then
            local catalogSort = a1.catalogSort
            DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).updateMarketplaceCatalogSorts(catalogSort)
        end

        if a1.song then
            DataHydration.Song.getSongInfoStore(false).updateSongs(a1.song)
        end

        if FFlagSduiAddMarketplaceEntityDataHydration then
            if a1.marketplaceAsset then
                local marketplaceAsset = a1.marketplaceAsset
                DataHydration.MarketplaceAsset.getMarketplaceAssetStore(false).updateMarketplaceAssetInfos(marketplaceAsset)
            end

            if a1.marketplaceBundle then
                local marketplaceBundle = a1.marketplaceBundle
                DataHydration.MarketplaceBundle.getMarketplaceBundleStore(false).updateMarketplaceBundleInfos(marketplaceBundle)
            end

            if a1.marketplaceLook then
                local marketplaceLook = a1.marketplaceLook
                DataHydration.MarketplaceLook.getMarketplaceLookStore(false).updateMarketplaceLookInfos(marketplaceLook)
            end
        end

        if FFlagSduiAddMarketplaceItemFavoriteHydration then
            if a1.marketplaceAssetUserFavorite then
                local marketplaceAssetUserFavorite = a1.marketplaceAssetUserFavorite
                DataHydration.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore(false).updateItems(marketplaceAssetUserFavorite)
            end

            if a1.marketplaceBundleUserFavorite then
                local marketplaceBundleUserFavorite = a1.marketplaceBundleUserFavorite
                DataHydration.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore(false).updateItems(marketplaceBundleUserFavorite)
            end
        end

        if FFlagSduiAddCollectibleItemDataHydration and a1.collectibleItem then
            local collectibleItem = a1.collectibleItem
            DataHydration.CollectibleItem.getCollectibleItemStore(false).updateCollectibleItemInfos(collectibleItem)
        end

        if FFlagSduiLeaderboardComponent and a1.leaderboardStats then
            local leaderboardStats = a1.leaderboardStats
            DataHydration.LeaderboardStats.getLeaderboardStatsStore(false).updateLeaderboardStatsBatch(leaderboardStats)
        end

        if a1.gameDeveloperProduct then
            local gameDeveloperProduct = a1.gameDeveloperProduct
            DataHydration.Game.getGameDeveloperProductStore(false).updateGameDeveloperProductInfos(gameDeveloperProduct)
        end

        if a1.gameSubscription then
            local gameSubscription = a1.gameSubscription
            DataHydration.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfos(gameSubscription)
        end

        if a1.notificationBadge then
            local notificationBadge = a1.notificationBadge
            DataHydration.NotificationBadge.getNotificationBadgeStore(false).updateNotificationBadges(notificationBadge)
        end

        if FFlagSduiBuyRobuxHydration then
            updateBuyRobuxStores(a1)
        end
    end,
    getDataObjectSignal = getDataObjectSignal,
    getFieldValue = function(a1, a2, a3, a4, a5) -- Line: 865; upvalues: u162 (val); types: a2: table, a3: string, a5: boolean?
        if #a2 < 2 then
            return nil, nil
        end

        local v1 = u162[a1]

        if v1 == nil then
            return nil, nil
        end

        return v1(a1, a2, a3, a4, a5)
    end,
    calculateBadgeDerivedField = calculateBadgeDerivedField,
    calculateUniverseDerivedField = calculateUniverseDerivedField,
    isClientContentType = function(a1) -- Line: 501; upvalues: u127 (val)
        return u127[a1] or false
    end,
    getFieldValueForClientContentType = function(a1, a2, a3, a4)
        -- Line: 505
        -- upvalues: SduiDataBindingContentType (val), getSduiClientPageScope (val)
        -- upvalues: SduiDataBindingResponsiveFieldName (val), Display (val), Responsive (val)
        -- upvalues: FFlagLuaAppEdpKeepFullPageOnPortraitRotation (val), FFlagLuaAppMediaGalleryGamepadSupport (val)
        -- upvalues: FFlagSduiCapabilityBindings (val), SduiCapabilities (val), getSduiPolicyStore (val)
        -- upvalues: resolveSduiPolicyField (val), tryGetPathFromData (val)
        -- types: a2: table
        local v1, v2, v3, v4, v5

        if a1 == SduiDataBindingContentType.clientPageScope then
            local configKey = if not a4 then nil else a4.configKey

            if configKey and not (#a2 < 2) then
                v2 = a2[2]
                return (getSduiClientPageScope(configKey).getSignal(v2)(a3)), nil
            end

            return nil
        end

        if a1 == SduiDataBindingContentType.responsive then
            if #a2 ~= 2 then
                return nil
            end

            v1 = a2[2]

            if v1 == SduiDataBindingResponsiveFieldName.screenWidth then
                return Display.GetDisplayStore(a3).getViewportSize(a3).X
            end

            if v1 == SduiDataBindingResponsiveFieldName.screenHeight then
                return Display.GetDisplayStore(a3).getViewportSize(a3).Y
            end

            if v1 == SduiDataBindingResponsiveFieldName.isPortrait then
                v2 = Display.GetDisplayStore(a3).getViewportSize(a3)
                return v2.X < v2.Y
            end

            if v1 == SduiDataBindingResponsiveFieldName.isSpatial then
                return Display.GetDisplayStore(a3).getIsSpatial(a3)
            end

            if v1 == SduiDataBindingResponsiveFieldName.lastInput then
                return Responsive.GetInputModeStore(a3).getLastInputType(a3)
            end

            if v1 == SduiDataBindingResponsiveFieldName.preferredInput then
                return Responsive.GetInputModeStore(a3).getPreferredInputType(a3)
            end

            if v1 == SduiDataBindingResponsiveFieldName.isCompactTouch then
                if FFlagLuaAppEdpKeepFullPageOnPortraitRotation then
                    return Responsive.getIsCompactTouch(Display.GetDisplayStore(a3).getViewportSize(a3), (Responsive.GetInputModeStore(a3).getPreferredInputType(a3)))
                end

                v2 = Display.GetDisplayStore(a3).getViewportSize(a3)
                v3 = Responsive.GetInputModeStore(a3).getPreferredInputType(a3)
                local maxWidth = Responsive.BreakpointConfig.sizes[Responsive.Keys.Small].maxWidth
                v4 = v2.X < v2.Y
                v5 = false

                if v2.X <= maxWidth then
                    v5 = v4 and v3 == Responsive.Input.Touch
                end

                return v5
            end

            if FFlagLuaAppMediaGalleryGamepadSupport
                and v1 == SduiDataBindingResponsiveFieldName.isDirectional then
                return Responsive.GetInputModeStore(a3).getLastInputType(a3)
                    == Responsive.Input.Directional
            end
        end

        if FFlagSduiCapabilityBindings and a1 == SduiDataBindingContentType.capability then
            if #a2 < 2 then
                return nil
            end

            return SduiCapabilities.isEnabled(a2[2])
        end

        if a1 == SduiDataBindingContentType.policy then
            local v6

            if #a2 < 2 then
                return nil
            end

            v1 = getSduiPolicyStore().getAppPolicy(a3)

            if v1 == nil then
                error((("Failed to find policy table when binding value %*"):format((table.concat(a2, ".")))))
            end

            v3, v6 = resolveSduiPolicyField(v1, a2[2])

            if v3 then
                return v6
            end

            v4 = v1.getRawPolicy()

            if not v4 then
                error((("Failed to find rawPolicy table when binding value %*"):format((table.concat(a2, ".")))))
            else
                local v7
                v5, v7 = tryGetPathFromData(v4, a2, 2)

                if v5 then
                    return v7
                end

                error((("Failed to find policy value for '%*'"):format((table.concat(a2, ".")))))
            end
        end

        return nil
    end,
    calculateAgeRecommendationDerivedField = calculateAgeRecommendationDerivedField,
}