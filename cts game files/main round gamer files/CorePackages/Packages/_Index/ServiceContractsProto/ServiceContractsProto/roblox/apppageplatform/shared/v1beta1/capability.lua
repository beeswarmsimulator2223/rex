-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.capability
-- Decompile time: 8.21 ms

require(script.Parent.Parent.Parent.Parent.Parent.proto)
require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local v1 = {
    Capability = {
        fromNumber = function(a1) -- Line: 69; types: a1: number
            if a1 == 0 then
                return "CAPABILITY_INVALID"
            end

            if a1 == 1 then
                return "CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS"
            end

            if a1 == 2 then
                return "CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES"
            end

            if a1 == 3 then
                return "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES"
            end

            if a1 == 4 then
                return "CAPABILITY_SUPPORTS_MULTI_SIZE_POOL"
            end

            if a1 == 5 then
                return "CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS"
            end

            if a1 == 6 then
                return "CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT"
            end

            if a1 == 7 then
                return "CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK"
            end

            if a1 == 8 then
                return "CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED"
            end

            if a1 == 9 then
                return "CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT"
            end

            if a1 == 10 then
                return "CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT"
            end

            if a1 == 11 then
                return "CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT"
            end

            if a1 == 12 then
                return "CAPABILITY_SUPPORTS_FULL_BLEED_HERO"
            end

            if a1 == 13 then
                return "CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET"
            end

            if a1 == 14 then
                return "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026"
            end

            if a1 == 15 then
                return "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL"
            end

            if a1 == 16 then
                return "CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA"
            end

            if a1 == 17 then
                return "CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE"
            end

            if a1 == 18 then
                return "CAPABILITY_SUPPORTS_SDUI_SAVE_IMAGE"
            end

            if a1 == 19 then
                return "CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY"
            end

            if a1 == 20 then
                return "CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY"
            end

            if a1 == 2000 then
                return "CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON"
            end

            if a1 == 2001 then
                return "CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION"
            end

            if a1 == 2002 then
                return "CAPABILITY_SUPPORTS_SPLIT_PANE"
            end

            if a1 == 2003 then
                return "CAPABILITY_SUPPORTS_EDP_COMMUNITY_SECTION"
            end

            if a1 == 2004 then
                return "CAPABILITY_SUPPORTS_EDP_BUILD_TAG"
            end

            if a1 == 2005 then
                return "CAPABILITY_SUPPORTS_EDP_UNIVERSE_PRIVATE_SERVER_BINDING"
            end

            if a1 == 2006 then
                return "CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL"
            end

            if a1 == 2007 then
                return "CAPABILITY_SUPPORTS_CONTAINER_QUERIES"
            end

            if a1 == 2008 then
                return "CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS"
            end

            if a1 == 2009 then
                return "CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO"
            end

            if a1 == 2010 then
                return "CAPABILITY_SUPPORTS_LEADERBOARD"
            end

            if a1 == 2011 then
                return "CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC"
            end

            if a1 == 3000 then
                return "CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION"
            end

            if a1 == 3001 then
                return "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION"
            end

            if a1 == 3002 then
                return "CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE"
            end

            if a1 == 4000 then
                return "CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE"
            end

            if a1 == 5000 then
                return "CAPABILITY_SUPPORTS_COMMUNITY_ANNOUNCEMENTS"
            end

            if a1 == 5001 then
                return "CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS"
            end

            if a1 == 5002 then
                return "CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS"
            end

            if a1 == 5003 then
                return "CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE"
            end

            if a1 == 5004 then
                return "CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE"
            end

            if a1 == 5005 then
                return "CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS"
            end

            if a1 == 5006 then
                return "CAPABILITY_SUPPORTS_GROUP_HEADER_SOCIAL_LINKS"
            end

            if a1 == 6000 then
                return "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT"
            end

            if a1 == 6001 then
                return "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE"
            end

            if a1 == 7000 then
                return "CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER"
            end

            if a1 == 7001 then
                return "CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW"
            end

            if a1 == 7002 then
                return "CAPABILITY_SUPPORTS_EMPHASIS_TILE_IARC_RATING_ICON"
            end

            if a1 == 8000 then
                return "CAPABILITY_SUPPORTS_APP_DEBUG_PAGE"
            end

            return nil
        end,
        toNumber = function(a1) -- Line: 175
            if a1 == "CAPABILITY_INVALID" then
                return 0
            end

            if a1 == "CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS" then
                return 1
            end

            if a1 == "CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES" then
                return 2
            end

            if a1 == "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES" then
                return 3
            end

            if a1 == "CAPABILITY_SUPPORTS_MULTI_SIZE_POOL" then
                return 4
            end

            if a1 == "CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS" then
                return 5
            end

            if a1 == "CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT" then
                return 6
            end

            if a1 == "CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK" then
                return 7
            end

            if a1 == "CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED" then
                return 8
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT" then
                return 9
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT" then
                return 10
            end

            if a1 == "CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT" then
                return 11
            end

            if a1 == "CAPABILITY_SUPPORTS_FULL_BLEED_HERO" then
                return 12
            end

            if a1 == "CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET" then
                return 13
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026" then
                return 14
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL" then
                return 15
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA" then
                return 16
            end

            if a1 == "CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE" then
                return 17
            end

            if a1 == "CAPABILITY_SUPPORTS_SDUI_SAVE_IMAGE" then
                return 18
            end

            if a1 == "CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY" then
                return 19
            end

            if a1 == "CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY" then
                return 20
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON" then
                return 2000
            end

            if a1 == "CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION" then
                return 2001
            end

            if a1 == "CAPABILITY_SUPPORTS_SPLIT_PANE" then
                return 2002
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_COMMUNITY_SECTION" then
                return 2003
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_BUILD_TAG" then
                return 2004
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_UNIVERSE_PRIVATE_SERVER_BINDING" then
                return 2005
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL" then
                return 2006
            end

            if a1 == "CAPABILITY_SUPPORTS_CONTAINER_QUERIES" then
                return 2007
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS" then
                return 2008
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO" then
                return 2009
            end

            if a1 == "CAPABILITY_SUPPORTS_LEADERBOARD" then
                return 2010
            end

            if a1 == "CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC" then
                return 2011
            end

            if a1 == "CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION" then
                return 3000
            end

            if a1 == "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION" then
                return 3001
            end

            if a1 == "CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE" then
                return 3002
            end

            if a1 == "CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE" then
                return 4000
            end

            if a1 == "CAPABILITY_SUPPORTS_COMMUNITY_ANNOUNCEMENTS" then
                return 5000
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS" then
                return 5001
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS" then
                return 5002
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE" then
                return 5003
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE" then
                return 5004
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS" then
                return 5005
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_HEADER_SOCIAL_LINKS" then
                return 5006
            end

            if a1 == "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT" then
                return 6000
            end

            if a1 == "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE" then
                return 6001
            end

            if a1 == "CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER" then
                return 7000
            end

            if a1 == "CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW" then
                return 7001
            end

            if a1 == "CAPABILITY_SUPPORTS_EMPHASIS_TILE_IARC_RATING_ICON" then
                return 7002
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_DEBUG_PAGE" then
                return 8000
            end

            return a1
        end,
        fromName = function(a1) -- Line: 281; types: a1: string
            if a1 == "CAPABILITY_INVALID" then
                return "CAPABILITY_INVALID"
            end

            if a1 == "CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS" then
                return "CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS"
            end

            if a1 == "CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES" then
                return "CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES"
            end

            if a1 == "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES" then
                return "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES"
            end

            if a1 == "CAPABILITY_SUPPORTS_MULTI_SIZE_POOL" then
                return "CAPABILITY_SUPPORTS_MULTI_SIZE_POOL"
            end

            if a1 == "CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS" then
                return "CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS"
            end

            if a1 == "CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT" then
                return "CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT"
            end

            if a1 == "CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK" then
                return "CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK"
            end

            if a1 == "CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED" then
                return "CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED"
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT" then
                return "CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT"
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT" then
                return "CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT"
            end

            if a1 == "CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT" then
                return "CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT"
            end

            if a1 == "CAPABILITY_SUPPORTS_FULL_BLEED_HERO" then
                return "CAPABILITY_SUPPORTS_FULL_BLEED_HERO"
            end

            if a1 == "CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET" then
                return "CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET"
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026" then
                return "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026"
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL" then
                return "CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL"
            end

            if a1 == "CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA" then
                return "CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA"
            end

            if a1 == "CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE" then
                return "CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE"
            end

            if a1 == "CAPABILITY_SUPPORTS_SDUI_SAVE_IMAGE" then
                return "CAPABILITY_SUPPORTS_SDUI_SAVE_IMAGE"
            end

            if a1 == "CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY" then
                return "CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY"
            end

            if a1 == "CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY" then
                return "CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON" then
                return "CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON"
            end

            if a1 == "CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION" then
                return "CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION"
            end

            if a1 == "CAPABILITY_SUPPORTS_SPLIT_PANE" then
                return "CAPABILITY_SUPPORTS_SPLIT_PANE"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_COMMUNITY_SECTION" then
                return "CAPABILITY_SUPPORTS_EDP_COMMUNITY_SECTION"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_BUILD_TAG" then
                return "CAPABILITY_SUPPORTS_EDP_BUILD_TAG"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_UNIVERSE_PRIVATE_SERVER_BINDING" then
                return "CAPABILITY_SUPPORTS_EDP_UNIVERSE_PRIVATE_SERVER_BINDING"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL" then
                return "CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL"
            end

            if a1 == "CAPABILITY_SUPPORTS_CONTAINER_QUERIES" then
                return "CAPABILITY_SUPPORTS_CONTAINER_QUERIES"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS" then
                return "CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS"
            end

            if a1 == "CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO" then
                return "CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO"
            end

            if a1 == "CAPABILITY_SUPPORTS_LEADERBOARD" then
                return "CAPABILITY_SUPPORTS_LEADERBOARD"
            end

            if a1 == "CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC" then
                return "CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC"
            end

            if a1 == "CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION" then
                return "CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION"
            end

            if a1 == "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION" then
                return "CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION"
            end

            if a1 == "CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE" then
                return "CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE"
            end

            if a1 == "CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE" then
                return "CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE"
            end

            if a1 == "CAPABILITY_SUPPORTS_COMMUNITY_ANNOUNCEMENTS" then
                return "CAPABILITY_SUPPORTS_COMMUNITY_ANNOUNCEMENTS"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS" then
                return "CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS" then
                return "CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE" then
                return "CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE" then
                return "CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS" then
                return "CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS"
            end

            if a1 == "CAPABILITY_SUPPORTS_GROUP_HEADER_SOCIAL_LINKS" then
                return "CAPABILITY_SUPPORTS_GROUP_HEADER_SOCIAL_LINKS"
            end

            if a1 == "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT" then
                return "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT"
            end

            if a1 == "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE" then
                return "CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE"
            end

            if a1 == "CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER" then
                return "CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER"
            end

            if a1 == "CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW" then
                return "CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW"
            end

            if a1 == "CAPABILITY_SUPPORTS_EMPHASIS_TILE_IARC_RATING_ICON" then
                return "CAPABILITY_SUPPORTS_EMPHASIS_TILE_IARC_RATING_ICON"
            end

            if a1 == "CAPABILITY_SUPPORTS_APP_DEBUG_PAGE" then
                return "CAPABILITY_SUPPORTS_APP_DEBUG_PAGE"
            end

            return nil
        end,
    },
}

return {Capability = v1.Capability}