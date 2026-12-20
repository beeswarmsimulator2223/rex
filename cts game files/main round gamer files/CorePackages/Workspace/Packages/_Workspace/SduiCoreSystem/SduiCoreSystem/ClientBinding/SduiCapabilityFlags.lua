-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiCapabilityFlags
-- Decompile time: 6.08 ms

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)

local function isPinShortcutServiceEnabled() -- Line: 14
    return game:GetEngineFeature("PinShortcutServiceEnabled")
end

local v1 = {
    CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS = true,
    CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT = SharedFlags.FFlagSduiActiveFriendsFooterTreatment,
    CAPABILITY_SUPPORTS_MULTI_SIZE_POOL = SharedFlags.FFlagSduiPerSectionPoolSizing,
    CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON = SharedFlags.FFlagSduiEdpPersistentActionBarPlayButton,
    CAPABILITY_SUPPORTS_EDP_BUILD_TAG = SharedFlags.FFlagLuaAppEdpShowBuildTag,
    CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION = true,
    CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION = (function() -- Line: 18; upvalues: SharedFlags (val)
        if not SharedFlags.FFlagSduiPinShortcutAction
            or not game:GetEngineFeature("PinShortcutServiceEnabled") then
            return false
        end

        local u9 = nil
        pcall(function() -- Line: 27; upvalues: u9 (ref)
            u9 = game:GetService("PinShortcutService")
        end)

        if u9 == nil then
            return false
        end

        local success_2, err = pcall(function() -- Line: 33; upvalues: u9 (ref)
            return u9:IsAvailable()
        end)

        if not success_2 then
            return false
        end

        return err == true
    end)(),
    CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE = SharedFlags.FFlagSduiEventRsvpFacePile,
    CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES = SharedFlags.FFlagSduiScalePlayButtonAndImageSizes,
    CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES = true,
    CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets,
    CAPABILITY_SUPPORTS_CONTAINER_QUERIES = SharedFlags.FFlagSduiContainerQueries,
    CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL = SharedFlags.FFlagEnableGameJoinEarlyAccess,
    CAPABILITY_SUPPORTS_LEADERBOARD = SharedFlags.FFlagSduiLeaderboardCapability,
    CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC = SharedFlags.FFlagSduiContentRatingLabelIarcSupport,
    CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS = SharedFlags.FFlagInfoTableStableItemKeys,
}
local FFlagLuaAppHomeMomentVideoFallback = SharedFlags.FFlagLuaAppHomeMomentVideoFallback
    and SharedFlags.FFlagLuaAppVideoPlayerTrimAndMusic
v1.CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT = FFlagLuaAppHomeMomentVideoFallback
v1.CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS = SharedFlags.FFlagGroupAnnouncementsSdui
v1.CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS = SharedFlags.FFlagSduiReactionsComponent
local FFlagGroupForumPostTemplate = SharedFlags.FFlagGroupForumPostTemplate
    and SharedFlags.FFlagSduiMarkdownTextComponentEnabled
v1.CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE = FFlagGroupForumPostTemplate
v1.CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE = SharedFlags.FFlagEnableGroupMembersSduiPage
v1.CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS = SharedFlags.FFlagSduiGroupTelemetryHandlers
v1.CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT = Foundation.Utility.Flags.FoundationBadgeOverMediaAdaptive
v1.CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE = SharedFlags.FFlagSduiBadgeShape
local FFlagLuaAppEdpMomentVideo = SharedFlags.FFlagLuaAppEdpMomentVideo
    and SharedFlags.FFlagLuaAppVideoPlayerTrimAndMusic
v1.CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO = FFlagLuaAppEdpMomentVideo
local FFlagSafetyResourceBannerTelemetry = SharedFlags.FFlagSafetyResourceBannerTelemetry
    and SharedFlags.FFlagLuaAppSduiOpenExternalLinkAction
v1.CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER = FFlagSafetyResourceBannerTelemetry
v1.CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK = SharedFlags.FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch
v1.CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW = SharedFlags.FFlagLuaAppSduiSearchResultsVideoPreview
v1.CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED = SharedFlags.FFlagSduiUniverseItemConnectionsPlayed
v1.CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT = SharedFlags.FFlagLuaAppSduiGameTileFooterTrailingComponent
v1.CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA = SharedFlags.FFlagLuaAppSduiGameTileLaunchData
v1.CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT = SharedFlags.FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint
v1.CAPABILITY_SUPPORTS_FULL_BLEED_HERO = SharedFlags.FFlagLuaAppSduiFullBleedHero
local FFlagPromptsVideoSheetSupport = SharedFlags.FFlagPromptsVideoSheetSupport
    and SharedFlags.FFlagLuaAppEnableSduiHomePage
        and SharedFlags.FFlagSduiSheetComponent and SharedFlags.FFlagSduiDismissPromptAction
v1.CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET = FFlagPromptsVideoSheetSupport
v1.CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE = SharedFlags.FFlagSduiImageShare
local FFlagEnableOpenGameItemDetailsAction = SharedFlags.FFlagEnableOpenGameItemDetailsAction
    and SharedFlags.FFlagSduiToggleGamePassVote and SharedFlags.FFlagSduiRemoveGamePassFromInventory
v1.CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION = FFlagEnableOpenGameItemDetailsAction
v1.CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE = SharedFlags.FFlagLuaAppAdvertiseExperienceStorePurchaseSurface
v1.CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026 = SharedFlags.FFlagAppThemeChristmas2026
local FFlagAppThemeChristmas2026 = SharedFlags.FFlagAppThemeChristmas2026
    and SharedFlags.FFlagAppThemeChristmas2026ForAll
v1.CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL = FFlagAppThemeChristmas2026
v1.CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY = SharedFlags.FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay
v1.CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY = SharedFlags.FFlagSduiUniverseOnlyFetchFetchableFields

return v1