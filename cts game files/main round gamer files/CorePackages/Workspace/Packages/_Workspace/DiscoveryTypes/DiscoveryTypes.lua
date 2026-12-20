-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes
-- Decompile time: 4.98 ms

require(script.RoduxTypes)

local SearchLandingPageSurface = require(script.SearchLandingPageSurface)
local PlayabilityStatusEnum = require(script.PlayabilityStatusEnum)
local PlayableUxTreatmentEnum = require(script.PlayableUxTreatmentEnum)

require(script.EnumGameDetailErrorTypes)

local EnumIgrsRating = require(script.EnumIgrsRating)
local GameCollectionItemTypes = require(script.GameCollectionItemTypes)
local GetFIntLuaAppRecommendedGamesCount = require(script.Flags.GetFIntLuaAppRecommendedGamesCount)
local FFlagEnableTopSongsSort = require(script.Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppUnifyPlayButtonMobileEdp = (require(script.Parent.SharedFlags)).FFlagLuaAppUnifyPlayButtonMobileEdp
local GetFFlagUIBloxUseFoundationButton = (require(script.Parent.SharedFlags)).UIBlox.GetFFlagUIBloxUseFoundationButton
local Parent_3 = script.Parent
local v1 = {OmniFeedPropsKey = require(Parent_3.AppCommonLib).Symbol.named("OmniFeedProps")}
v1.Constants = {
    SORT_INDEX_SELECTION_ORDER_MULTIPLIER = 100,
    SORT_SELECTION_ORDER_BASE = -1000,
    DEFAULT_GAME_FETCH_COUNT = 40,
    GAME_CAROUSEL_CHILD_PADDING = 12,
    GAME_CAROUSEL_PADDING = 15,
    GAME_CAROUSEL_SIDE_COMPACT_PADDING = 24,
    GAME_CAROUSEL_SIDE_WIDE_PADDING = 48,
    GAME_GRID_CHILD_PADDING = 12,
    GAME_GRID_PADDING = 15,
    GAME_GRID_TILE_FOOTER_HEIGHT = 70,
    GAME_DETAILS_ACTION_BAR_HEIGHT = if FFlagLuaAppUnifyPlayButtonMobileEdp then
        50
    else
        if not GetFFlagUIBloxUseFoundationButton() then 48 else 50,
    MAX_RECOMMENDED_GAMES_FETCH_COUNT = GetFIntLuaAppRecommendedGamesCount(),
}
v1.DataSourceType = {
    DiscoveryApi = "DiscoveryApi",
    ExploreApi = "ExploreApi",
    GamesApi = "GamesApi",
    Local = "Local",
    OmniAutocompleteApi = "OmniAutocompleteApi",
    SearchApi = "SearchApi",
    Unknown = "Unknown",
}
v1.ExperienceDetailsNoticeType = {InExperiencePurchase = "InExperiencePurchase"}
v1.ExploreContentType = require(script.ExploreContentType)
v1.GameBasicStatsLayoutType = require(script.GameBasicStatsLayoutType)
v1.GameCardLayoutType = require(script.GameCardLayoutType)
v1.EnumGameDetailErrorTypes = require(script.EnumGameDetailErrorTypes)
v1.EnumIgrsRating = EnumIgrsRating
v1.GameMediaImageType = require(script.GameMediaImageType)
v1.GameSortGroups = require(script.GameSortGroups)
v1.GameTopicIds = require(script.GameTopicIds)
v1.OmniRecommendationsContentType = require(script.OmniRecommendationsContentType)
v1.OmniFeedTypes = require(script.OmniFeedTypes)
v1.OmniFeedConstants = require(script.OmniFeedConstants)
v1.PlayabilityStatusEnum = PlayabilityStatusEnum
v1.PlayableUxTreatmentEnum = PlayableUxTreatmentEnum
v1.SearchSourceEvent = require(script.SearchSourceEvent)
v1.SearchTextTopicIds = require(script.SearchTextTopicIds)
v1.SearchLandingPageSurface = SearchLandingPageSurface
v1.SortContentType = if not FFlagEnableTopSongsSort then nil else require(script.SortContentType)
v1.GameCollectionItemTypes = GameCollectionItemTypes
v1["jest.config"] = script["jest.config"]

return v1