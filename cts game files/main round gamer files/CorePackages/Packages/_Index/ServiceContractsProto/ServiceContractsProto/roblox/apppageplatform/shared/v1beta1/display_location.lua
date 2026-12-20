-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.display_location
-- Decompile time: 4.72 ms

require(script.Parent.Parent.Parent.Parent.Parent.proto)
require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local v1 = {
    DisplayLocation = {
        fromNumber = function(a1) -- Line: 57; types: a1: number
            if a1 == 0 then
                return "DISPLAY_LOCATION_INVALID"
            end

            if a1 == 1 then
                return "DISPLAY_LOCATION_GLOBAL"
            end

            if a1 == 2 then
                return "DISPLAY_LOCATION_BADGE_SEE_ALL"
            end

            if a1 == 3 then
                return "DISPLAY_LOCATION_BADGE_DETAILS"
            end

            if a1 == 4 then
                return "DISPLAY_LOCATION_PROMPTS"
            end

            if a1 == 5 then
                return "DISPLAY_LOCATION_EXPERIENCE_DETAILS"
            end

            if a1 == 6 then
                return "DISPLAY_LOCATION_DEV_STORE_SEE_ALL"
            end

            if a1 == 7 then
                return "DISPLAY_LOCATION_CHARTS"
            end

            if a1 == 8 then
                return "DISPLAY_LOCATION_EVENT_DETAILS"
            end

            if a1 == 9 then
                return "DISPLAY_LOCATION_MARKETPLACE_LANDING"
            end

            if a1 == 10 then
                return "DISPLAY_LOCATION_SEARCH_RESULTS"
            end

            if a1 == 11 then
                return "DISPLAY_LOCATION_SEARCH_LANDING"
            end

            if a1 == 12 then
                return "DISPLAY_LOCATION_SPOTLIGHT"
            end

            if a1 == 13 then
                return "DISPLAY_LOCATION_HOME"
            end

            if a1 == 14 then
                return "DISPLAY_LOCATION_SPOTLIGHT_COLLECTION"
            end

            if a1 == 15 then
                return "DISPLAY_LOCATION_PARTY_CHAT"
            end

            if a1 == 16 then
                return "DISPLAY_LOCATION_MARKETPLACE_FAVORITES_SAVED"
            end

            if a1 == 17 then
                return "DISPLAY_LOCATION_PRE_AUTH_LANDING"
            end

            if a1 == 18 then
                return "DISPLAY_LOCATION_SETTINGS"
            end

            if a1 == 19 then
                return "DISPLAY_LOCATION_BUILD"
            end

            if a1 == 20 then
                return "DISPLAY_LOCATION_COMMUNITY_PROFILE"
            end

            if a1 == 21 then
                return "DISPLAY_LOCATION_MARKETPLACE_ITEM_DETAILS"
            end

            if a1 == 22 then
                return "DISPLAY_LOCATION_HOME_SORT_DETAIL"
            end

            if a1 == 23 then
                return "DISPLAY_LOCATION_SANDBOX"
            end

            if a1 == 24 then
                return "DISPLAY_LOCATION_GROUP_PROFILE"
            end

            if a1 == 25 then
                return "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE"
            end

            if a1 == 26 then
                return "DISPLAY_LOCATION_EXPERIENCE_LEADERBOARD_SEE_ALL"
            end

            if a1 == 27 then
                return "DISPLAY_LOCATION_CREATOR_EXPERIENCE_SETTINGS"
            end

            if a1 == 28 then
                return "DISPLAY_LOCATION_BUY_ROBUX"
            end

            if a1 == 29 then
                return "DISPLAY_LOCATION_USER_LIBRARY"
            end

            if a1 == 30 then
                return "DISPLAY_LOCATION_PERKS"
            end

            if a1 == 31 then
                return "DISPLAY_LOCATION_NOTIFICATION_STREAM"
            end

            if a1 == 32 then
                return "DISPLAY_LOCATION_USER_PROFILE_FRIEND_RECOMMENDATIONS"
            end

            if a1 == 33 then
                return "DISPLAY_LOCATION_GAME_ITEM_DETAILS"
            end

            if a1 == 34 then
                return "DISPLAY_LOCATION_CAMPAIGN"
            end

            if a1 == 35 then
                return "DISPLAY_LOCATION_PARENTAL_CONTROLS"
            end

            if a1 == 36 then
                return "DISPLAY_LOCATION_USER_PROFILE"
            end

            if a1 == 37 then
                return "DISPLAY_LOCATION_REPLAY"
            end

            return nil
        end,
        toNumber = function(a1) -- Line: 139
            if a1 == "DISPLAY_LOCATION_INVALID" then
                return 0
            end

            if a1 == "DISPLAY_LOCATION_GLOBAL" then
                return 1
            end

            if a1 == "DISPLAY_LOCATION_BADGE_SEE_ALL" then
                return 2
            end

            if a1 == "DISPLAY_LOCATION_BADGE_DETAILS" then
                return 3
            end

            if a1 == "DISPLAY_LOCATION_PROMPTS" then
                return 4
            end

            if a1 == "DISPLAY_LOCATION_EXPERIENCE_DETAILS" then
                return 5
            end

            if a1 == "DISPLAY_LOCATION_DEV_STORE_SEE_ALL" then
                return 6
            end

            if a1 == "DISPLAY_LOCATION_CHARTS" then
                return 7
            end

            if a1 == "DISPLAY_LOCATION_EVENT_DETAILS" then
                return 8
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_LANDING" then
                return 9
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_RESULTS" then
                return 10
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_LANDING" then
                return 11
            end

            if a1 == "DISPLAY_LOCATION_SPOTLIGHT" then
                return 12
            end

            if a1 == "DISPLAY_LOCATION_HOME" then
                return 13
            end

            if a1 == "DISPLAY_LOCATION_SPOTLIGHT_COLLECTION" then
                return 14
            end

            if a1 == "DISPLAY_LOCATION_PARTY_CHAT" then
                return 15
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_FAVORITES_SAVED" then
                return 16
            end

            if a1 == "DISPLAY_LOCATION_PRE_AUTH_LANDING" then
                return 17
            end

            if a1 == "DISPLAY_LOCATION_SETTINGS" then
                return 18
            end

            if a1 == "DISPLAY_LOCATION_BUILD" then
                return 19
            end

            if a1 == "DISPLAY_LOCATION_COMMUNITY_PROFILE" then
                return 20
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_ITEM_DETAILS" then
                return 21
            end

            if a1 == "DISPLAY_LOCATION_HOME_SORT_DETAIL" then
                return 22
            end

            if a1 == "DISPLAY_LOCATION_SANDBOX" then
                return 23
            end

            if a1 == "DISPLAY_LOCATION_GROUP_PROFILE" then
                return 24
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE" then
                return 25
            end

            if a1 == "DISPLAY_LOCATION_EXPERIENCE_LEADERBOARD_SEE_ALL" then
                return 26
            end

            if a1 == "DISPLAY_LOCATION_CREATOR_EXPERIENCE_SETTINGS" then
                return 27
            end

            if a1 == "DISPLAY_LOCATION_BUY_ROBUX" then
                return 28
            end

            if a1 == "DISPLAY_LOCATION_USER_LIBRARY" then
                return 29
            end

            if a1 == "DISPLAY_LOCATION_PERKS" then
                return 30
            end

            if a1 == "DISPLAY_LOCATION_NOTIFICATION_STREAM" then
                return 31
            end

            if a1 == "DISPLAY_LOCATION_USER_PROFILE_FRIEND_RECOMMENDATIONS" then
                return 32
            end

            if a1 == "DISPLAY_LOCATION_GAME_ITEM_DETAILS" then
                return 33
            end

            if a1 == "DISPLAY_LOCATION_CAMPAIGN" then
                return 34
            end

            if a1 == "DISPLAY_LOCATION_PARENTAL_CONTROLS" then
                return 35
            end

            if a1 == "DISPLAY_LOCATION_USER_PROFILE" then
                return 36
            end

            if a1 == "DISPLAY_LOCATION_REPLAY" then
                return 37
            end

            return a1
        end,
        fromName = function(a1) -- Line: 221; types: a1: string
            if a1 == "DISPLAY_LOCATION_INVALID" then
                return "DISPLAY_LOCATION_INVALID"
            end

            if a1 == "DISPLAY_LOCATION_GLOBAL" then
                return "DISPLAY_LOCATION_GLOBAL"
            end

            if a1 == "DISPLAY_LOCATION_BADGE_SEE_ALL" then
                return "DISPLAY_LOCATION_BADGE_SEE_ALL"
            end

            if a1 == "DISPLAY_LOCATION_BADGE_DETAILS" then
                return "DISPLAY_LOCATION_BADGE_DETAILS"
            end

            if a1 == "DISPLAY_LOCATION_PROMPTS" then
                return "DISPLAY_LOCATION_PROMPTS"
            end

            if a1 == "DISPLAY_LOCATION_EXPERIENCE_DETAILS" then
                return "DISPLAY_LOCATION_EXPERIENCE_DETAILS"
            end

            if a1 == "DISPLAY_LOCATION_DEV_STORE_SEE_ALL" then
                return "DISPLAY_LOCATION_DEV_STORE_SEE_ALL"
            end

            if a1 == "DISPLAY_LOCATION_CHARTS" then
                return "DISPLAY_LOCATION_CHARTS"
            end

            if a1 == "DISPLAY_LOCATION_EVENT_DETAILS" then
                return "DISPLAY_LOCATION_EVENT_DETAILS"
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_LANDING" then
                return "DISPLAY_LOCATION_MARKETPLACE_LANDING"
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_RESULTS" then
                return "DISPLAY_LOCATION_SEARCH_RESULTS"
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_LANDING" then
                return "DISPLAY_LOCATION_SEARCH_LANDING"
            end

            if a1 == "DISPLAY_LOCATION_SPOTLIGHT" then
                return "DISPLAY_LOCATION_SPOTLIGHT"
            end

            if a1 == "DISPLAY_LOCATION_HOME" then
                return "DISPLAY_LOCATION_HOME"
            end

            if a1 == "DISPLAY_LOCATION_SPOTLIGHT_COLLECTION" then
                return "DISPLAY_LOCATION_SPOTLIGHT_COLLECTION"
            end

            if a1 == "DISPLAY_LOCATION_PARTY_CHAT" then
                return "DISPLAY_LOCATION_PARTY_CHAT"
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_FAVORITES_SAVED" then
                return "DISPLAY_LOCATION_MARKETPLACE_FAVORITES_SAVED"
            end

            if a1 == "DISPLAY_LOCATION_PRE_AUTH_LANDING" then
                return "DISPLAY_LOCATION_PRE_AUTH_LANDING"
            end

            if a1 == "DISPLAY_LOCATION_SETTINGS" then
                return "DISPLAY_LOCATION_SETTINGS"
            end

            if a1 == "DISPLAY_LOCATION_BUILD" then
                return "DISPLAY_LOCATION_BUILD"
            end

            if a1 == "DISPLAY_LOCATION_COMMUNITY_PROFILE" then
                return "DISPLAY_LOCATION_COMMUNITY_PROFILE"
            end

            if a1 == "DISPLAY_LOCATION_MARKETPLACE_ITEM_DETAILS" then
                return "DISPLAY_LOCATION_MARKETPLACE_ITEM_DETAILS"
            end

            if a1 == "DISPLAY_LOCATION_HOME_SORT_DETAIL" then
                return "DISPLAY_LOCATION_HOME_SORT_DETAIL"
            end

            if a1 == "DISPLAY_LOCATION_SANDBOX" then
                return "DISPLAY_LOCATION_SANDBOX"
            end

            if a1 == "DISPLAY_LOCATION_GROUP_PROFILE" then
                return "DISPLAY_LOCATION_GROUP_PROFILE"
            end

            if a1 == "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE" then
                return "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE"
            end

            if a1 == "DISPLAY_LOCATION_EXPERIENCE_LEADERBOARD_SEE_ALL" then
                return "DISPLAY_LOCATION_EXPERIENCE_LEADERBOARD_SEE_ALL"
            end

            if a1 == "DISPLAY_LOCATION_CREATOR_EXPERIENCE_SETTINGS" then
                return "DISPLAY_LOCATION_CREATOR_EXPERIENCE_SETTINGS"
            end

            if a1 == "DISPLAY_LOCATION_BUY_ROBUX" then
                return "DISPLAY_LOCATION_BUY_ROBUX"
            end

            if a1 == "DISPLAY_LOCATION_USER_LIBRARY" then
                return "DISPLAY_LOCATION_USER_LIBRARY"
            end

            if a1 == "DISPLAY_LOCATION_PERKS" then
                return "DISPLAY_LOCATION_PERKS"
            end

            if a1 == "DISPLAY_LOCATION_NOTIFICATION_STREAM" then
                return "DISPLAY_LOCATION_NOTIFICATION_STREAM"
            end

            if a1 == "DISPLAY_LOCATION_USER_PROFILE_FRIEND_RECOMMENDATIONS" then
                return "DISPLAY_LOCATION_USER_PROFILE_FRIEND_RECOMMENDATIONS"
            end

            if a1 == "DISPLAY_LOCATION_GAME_ITEM_DETAILS" then
                return "DISPLAY_LOCATION_GAME_ITEM_DETAILS"
            end

            if a1 == "DISPLAY_LOCATION_CAMPAIGN" then
                return "DISPLAY_LOCATION_CAMPAIGN"
            end

            if a1 == "DISPLAY_LOCATION_PARENTAL_CONTROLS" then
                return "DISPLAY_LOCATION_PARENTAL_CONTROLS"
            end

            if a1 == "DISPLAY_LOCATION_USER_PROFILE" then
                return "DISPLAY_LOCATION_USER_PROFILE"
            end

            if a1 == "DISPLAY_LOCATION_REPLAY" then
                return "DISPLAY_LOCATION_REPLAY"
            end

            return nil
        end,
    },
}

return {DisplayLocation = v1.DisplayLocation}