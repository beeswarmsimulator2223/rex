-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.hydration_content_type
-- Decompile time: 4.47 ms

require(script.Parent.Parent.Parent.Parent.Parent.proto)
require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local v1 = {
    HydrationContentType = {
        fromNumber = function(a1) -- Line: 59; types: a1: number
            if a1 == 0 then
                return "HYDRATION_CONTENT_TYPE_INVALID"
            end

            if a1 == 1 then
                return "HYDRATION_CONTENT_TYPE_BADGE"
            end

            if a1 == 2 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE"
            end

            if a1 == 3 then
                return "HYDRATION_CONTENT_TYPE_CREATOR"
            end

            if a1 == 4 then
                return "HYDRATION_CONTENT_TYPE_EVENT"
            end

            if a1 == 5 then
                return "HYDRATION_CONTENT_TYPE_SONG"
            end

            if a1 == 6 then
                return "HYDRATION_CONTENT_TYPE_GAME_PASS"
            end

            if a1 == 7 then
                return "HYDRATION_CONTENT_TYPE_MEDIA_ASSET"
            end

            if a1 == 8 then
                return "HYDRATION_CONTENT_TYPE_SOCIAL_LINK"
            end

            if a1 == 9 then
                return "HYDRATION_CONTENT_TYPE_GAME_DEVELOPER_PRODUCT"
            end

            if a1 == 10 then
                return "HYDRATION_CONTENT_TYPE_GAME_SUBSCRIPTION"
            end

            if a1 == 11 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET"
            end

            if a1 == 12 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE"
            end

            if a1 == 13 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_LOOK"
            end

            if a1 == 14 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_CATEGORY"
            end

            if a1 == 15 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_SORT"
            end

            if a1 == 16 then
                return "HYDRATION_CONTENT_TYPE_AGE_RECOMMENDATION"
            end

            if a1 == 17 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW"
            end

            if a1 == 18 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE"
            end

            if a1 == 19 then
                return "HYDRATION_CONTENT_TYPE_USER_PROFILE"
            end

            if a1 == 20 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FAVORITE"
            end

            if a1 == 21 then
                return "HYDRATION_CONTENT_TYPE_PLAYABILITY"
            end

            if a1 == 22 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW_LIMIT"
            end

            if a1 == 23 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE_FEEDBACK_METADATA"
            end

            if a1 == 24 then
                return "HYDRATION_CONTENT_TYPE_MOMENT"
            end

            if a1 == 25 then
                return "HYDRATION_CONTENT_TYPE_COMMUNITY"
            end

            if a1 == 26 then
                return "HYDRATION_CONTENT_TYPE_COMMUNITY_USER_MEMBERSHIP"
            end

            if a1 == 27 then
                return "HYDRATION_CONTENT_TYPE_FRIEND_RECOMMENDATION"
            end

            if a1 == 28 then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_PRIVATE_SERVER"
            end

            if a1 == 29 then
                return "HYDRATION_CONTENT_TYPE_NOTIFICATION_BADGE"
            end

            if a1 == 30 then
                return "HYDRATION_CONTENT_TYPE_COLLECTIBLE_ITEM"
            end

            if a1 == 31 then
                return "HYDRATION_CONTENT_TYPE_LEADERBOARD_STATS"
            end

            if a1 == 32 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET_USER_FAVORITE"
            end

            if a1 == 33 then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE_USER_FAVORITE"
            end

            if a1 == 34 then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_ONE_TIME_PRODUCT"
            end

            if a1 == 35 then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_SUBSCRIPTION_PRODUCT"
            end

            if a1 == 36 then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_PENDING_TRANSFER"
            end

            if a1 == 37 then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_BONUS_ITEM"
            end

            if a1 == 38 then
                return "HYDRATION_CONTENT_TYPE_USER_LIBRARY_SAVED_STATE"
            end

            if a1 == 39 then
                return "HYDRATION_CONTENT_TYPE_GAME_PASS_VOTE"
            end

            return nil
        end,
        toNumber = function(a1) -- Line: 145
            if a1 == "HYDRATION_CONTENT_TYPE_INVALID" then
                return 0
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BADGE" then
                return 1
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE" then
                return 2
            end

            if a1 == "HYDRATION_CONTENT_TYPE_CREATOR" then
                return 3
            end

            if a1 == "HYDRATION_CONTENT_TYPE_EVENT" then
                return 4
            end

            if a1 == "HYDRATION_CONTENT_TYPE_SONG" then
                return 5
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_PASS" then
                return 6
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MEDIA_ASSET" then
                return 7
            end

            if a1 == "HYDRATION_CONTENT_TYPE_SOCIAL_LINK" then
                return 8
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_DEVELOPER_PRODUCT" then
                return 9
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_SUBSCRIPTION" then
                return 10
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET" then
                return 11
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE" then
                return 12
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_LOOK" then
                return 13
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_CATEGORY" then
                return 14
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_SORT" then
                return 15
            end

            if a1 == "HYDRATION_CONTENT_TYPE_AGE_RECOMMENDATION" then
                return 16
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW" then
                return 17
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE" then
                return 18
            end

            if a1 == "HYDRATION_CONTENT_TYPE_USER_PROFILE" then
                return 19
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FAVORITE" then
                return 20
            end

            if a1 == "HYDRATION_CONTENT_TYPE_PLAYABILITY" then
                return 21
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW_LIMIT" then
                return 22
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE_FEEDBACK_METADATA" then
                return 23
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MOMENT" then
                return 24
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COMMUNITY" then
                return 25
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COMMUNITY_USER_MEMBERSHIP" then
                return 26
            end

            if a1 == "HYDRATION_CONTENT_TYPE_FRIEND_RECOMMENDATION" then
                return 27
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_PRIVATE_SERVER" then
                return 28
            end

            if a1 == "HYDRATION_CONTENT_TYPE_NOTIFICATION_BADGE" then
                return 29
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COLLECTIBLE_ITEM" then
                return 30
            end

            if a1 == "HYDRATION_CONTENT_TYPE_LEADERBOARD_STATS" then
                return 31
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET_USER_FAVORITE" then
                return 32
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE_USER_FAVORITE" then
                return 33
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_ONE_TIME_PRODUCT" then
                return 34
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_SUBSCRIPTION_PRODUCT" then
                return 35
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_PENDING_TRANSFER" then
                return 36
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_BONUS_ITEM" then
                return 37
            end

            if a1 == "HYDRATION_CONTENT_TYPE_USER_LIBRARY_SAVED_STATE" then
                return 38
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_PASS_VOTE" then
                return 39
            end

            return a1
        end,
        fromName = function(a1) -- Line: 231; types: a1: string
            if a1 == "HYDRATION_CONTENT_TYPE_INVALID" then
                return "HYDRATION_CONTENT_TYPE_INVALID"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BADGE" then
                return "HYDRATION_CONTENT_TYPE_BADGE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_CREATOR" then
                return "HYDRATION_CONTENT_TYPE_CREATOR"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_EVENT" then
                return "HYDRATION_CONTENT_TYPE_EVENT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_SONG" then
                return "HYDRATION_CONTENT_TYPE_SONG"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_PASS" then
                return "HYDRATION_CONTENT_TYPE_GAME_PASS"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MEDIA_ASSET" then
                return "HYDRATION_CONTENT_TYPE_MEDIA_ASSET"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_SOCIAL_LINK" then
                return "HYDRATION_CONTENT_TYPE_SOCIAL_LINK"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_DEVELOPER_PRODUCT" then
                return "HYDRATION_CONTENT_TYPE_GAME_DEVELOPER_PRODUCT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_SUBSCRIPTION" then
                return "HYDRATION_CONTENT_TYPE_GAME_SUBSCRIPTION"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_LOOK" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_LOOK"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_CATEGORY" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_CATEGORY"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_SORT" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_SORT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_AGE_RECOMMENDATION" then
                return "HYDRATION_CONTENT_TYPE_AGE_RECOMMENDATION"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_USER_PROFILE" then
                return "HYDRATION_CONTENT_TYPE_USER_PROFILE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FAVORITE" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FAVORITE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_PLAYABILITY" then
                return "HYDRATION_CONTENT_TYPE_PLAYABILITY"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW_LIMIT" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_FOLLOW_LIMIT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE_FEEDBACK_METADATA" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_USER_VOTE_FEEDBACK_METADATA"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MOMENT" then
                return "HYDRATION_CONTENT_TYPE_MOMENT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COMMUNITY" then
                return "HYDRATION_CONTENT_TYPE_COMMUNITY"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COMMUNITY_USER_MEMBERSHIP" then
                return "HYDRATION_CONTENT_TYPE_COMMUNITY_USER_MEMBERSHIP"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_FRIEND_RECOMMENDATION" then
                return "HYDRATION_CONTENT_TYPE_FRIEND_RECOMMENDATION"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_UNIVERSE_PRIVATE_SERVER" then
                return "HYDRATION_CONTENT_TYPE_UNIVERSE_PRIVATE_SERVER"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_NOTIFICATION_BADGE" then
                return "HYDRATION_CONTENT_TYPE_NOTIFICATION_BADGE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_COLLECTIBLE_ITEM" then
                return "HYDRATION_CONTENT_TYPE_COLLECTIBLE_ITEM"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_LEADERBOARD_STATS" then
                return "HYDRATION_CONTENT_TYPE_LEADERBOARD_STATS"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET_USER_FAVORITE" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_ASSET_USER_FAVORITE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE_USER_FAVORITE" then
                return "HYDRATION_CONTENT_TYPE_MARKETPLACE_BUNDLE_USER_FAVORITE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_ONE_TIME_PRODUCT" then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_ONE_TIME_PRODUCT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_SUBSCRIPTION_PRODUCT" then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_SUBSCRIPTION_PRODUCT"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_PENDING_TRANSFER" then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_PENDING_TRANSFER"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_BUY_ROBUX_BONUS_ITEM" then
                return "HYDRATION_CONTENT_TYPE_BUY_ROBUX_BONUS_ITEM"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_USER_LIBRARY_SAVED_STATE" then
                return "HYDRATION_CONTENT_TYPE_USER_LIBRARY_SAVED_STATE"
            end

            if a1 == "HYDRATION_CONTENT_TYPE_GAME_PASS_VOTE" then
                return "HYDRATION_CONTENT_TYPE_GAME_PASS_VOTE"
            end

            return nil
        end,
    },
}

return {HydrationContentType = v1.HydrationContentType}