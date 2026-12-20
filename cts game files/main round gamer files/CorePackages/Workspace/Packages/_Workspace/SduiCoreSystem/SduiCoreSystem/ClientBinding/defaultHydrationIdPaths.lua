-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.defaultHydrationIdPaths
-- Decompile time: 9.23 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SduiDataBindingContentType = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiMarketplaceCatalogCategorySupport = SharedFlags.FFlagSduiMarketplaceCatalogCategorySupport
local FFlagSduiMarketplaceCatalogSortSupport = SharedFlags.FFlagSduiMarketplaceCatalogSortSupport
local FFlagSduiAddCollectibleItemDataHydration = SharedFlags.FFlagSduiAddCollectibleItemDataHydration
local FFlagSduiLeaderboardComponent = SharedFlags.FFlagSduiLeaderboardComponent
local FFlagSduiBuyRobuxHydration = SharedFlags.FFlagSduiBuyRobuxHydration
local FFlagSduiToggleGamePassVote = SharedFlags.FFlagSduiToggleGamePassVote
local v1 = {
    [SduiDataBindingContentType.badge] = {"badge_id"},
    [SduiDataBindingContentType.creator] = {"creator_key"},
    [SduiDataBindingContentType.universe] = {"universe_id"},
    [SduiDataBindingContentType.ageRecommendation] = {"universe_id"},
    [SduiDataBindingContentType.socialLink] = {"social_link_id"},
}
local v2 = if not FFlagSduiMarketplaceCatalogCategorySupport then nil else {"marketplace_catalog_category_item_id"}
v1[SduiDataBindingContentType.marketplaceCatalogCategory] = v2
v1[SduiDataBindingContentType.song] = {"song_id"}
v2 = if not FFlagSduiMarketplaceCatalogSortSupport then nil else {"catalog_sort_id"}
v1[SduiDataBindingContentType.marketplaceCatalogSort] = v2
v1[SduiDataBindingContentType.gamePass] = {"game_pass_id"}
v2 = if not FFlagSduiToggleGamePassVote then nil else {"game_pass_id"}
v1[SduiDataBindingContentType.gamePassVote] = v2
v1[SduiDataBindingContentType.gameDeveloperProduct] = {"developer_product_id"}
v1[SduiDataBindingContentType.gameSubscription] = {"subscription_id"}
v1[SduiDataBindingContentType.playability] = {"universe_id"}
v1[SduiDataBindingContentType.universeUserVoteFeedbackMetadata] = {"root_place_id"}
v1[SduiDataBindingContentType.userProfile] = {"user_id"}
v2 = if not FFlagSduiAddCollectibleItemDataHydration then nil else {"collectible_item_id"}
v1[SduiDataBindingContentType.collectibleItem] = v2
v2 = if not FFlagSduiLeaderboardComponent then nil else {"stats_id"}
v1[SduiDataBindingContentType.leaderboardStats] = v2
v2 = if not FFlagSduiBuyRobuxHydration then nil else {"product_id"}
v1[SduiDataBindingContentType.buyRobuxOneTimeProduct] = v2
v2 = if not FFlagSduiBuyRobuxHydration then nil else {"product_id"}
v1[SduiDataBindingContentType.buyRobuxSubscriptionProduct] = v2
v2 = if not FFlagSduiBuyRobuxHydration then nil else {"transfer_request_id"}
v1[SduiDataBindingContentType.buyRobuxPendingTransfer] = v2
v2 = if not FFlagSduiBuyRobuxHydration then nil else {"bonus_id"}
v1[SduiDataBindingContentType.buyRobuxBonusItem] = v2

return v1