-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.ui_component_type
-- Decompile time: 23.89 ms

require(script.Parent.Parent.Parent.Parent.Parent.proto)
require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local v1 = {
    UiComponentType = {
        fromNumber = function(a1) -- Line: 166; types: a1: number
            if a1 == 0 then
                return "UI_COMPONENT_TYPE_INVALID"
            end

            if a1 == 1 then
                return "UI_COMPONENT_TYPE_FEED"
            end

            if a1 == 10 then
                return "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL"
            end

            if a1 == 11 then
                return "UI_COMPONENT_TYPE_COLLECTION_GRID"
            end

            if a1 == 12 then
                return "UI_COMPONENT_TYPE_SINGLE_ITEM_COLLECTION"
            end

            if a1 == 13 then
                return "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL_PLACEHOLDER"
            end

            if a1 == 14 then
                return "UI_COMPONENT_TYPE_VARIABLE_ITEM_WIDTH_CAROUSEL"
            end

            if a1 == 15 then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_COLLECTION"
            end

            if a1 == 17 then
                return "UI_COMPONENT_TYPE_COLLECTION_SLOTS_LAYOUT"
            end

            if a1 == 18 then
                return "UI_COMPONENT_TYPE_COLLECTION_GRID_PLACEHOLDER"
            end

            if a1 == 19 then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_FEED"
            end

            if a1 == 20 then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_ROW"
            end

            if a1 == 100 then
                return "UI_COMPONENT_TYPE_TILE"
            end

            if a1 == 101 then
                return "UI_COMPONENT_TYPE_GAME_TILE"
            end

            if a1 == 102 then
                return "UI_COMPONENT_TYPE_SEE_ALL_TILE"
            end

            if a1 == 103 then
                return "UI_COMPONENT_TYPE_BADGE_TILE"
            end

            if a1 == 104 then
                return "UI_COMPONENT_TYPE_SONG_TILE"
            end

            if a1 == 105 then
                return "UI_COMPONENT_TYPE_EVENT_TILE"
            end

            if a1 == 106 then
                return "UI_COMPONENT_TYPE_PLACEHOLDER_TILE"
            end

            if a1 == 107 then
                return "UI_COMPONENT_TYPE_SPONSORED_TWO_BY_ONE_TILE"
            end

            if a1 == 108 then
                return "UI_COMPONENT_TYPE_SPONSORED_ONE_BY_TWO_TILE"
            end

            if a1 == 109 then
                return "UI_COMPONENT_TYPE_USER_SEARCH_TILE"
            end

            if a1 == 110 then
                return "UI_COMPONENT_TYPE_INTERACTABLE_TILE_WRAPPER"
            end

            if a1 == 200 then
                return "UI_COMPONENT_TYPE_BUTTON"
            end

            if a1 == 201 then
                return "UI_COMPONENT_TYPE_IMAGE"
            end

            if a1 == 202 then
                return "UI_COMPONENT_TYPE_TEXT"
            end

            if a1 == 203 then
                return "UI_COMPONENT_TYPE_VIEW"
            end

            if a1 == 204 then
                return "UI_COMPONENT_TYPE_DIVIDER"
            end

            if a1 == 205 then
                return "UI_COMPONENT_TYPE_DIALOG"
            end

            if a1 == 206 then
                return "UI_COMPONENT_TYPE_TEXT_ICON_ROW"
            end

            if a1 == 207 then
                return "UI_COMPONENT_TYPE_TEXT_PILL"
            end

            if a1 == 208 then
                return "UI_COMPONENT_TYPE_SECTION_HEADER"
            end

            if a1 == 209 then
                return "UI_COMPONENT_TYPE_SLOT_OVERLAY"
            end

            if a1 == 210 then
                return "UI_COMPONENT_TYPE_TILE_FOOTER"
            end

            if a1 == 211 then
                return "UI_COMPONENT_TYPE_ATTRIBUTION_ROW"
            end

            if a1 == 212 then
                return "UI_COMPONENT_TYPE_GAME_TILE_ACTIVE_FRIENDS_FOOTER"
            end

            if a1 == 213 then
                return "UI_COMPONENT_TYPE_HERO_UNIT"
            end

            if a1 == 214 then
                return "UI_COMPONENT_TYPE_HOLD_TO_PLAY"
            end

            if a1 == 215 then
                return "UI_COMPONENT_TYPE_PLAY_BUTTON"
            end

            if a1 == 216 then
                return "UI_COMPONENT_TYPE_COUNTDOWN_TEXT_ICON_ROW"
            end

            if a1 == 217 then
                return "UI_COMPONENT_TYPE_INFO_TABLE"
            end

            if a1 == 218 then
                return "UI_COMPONENT_TYPE_INFO_TABLE_CELL"
            end

            if a1 == 219 then
                return "UI_COMPONENT_TYPE_CHIP"
            end

            if a1 == 220 then
                return "UI_COMPONENT_TYPE_DUAL_ACTION_CHIP"
            end

            if a1 == 221 then
                return "UI_COMPONENT_TYPE_EXPANDABLE_TEXT"
            end

            if a1 == 222 then
                return "UI_COMPONENT_TYPE_ASSOCIATED_ITEMS_ROW"
            end

            if a1 == 223 then
                return "UI_COMPONENT_TYPE_OVERFLOW_MENU"
            end

            if a1 == 224 then
                return "UI_COMPONENT_TYPE_DETAILS_PAGE_IMAGE_HEADER"
            end

            if a1 == 225 then
                return "UI_COMPONENT_TYPE_CARD"
            end

            if a1 == 226 then
                return "UI_COMPONENT_TYPE_TABS"
            end

            if a1 == 227 then
                return "UI_COMPONENT_TYPE_ACTION_BAR"
            end

            if a1 == 228 then
                return "UI_COMPONENT_TYPE_ICON"
            end

            if a1 == 229 then
                return "UI_COMPONENT_TYPE_CIRCLE_ICON"
            end

            if a1 == 230 then
                return "UI_COMPONENT_TYPE_CONTENT_RATING_LABEL"
            end

            if a1 == 231 then
                return "UI_COMPONENT_TYPE_PLAY_BUTTON_CONTEXTUAL_MESSAGE"
            end

            if a1 == 232 then
                return "UI_COMPONENT_TYPE_MEDIA_GALLERY"
            end

            if a1 == 233 then
                return "UI_COMPONENT_TYPE_CONTENT_ROW"
            end

            if a1 == 234 then
                return "UI_COMPONENT_TYPE_LINK_TEXT"
            end

            if a1 == 235 then
                return "UI_COMPONENT_TYPE_COACHMARK"
            end

            if a1 == 236 then
                return "UI_COMPONENT_TYPE_BADGE"
            end

            if a1 == 237 then
                return "UI_COMPONENT_TYPE_SUBSCRIPTION_CELL"
            end

            if a1 == 238 then
                return "UI_COMPONENT_TYPE_SHEET_FULL_BLEED"
            end

            if a1 == 239 then
                return "UI_COMPONENT_TYPE_SYSTEM_BANNER"
            end

            if a1 == 240 then
                return "UI_COMPONENT_TYPE_PLAY_WITH_REWARD"
            end

            if a1 == 241 then
                return "UI_COMPONENT_TYPE_ICON_BUTTON"
            end

            if a1 == 242 then
                return "UI_COMPONENT_TYPE_AGE_CHECK_UPSELL_ROW"
            end

            if a1 == 243 then
                return "UI_COMPONENT_TYPE_PAGE_HEADER"
            end

            if a1 == 244 then
                return "UI_COMPONENT_TYPE_AVATAR_GROUP"
            end

            if a1 == 245 then
                return "UI_COMPONENT_TYPE_TOOLTIP"
            end

            if a1 == 246 then
                return "UI_COMPONENT_TYPE_AI_OVERVIEW"
            end

            if a1 == 247 then
                return "UI_COMPONENT_TYPE_SKELETON"
            end

            if a1 == 248 then
                return "UI_COMPONENT_TYPE_PLACEHOLDER"
            end

            if a1 == 249 then
                return "UI_COMPONENT_TYPE_PLACEHOLDER_WRAPPER"
            end

            if a1 == 250 then
                return "UI_COMPONENT_TYPE_REVEAL_TEXT"
            end

            if a1 == 251 then
                return "UI_COMPONENT_TYPE_SHIMMER_TEXT"
            end

            if a1 == 252 then
                return "UI_COMPONENT_TYPE_APP_DOWNLOAD_BUTTON"
            end

            if a1 == 253 then
                return "UI_COMPONENT_TYPE_LOGO"
            end

            if a1 == 254 then
                return "UI_COMPONENT_TYPE_FEEDBACK_BANNER"
            end

            if a1 == 255 then
                return "UI_COMPONENT_TYPE_GAME_SORT_DROP_DOWN"
            end

            if a1 == 256 then
                return "UI_COMPONENT_TYPE_LAYERED_CONTAINER"
            end

            if a1 == 257 then
                return "UI_COMPONENT_TYPE_BACKGROUND_BLUR"
            end

            if a1 == 258 then
                return "UI_COMPONENT_TYPE_VIRTUAL_GAME_ITEM_TEXT"
            end

            if a1 == 259 then
                return "UI_COMPONENT_TYPE_VIDEO_PLAYER"
            end

            if a1 == 260 then
                return "UI_COMPONENT_TYPE_VERTICAL_LIST_WITH_IMPRESSIONS"
            end

            if a1 == 261 then
                return "UI_COMPONENT_TYPE_REVEAL_ROWS_BUTTON_WITH_DIVIDER"
            end

            if a1 == 262 then
                return "UI_COMPONENT_TYPE_HERO_UNIT_BOTTOM_ROW"
            end

            if a1 == 263 then
                return "UI_COMPONENT_TYPE_HOME_USER_INFO_WIDGET"
            end

            if a1 == 264 then
                return "UI_COMPONENT_TYPE_GAME_TILE_HIDDEN_STATE"
            end

            if a1 == 265 then
                return "UI_COMPONENT_TYPE_PLUS_EARLY_ACCESS_UPSELL"
            end

            if a1 == 266 then
                return "UI_COMPONENT_TYPE_TOGGLE"
            end

            if a1 == 267 then
                return "UI_COMPONENT_TYPE_LIST_ROOT"
            end

            if a1 == 268 then
                return "UI_COMPONENT_TYPE_LIST_ITEM"
            end

            if a1 == 269 then
                return "UI_COMPONENT_TYPE_MARKDOWN_TEXT"
            end

            if a1 == 270 then
                return "UI_COMPONENT_TYPE_SIGN_UP_FORM"
            end

            if a1 == 271 then
                return "UI_COMPONENT_TYPE_BANNER_CONTEXT"
            end

            if a1 == 272 then
                return "UI_COMPONENT_TYPE_VIEWPORT_VISIBILITY"
            end

            if a1 == 273 then
                return "UI_COMPONENT_TYPE_PROGRESS"
            end

            if a1 == 274 then
                return "UI_COMPONENT_TYPE_LINE_LIMITED_TEXT"
            end

            if a1 == 275 then
                return "UI_COMPONENT_TYPE_CUSTOM_FORM"
            end

            if a1 == 276 then
                return "UI_COMPONENT_TYPE_ACCORDION"
            end

            if a1 == 277 then
                return "UI_COMPONENT_TYPE_ACCORDION_ITEM"
            end

            if a1 == 278 then
                return "UI_COMPONENT_TYPE_CONFIG_DRIVEN_FORM"
            end

            if a1 == 279 then
                return "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ROOT"
            end

            if a1 == 280 then
                return "UI_COMPONENT_TYPE_SEARCH_AUTOCOMPLETE_SUGGESTION"
            end

            if a1 == 281 then
                return "UI_COMPONENT_TYPE_REACTIONS"
            end

            if a1 == 282 then
                return "UI_COMPONENT_TYPE_BANNER"
            end

            if a1 == 283 then
                return "UI_COMPONENT_TYPE_SHEET"
            end

            if a1 == 284 then
                return "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ITEM"
            end

            if a1 == 285 then
                return "UI_COMPONENT_TYPE_STATUS_BADGE"
            end

            if a1 == 286 then
                return "UI_COMPONENT_TYPE_MURAL_SECTION"
            end

            if a1 == 287 then
                return "UI_COMPONENT_TYPE_STATUS_INDICATOR"
            end

            if a1 == 288 then
                return "UI_COMPONENT_TYPE_RATING"
            end

            if a1 == 289 then
                return "UI_COMPONENT_TYPE_FLOATING_BANNER"
            end

            if a1 == 290 then
                return "UI_COMPONENT_TYPE_DROPDOWN_CHIP"
            end

            if a1 == 291 then
                return "UI_COMPONENT_TYPE_FULL_BLEED_HERO"
            end

            if a1 == 292 then
                return "UI_COMPONENT_TYPE_AVATAR_ICON"
            end

            if a1 == 293 then
                return "UI_COMPONENT_TYPE_LOADING"
            end

            if a1 == 294 then
                return "UI_COMPONENT_TYPE_AVATAR"
            end

            if a1 == 295 then
                return "UI_COMPONENT_TYPE_CHECKBOX"
            end

            if a1 == 300 then
                return "UI_COMPONENT_TYPE_FOCUS_NAV_ACTIONS"
            end

            if a1 == 400 then
                return "UI_COMPONENT_TYPE_FRAGMENT"
            end

            if a1 == 401 then
                return "UI_COMPONENT_TYPE_EXPERIMENTAL"
            end

            if a1 == 500 then
                return "UI_COMPONENT_TYPE_VERTICAL_FEED"
            end

            if a1 == 501 then
                return "UI_COMPONENT_TYPE_SNAPPING_FEED"
            end

            if a1 == 600 then
                return "UI_COMPONENT_TYPE_CATALOG_VIRTUALIZED_FEED"
            end

            if a1 == 601 then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_GROUP"
            end

            if a1 == 602 then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_CAROUSEL"
            end

            if a1 == 603 then
                return "UI_COMPONENT_TYPE_CATALOG_CATEGORY_MENU"
            end

            if a1 == 604 then
                return "UI_COMPONENT_TYPE_CATALOG_HERO_UNIT"
            end

            if a1 == 605 then
                return "UI_COMPONENT_TYPE_MARKETPLACE_FAVORITES_CATEGORY_MENU"
            end

            if a1 == 606 then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_GRID"
            end

            if a1 == 607 then
                return "UI_COMPONENT_TYPE_ITEM_MEDIA_HEADER"
            end

            if a1 == 608 then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_CARD"
            end

            if a1 == 700 then
                return "UI_COMPONENT_TYPE_FILTER_PILLS_CAROUSEL"
            end

            if a1 == 701 then
                return "UI_COMPONENT_TYPE_PILL_TABS_CAROUSEL"
            end

            if a1 == 800 then
                return "UI_COMPONENT_TYPE_USER_LIST"
            end

            if a1 == 801 then
                return "UI_COMPONENT_TYPE_FRIEND_REQUEST_BUTTON"
            end

            if a1 == 802 then
                return "UI_COMPONENT_TYPE_FRIEND_CAROUSEL"
            end

            if a1 == 803 then
                return "UI_COMPONENT_TYPE_PYMK_CAROUSEL"
            end

            if a1 == 804 then
                return "UI_COMPONENT_TYPE_FRIENDS_OWNED_CHIP"
            end

            if a1 == 900 then
                return "UI_COMPONENT_TYPE_GROUP_FORUM_POST_PREVIEW"
            end

            if a1 == 901 then
                return "UI_COMPONENT_TYPE_GROUP_SIDEBAR"
            end

            if a1 == 902 then
                return "UI_COMPONENT_TYPE_GROUP_SECTION"
            end

            if a1 == 903 then
                return "UI_COMPONENT_TYPE_GROUP_HEADER"
            end

            if a1 == 904 then
                return "UI_COMPONENT_TYPE_GROUP_MEMBERS_LIST"
            end

            if a1 == 1000 then
                return "UI_COMPONENT_TYPE_PARENTAL_CONTROLS_BAR_CHART"
            end

            if a1 == 9999 then
                return "UI_COMPONENT_TYPE_MOCK_COMPONENT"
            end

            return nil
        end,
        toNumber = function(a1) -- Line: 466
            if a1 == "UI_COMPONENT_TYPE_INVALID" then
                return 0
            end

            if a1 == "UI_COMPONENT_TYPE_FEED" then
                return 1
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL" then
                return 10
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_GRID" then
                return 11
            end

            if a1 == "UI_COMPONENT_TYPE_SINGLE_ITEM_COLLECTION" then
                return 12
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL_PLACEHOLDER" then
                return 13
            end

            if a1 == "UI_COMPONENT_TYPE_VARIABLE_ITEM_WIDTH_CAROUSEL" then
                return 14
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_COLLECTION" then
                return 15
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_SLOTS_LAYOUT" then
                return 17
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_GRID_PLACEHOLDER" then
                return 18
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_FEED" then
                return 19
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_ROW" then
                return 20
            end

            if a1 == "UI_COMPONENT_TYPE_TILE" then
                return 100
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE" then
                return 101
            end

            if a1 == "UI_COMPONENT_TYPE_SEE_ALL_TILE" then
                return 102
            end

            if a1 == "UI_COMPONENT_TYPE_BADGE_TILE" then
                return 103
            end

            if a1 == "UI_COMPONENT_TYPE_SONG_TILE" then
                return 104
            end

            if a1 == "UI_COMPONENT_TYPE_EVENT_TILE" then
                return 105
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER_TILE" then
                return 106
            end

            if a1 == "UI_COMPONENT_TYPE_SPONSORED_TWO_BY_ONE_TILE" then
                return 107
            end

            if a1 == "UI_COMPONENT_TYPE_SPONSORED_ONE_BY_TWO_TILE" then
                return 108
            end

            if a1 == "UI_COMPONENT_TYPE_USER_SEARCH_TILE" then
                return 109
            end

            if a1 == "UI_COMPONENT_TYPE_INTERACTABLE_TILE_WRAPPER" then
                return 110
            end

            if a1 == "UI_COMPONENT_TYPE_BUTTON" then
                return 200
            end

            if a1 == "UI_COMPONENT_TYPE_IMAGE" then
                return 201
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT" then
                return 202
            end

            if a1 == "UI_COMPONENT_TYPE_VIEW" then
                return 203
            end

            if a1 == "UI_COMPONENT_TYPE_DIVIDER" then
                return 204
            end

            if a1 == "UI_COMPONENT_TYPE_DIALOG" then
                return 205
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT_ICON_ROW" then
                return 206
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT_PILL" then
                return 207
            end

            if a1 == "UI_COMPONENT_TYPE_SECTION_HEADER" then
                return 208
            end

            if a1 == "UI_COMPONENT_TYPE_SLOT_OVERLAY" then
                return 209
            end

            if a1 == "UI_COMPONENT_TYPE_TILE_FOOTER" then
                return 210
            end

            if a1 == "UI_COMPONENT_TYPE_ATTRIBUTION_ROW" then
                return 211
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE_ACTIVE_FRIENDS_FOOTER" then
                return 212
            end

            if a1 == "UI_COMPONENT_TYPE_HERO_UNIT" then
                return 213
            end

            if a1 == "UI_COMPONENT_TYPE_HOLD_TO_PLAY" then
                return 214
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_BUTTON" then
                return 215
            end

            if a1 == "UI_COMPONENT_TYPE_COUNTDOWN_TEXT_ICON_ROW" then
                return 216
            end

            if a1 == "UI_COMPONENT_TYPE_INFO_TABLE" then
                return 217
            end

            if a1 == "UI_COMPONENT_TYPE_INFO_TABLE_CELL" then
                return 218
            end

            if a1 == "UI_COMPONENT_TYPE_CHIP" then
                return 219
            end

            if a1 == "UI_COMPONENT_TYPE_DUAL_ACTION_CHIP" then
                return 220
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_TEXT" then
                return 221
            end

            if a1 == "UI_COMPONENT_TYPE_ASSOCIATED_ITEMS_ROW" then
                return 222
            end

            if a1 == "UI_COMPONENT_TYPE_OVERFLOW_MENU" then
                return 223
            end

            if a1 == "UI_COMPONENT_TYPE_DETAILS_PAGE_IMAGE_HEADER" then
                return 224
            end

            if a1 == "UI_COMPONENT_TYPE_CARD" then
                return 225
            end

            if a1 == "UI_COMPONENT_TYPE_TABS" then
                return 226
            end

            if a1 == "UI_COMPONENT_TYPE_ACTION_BAR" then
                return 227
            end

            if a1 == "UI_COMPONENT_TYPE_ICON" then
                return 228
            end

            if a1 == "UI_COMPONENT_TYPE_CIRCLE_ICON" then
                return 229
            end

            if a1 == "UI_COMPONENT_TYPE_CONTENT_RATING_LABEL" then
                return 230
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_BUTTON_CONTEXTUAL_MESSAGE" then
                return 231
            end

            if a1 == "UI_COMPONENT_TYPE_MEDIA_GALLERY" then
                return 232
            end

            if a1 == "UI_COMPONENT_TYPE_CONTENT_ROW" then
                return 233
            end

            if a1 == "UI_COMPONENT_TYPE_LINK_TEXT" then
                return 234
            end

            if a1 == "UI_COMPONENT_TYPE_COACHMARK" then
                return 235
            end

            if a1 == "UI_COMPONENT_TYPE_BADGE" then
                return 236
            end

            if a1 == "UI_COMPONENT_TYPE_SUBSCRIPTION_CELL" then
                return 237
            end

            if a1 == "UI_COMPONENT_TYPE_SHEET_FULL_BLEED" then
                return 238
            end

            if a1 == "UI_COMPONENT_TYPE_SYSTEM_BANNER" then
                return 239
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_WITH_REWARD" then
                return 240
            end

            if a1 == "UI_COMPONENT_TYPE_ICON_BUTTON" then
                return 241
            end

            if a1 == "UI_COMPONENT_TYPE_AGE_CHECK_UPSELL_ROW" then
                return 242
            end

            if a1 == "UI_COMPONENT_TYPE_PAGE_HEADER" then
                return 243
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR_GROUP" then
                return 244
            end

            if a1 == "UI_COMPONENT_TYPE_TOOLTIP" then
                return 245
            end

            if a1 == "UI_COMPONENT_TYPE_AI_OVERVIEW" then
                return 246
            end

            if a1 == "UI_COMPONENT_TYPE_SKELETON" then
                return 247
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER" then
                return 248
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER_WRAPPER" then
                return 249
            end

            if a1 == "UI_COMPONENT_TYPE_REVEAL_TEXT" then
                return 250
            end

            if a1 == "UI_COMPONENT_TYPE_SHIMMER_TEXT" then
                return 251
            end

            if a1 == "UI_COMPONENT_TYPE_APP_DOWNLOAD_BUTTON" then
                return 252
            end

            if a1 == "UI_COMPONENT_TYPE_LOGO" then
                return 253
            end

            if a1 == "UI_COMPONENT_TYPE_FEEDBACK_BANNER" then
                return 254
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_SORT_DROP_DOWN" then
                return 255
            end

            if a1 == "UI_COMPONENT_TYPE_LAYERED_CONTAINER" then
                return 256
            end

            if a1 == "UI_COMPONENT_TYPE_BACKGROUND_BLUR" then
                return 257
            end

            if a1 == "UI_COMPONENT_TYPE_VIRTUAL_GAME_ITEM_TEXT" then
                return 258
            end

            if a1 == "UI_COMPONENT_TYPE_VIDEO_PLAYER" then
                return 259
            end

            if a1 == "UI_COMPONENT_TYPE_VERTICAL_LIST_WITH_IMPRESSIONS" then
                return 260
            end

            if a1 == "UI_COMPONENT_TYPE_REVEAL_ROWS_BUTTON_WITH_DIVIDER" then
                return 261
            end

            if a1 == "UI_COMPONENT_TYPE_HERO_UNIT_BOTTOM_ROW" then
                return 262
            end

            if a1 == "UI_COMPONENT_TYPE_HOME_USER_INFO_WIDGET" then
                return 263
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE_HIDDEN_STATE" then
                return 264
            end

            if a1 == "UI_COMPONENT_TYPE_PLUS_EARLY_ACCESS_UPSELL" then
                return 265
            end

            if a1 == "UI_COMPONENT_TYPE_TOGGLE" then
                return 266
            end

            if a1 == "UI_COMPONENT_TYPE_LIST_ROOT" then
                return 267
            end

            if a1 == "UI_COMPONENT_TYPE_LIST_ITEM" then
                return 268
            end

            if a1 == "UI_COMPONENT_TYPE_MARKDOWN_TEXT" then
                return 269
            end

            if a1 == "UI_COMPONENT_TYPE_SIGN_UP_FORM" then
                return 270
            end

            if a1 == "UI_COMPONENT_TYPE_BANNER_CONTEXT" then
                return 271
            end

            if a1 == "UI_COMPONENT_TYPE_VIEWPORT_VISIBILITY" then
                return 272
            end

            if a1 == "UI_COMPONENT_TYPE_PROGRESS" then
                return 273
            end

            if a1 == "UI_COMPONENT_TYPE_LINE_LIMITED_TEXT" then
                return 274
            end

            if a1 == "UI_COMPONENT_TYPE_CUSTOM_FORM" then
                return 275
            end

            if a1 == "UI_COMPONENT_TYPE_ACCORDION" then
                return 276
            end

            if a1 == "UI_COMPONENT_TYPE_ACCORDION_ITEM" then
                return 277
            end

            if a1 == "UI_COMPONENT_TYPE_CONFIG_DRIVEN_FORM" then
                return 278
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ROOT" then
                return 279
            end

            if a1 == "UI_COMPONENT_TYPE_SEARCH_AUTOCOMPLETE_SUGGESTION" then
                return 280
            end

            if a1 == "UI_COMPONENT_TYPE_REACTIONS" then
                return 281
            end

            if a1 == "UI_COMPONENT_TYPE_BANNER" then
                return 282
            end

            if a1 == "UI_COMPONENT_TYPE_SHEET" then
                return 283
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ITEM" then
                return 284
            end

            if a1 == "UI_COMPONENT_TYPE_STATUS_BADGE" then
                return 285
            end

            if a1 == "UI_COMPONENT_TYPE_MURAL_SECTION" then
                return 286
            end

            if a1 == "UI_COMPONENT_TYPE_STATUS_INDICATOR" then
                return 287
            end

            if a1 == "UI_COMPONENT_TYPE_RATING" then
                return 288
            end

            if a1 == "UI_COMPONENT_TYPE_FLOATING_BANNER" then
                return 289
            end

            if a1 == "UI_COMPONENT_TYPE_DROPDOWN_CHIP" then
                return 290
            end

            if a1 == "UI_COMPONENT_TYPE_FULL_BLEED_HERO" then
                return 291
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR_ICON" then
                return 292
            end

            if a1 == "UI_COMPONENT_TYPE_LOADING" then
                return 293
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR" then
                return 294
            end

            if a1 == "UI_COMPONENT_TYPE_CHECKBOX" then
                return 295
            end

            if a1 == "UI_COMPONENT_TYPE_FOCUS_NAV_ACTIONS" then
                return 300
            end

            if a1 == "UI_COMPONENT_TYPE_FRAGMENT" then
                return 400
            end

            if a1 == "UI_COMPONENT_TYPE_EXPERIMENTAL" then
                return 401
            end

            if a1 == "UI_COMPONENT_TYPE_VERTICAL_FEED" then
                return 500
            end

            if a1 == "UI_COMPONENT_TYPE_SNAPPING_FEED" then
                return 501
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_VIRTUALIZED_FEED" then
                return 600
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_GROUP" then
                return 601
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_CAROUSEL" then
                return 602
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_CATEGORY_MENU" then
                return 603
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_HERO_UNIT" then
                return 604
            end

            if a1 == "UI_COMPONENT_TYPE_MARKETPLACE_FAVORITES_CATEGORY_MENU" then
                return 605
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_GRID" then
                return 606
            end

            if a1 == "UI_COMPONENT_TYPE_ITEM_MEDIA_HEADER" then
                return 607
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_CARD" then
                return 608
            end

            if a1 == "UI_COMPONENT_TYPE_FILTER_PILLS_CAROUSEL" then
                return 700
            end

            if a1 == "UI_COMPONENT_TYPE_PILL_TABS_CAROUSEL" then
                return 701
            end

            if a1 == "UI_COMPONENT_TYPE_USER_LIST" then
                return 800
            end

            if a1 == "UI_COMPONENT_TYPE_FRIEND_REQUEST_BUTTON" then
                return 801
            end

            if a1 == "UI_COMPONENT_TYPE_FRIEND_CAROUSEL" then
                return 802
            end

            if a1 == "UI_COMPONENT_TYPE_PYMK_CAROUSEL" then
                return 803
            end

            if a1 == "UI_COMPONENT_TYPE_FRIENDS_OWNED_CHIP" then
                return 804
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_FORUM_POST_PREVIEW" then
                return 900
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_SIDEBAR" then
                return 901
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_SECTION" then
                return 902
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_HEADER" then
                return 903
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_MEMBERS_LIST" then
                return 904
            end

            if a1 == "UI_COMPONENT_TYPE_PARENTAL_CONTROLS_BAR_CHART" then
                return 1000
            end

            if a1 == "UI_COMPONENT_TYPE_MOCK_COMPONENT" then
                return 9999
            end

            return a1
        end,
        fromName = function(a1) -- Line: 766; types: a1: string
            if a1 == "UI_COMPONENT_TYPE_INVALID" then
                return "UI_COMPONENT_TYPE_INVALID"
            end

            if a1 == "UI_COMPONENT_TYPE_FEED" then
                return "UI_COMPONENT_TYPE_FEED"
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL" then
                return "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_GRID" then
                return "UI_COMPONENT_TYPE_COLLECTION_GRID"
            end

            if a1 == "UI_COMPONENT_TYPE_SINGLE_ITEM_COLLECTION" then
                return "UI_COMPONENT_TYPE_SINGLE_ITEM_COLLECTION"
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL_PLACEHOLDER" then
                return "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL_PLACEHOLDER"
            end

            if a1 == "UI_COMPONENT_TYPE_VARIABLE_ITEM_WIDTH_CAROUSEL" then
                return "UI_COMPONENT_TYPE_VARIABLE_ITEM_WIDTH_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_COLLECTION" then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_COLLECTION"
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_SLOTS_LAYOUT" then
                return "UI_COMPONENT_TYPE_COLLECTION_SLOTS_LAYOUT"
            end

            if a1 == "UI_COMPONENT_TYPE_COLLECTION_GRID_PLACEHOLDER" then
                return "UI_COMPONENT_TYPE_COLLECTION_GRID_PLACEHOLDER"
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_FEED" then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_FEED"
            end

            if a1 == "UI_COMPONENT_TYPE_OPTION_SELECTOR_ROW" then
                return "UI_COMPONENT_TYPE_OPTION_SELECTOR_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_TILE" then
                return "UI_COMPONENT_TYPE_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE" then
                return "UI_COMPONENT_TYPE_GAME_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_SEE_ALL_TILE" then
                return "UI_COMPONENT_TYPE_SEE_ALL_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_BADGE_TILE" then
                return "UI_COMPONENT_TYPE_BADGE_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_SONG_TILE" then
                return "UI_COMPONENT_TYPE_SONG_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_EVENT_TILE" then
                return "UI_COMPONENT_TYPE_EVENT_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER_TILE" then
                return "UI_COMPONENT_TYPE_PLACEHOLDER_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_SPONSORED_TWO_BY_ONE_TILE" then
                return "UI_COMPONENT_TYPE_SPONSORED_TWO_BY_ONE_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_SPONSORED_ONE_BY_TWO_TILE" then
                return "UI_COMPONENT_TYPE_SPONSORED_ONE_BY_TWO_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_USER_SEARCH_TILE" then
                return "UI_COMPONENT_TYPE_USER_SEARCH_TILE"
            end

            if a1 == "UI_COMPONENT_TYPE_INTERACTABLE_TILE_WRAPPER" then
                return "UI_COMPONENT_TYPE_INTERACTABLE_TILE_WRAPPER"
            end

            if a1 == "UI_COMPONENT_TYPE_BUTTON" then
                return "UI_COMPONENT_TYPE_BUTTON"
            end

            if a1 == "UI_COMPONENT_TYPE_IMAGE" then
                return "UI_COMPONENT_TYPE_IMAGE"
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT" then
                return "UI_COMPONENT_TYPE_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_VIEW" then
                return "UI_COMPONENT_TYPE_VIEW"
            end

            if a1 == "UI_COMPONENT_TYPE_DIVIDER" then
                return "UI_COMPONENT_TYPE_DIVIDER"
            end

            if a1 == "UI_COMPONENT_TYPE_DIALOG" then
                return "UI_COMPONENT_TYPE_DIALOG"
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT_ICON_ROW" then
                return "UI_COMPONENT_TYPE_TEXT_ICON_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_TEXT_PILL" then
                return "UI_COMPONENT_TYPE_TEXT_PILL"
            end

            if a1 == "UI_COMPONENT_TYPE_SECTION_HEADER" then
                return "UI_COMPONENT_TYPE_SECTION_HEADER"
            end

            if a1 == "UI_COMPONENT_TYPE_SLOT_OVERLAY" then
                return "UI_COMPONENT_TYPE_SLOT_OVERLAY"
            end

            if a1 == "UI_COMPONENT_TYPE_TILE_FOOTER" then
                return "UI_COMPONENT_TYPE_TILE_FOOTER"
            end

            if a1 == "UI_COMPONENT_TYPE_ATTRIBUTION_ROW" then
                return "UI_COMPONENT_TYPE_ATTRIBUTION_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE_ACTIVE_FRIENDS_FOOTER" then
                return "UI_COMPONENT_TYPE_GAME_TILE_ACTIVE_FRIENDS_FOOTER"
            end

            if a1 == "UI_COMPONENT_TYPE_HERO_UNIT" then
                return "UI_COMPONENT_TYPE_HERO_UNIT"
            end

            if a1 == "UI_COMPONENT_TYPE_HOLD_TO_PLAY" then
                return "UI_COMPONENT_TYPE_HOLD_TO_PLAY"
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_BUTTON" then
                return "UI_COMPONENT_TYPE_PLAY_BUTTON"
            end

            if a1 == "UI_COMPONENT_TYPE_COUNTDOWN_TEXT_ICON_ROW" then
                return "UI_COMPONENT_TYPE_COUNTDOWN_TEXT_ICON_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_INFO_TABLE" then
                return "UI_COMPONENT_TYPE_INFO_TABLE"
            end

            if a1 == "UI_COMPONENT_TYPE_INFO_TABLE_CELL" then
                return "UI_COMPONENT_TYPE_INFO_TABLE_CELL"
            end

            if a1 == "UI_COMPONENT_TYPE_CHIP" then
                return "UI_COMPONENT_TYPE_CHIP"
            end

            if a1 == "UI_COMPONENT_TYPE_DUAL_ACTION_CHIP" then
                return "UI_COMPONENT_TYPE_DUAL_ACTION_CHIP"
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_TEXT" then
                return "UI_COMPONENT_TYPE_EXPANDABLE_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_ASSOCIATED_ITEMS_ROW" then
                return "UI_COMPONENT_TYPE_ASSOCIATED_ITEMS_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_OVERFLOW_MENU" then
                return "UI_COMPONENT_TYPE_OVERFLOW_MENU"
            end

            if a1 == "UI_COMPONENT_TYPE_DETAILS_PAGE_IMAGE_HEADER" then
                return "UI_COMPONENT_TYPE_DETAILS_PAGE_IMAGE_HEADER"
            end

            if a1 == "UI_COMPONENT_TYPE_CARD" then
                return "UI_COMPONENT_TYPE_CARD"
            end

            if a1 == "UI_COMPONENT_TYPE_TABS" then
                return "UI_COMPONENT_TYPE_TABS"
            end

            if a1 == "UI_COMPONENT_TYPE_ACTION_BAR" then
                return "UI_COMPONENT_TYPE_ACTION_BAR"
            end

            if a1 == "UI_COMPONENT_TYPE_ICON" then
                return "UI_COMPONENT_TYPE_ICON"
            end

            if a1 == "UI_COMPONENT_TYPE_CIRCLE_ICON" then
                return "UI_COMPONENT_TYPE_CIRCLE_ICON"
            end

            if a1 == "UI_COMPONENT_TYPE_CONTENT_RATING_LABEL" then
                return "UI_COMPONENT_TYPE_CONTENT_RATING_LABEL"
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_BUTTON_CONTEXTUAL_MESSAGE" then
                return "UI_COMPONENT_TYPE_PLAY_BUTTON_CONTEXTUAL_MESSAGE"
            end

            if a1 == "UI_COMPONENT_TYPE_MEDIA_GALLERY" then
                return "UI_COMPONENT_TYPE_MEDIA_GALLERY"
            end

            if a1 == "UI_COMPONENT_TYPE_CONTENT_ROW" then
                return "UI_COMPONENT_TYPE_CONTENT_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_LINK_TEXT" then
                return "UI_COMPONENT_TYPE_LINK_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_COACHMARK" then
                return "UI_COMPONENT_TYPE_COACHMARK"
            end

            if a1 == "UI_COMPONENT_TYPE_BADGE" then
                return "UI_COMPONENT_TYPE_BADGE"
            end

            if a1 == "UI_COMPONENT_TYPE_SUBSCRIPTION_CELL" then
                return "UI_COMPONENT_TYPE_SUBSCRIPTION_CELL"
            end

            if a1 == "UI_COMPONENT_TYPE_SHEET_FULL_BLEED" then
                return "UI_COMPONENT_TYPE_SHEET_FULL_BLEED"
            end

            if a1 == "UI_COMPONENT_TYPE_SYSTEM_BANNER" then
                return "UI_COMPONENT_TYPE_SYSTEM_BANNER"
            end

            if a1 == "UI_COMPONENT_TYPE_PLAY_WITH_REWARD" then
                return "UI_COMPONENT_TYPE_PLAY_WITH_REWARD"
            end

            if a1 == "UI_COMPONENT_TYPE_ICON_BUTTON" then
                return "UI_COMPONENT_TYPE_ICON_BUTTON"
            end

            if a1 == "UI_COMPONENT_TYPE_AGE_CHECK_UPSELL_ROW" then
                return "UI_COMPONENT_TYPE_AGE_CHECK_UPSELL_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_PAGE_HEADER" then
                return "UI_COMPONENT_TYPE_PAGE_HEADER"
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR_GROUP" then
                return "UI_COMPONENT_TYPE_AVATAR_GROUP"
            end

            if a1 == "UI_COMPONENT_TYPE_TOOLTIP" then
                return "UI_COMPONENT_TYPE_TOOLTIP"
            end

            if a1 == "UI_COMPONENT_TYPE_AI_OVERVIEW" then
                return "UI_COMPONENT_TYPE_AI_OVERVIEW"
            end

            if a1 == "UI_COMPONENT_TYPE_SKELETON" then
                return "UI_COMPONENT_TYPE_SKELETON"
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER" then
                return "UI_COMPONENT_TYPE_PLACEHOLDER"
            end

            if a1 == "UI_COMPONENT_TYPE_PLACEHOLDER_WRAPPER" then
                return "UI_COMPONENT_TYPE_PLACEHOLDER_WRAPPER"
            end

            if a1 == "UI_COMPONENT_TYPE_REVEAL_TEXT" then
                return "UI_COMPONENT_TYPE_REVEAL_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_SHIMMER_TEXT" then
                return "UI_COMPONENT_TYPE_SHIMMER_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_APP_DOWNLOAD_BUTTON" then
                return "UI_COMPONENT_TYPE_APP_DOWNLOAD_BUTTON"
            end

            if a1 == "UI_COMPONENT_TYPE_LOGO" then
                return "UI_COMPONENT_TYPE_LOGO"
            end

            if a1 == "UI_COMPONENT_TYPE_FEEDBACK_BANNER" then
                return "UI_COMPONENT_TYPE_FEEDBACK_BANNER"
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_SORT_DROP_DOWN" then
                return "UI_COMPONENT_TYPE_GAME_SORT_DROP_DOWN"
            end

            if a1 == "UI_COMPONENT_TYPE_LAYERED_CONTAINER" then
                return "UI_COMPONENT_TYPE_LAYERED_CONTAINER"
            end

            if a1 == "UI_COMPONENT_TYPE_BACKGROUND_BLUR" then
                return "UI_COMPONENT_TYPE_BACKGROUND_BLUR"
            end

            if a1 == "UI_COMPONENT_TYPE_VIRTUAL_GAME_ITEM_TEXT" then
                return "UI_COMPONENT_TYPE_VIRTUAL_GAME_ITEM_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_VIDEO_PLAYER" then
                return "UI_COMPONENT_TYPE_VIDEO_PLAYER"
            end

            if a1 == "UI_COMPONENT_TYPE_VERTICAL_LIST_WITH_IMPRESSIONS" then
                return "UI_COMPONENT_TYPE_VERTICAL_LIST_WITH_IMPRESSIONS"
            end

            if a1 == "UI_COMPONENT_TYPE_REVEAL_ROWS_BUTTON_WITH_DIVIDER" then
                return "UI_COMPONENT_TYPE_REVEAL_ROWS_BUTTON_WITH_DIVIDER"
            end

            if a1 == "UI_COMPONENT_TYPE_HERO_UNIT_BOTTOM_ROW" then
                return "UI_COMPONENT_TYPE_HERO_UNIT_BOTTOM_ROW"
            end

            if a1 == "UI_COMPONENT_TYPE_HOME_USER_INFO_WIDGET" then
                return "UI_COMPONENT_TYPE_HOME_USER_INFO_WIDGET"
            end

            if a1 == "UI_COMPONENT_TYPE_GAME_TILE_HIDDEN_STATE" then
                return "UI_COMPONENT_TYPE_GAME_TILE_HIDDEN_STATE"
            end

            if a1 == "UI_COMPONENT_TYPE_PLUS_EARLY_ACCESS_UPSELL" then
                return "UI_COMPONENT_TYPE_PLUS_EARLY_ACCESS_UPSELL"
            end

            if a1 == "UI_COMPONENT_TYPE_TOGGLE" then
                return "UI_COMPONENT_TYPE_TOGGLE"
            end

            if a1 == "UI_COMPONENT_TYPE_LIST_ROOT" then
                return "UI_COMPONENT_TYPE_LIST_ROOT"
            end

            if a1 == "UI_COMPONENT_TYPE_LIST_ITEM" then
                return "UI_COMPONENT_TYPE_LIST_ITEM"
            end

            if a1 == "UI_COMPONENT_TYPE_MARKDOWN_TEXT" then
                return "UI_COMPONENT_TYPE_MARKDOWN_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_SIGN_UP_FORM" then
                return "UI_COMPONENT_TYPE_SIGN_UP_FORM"
            end

            if a1 == "UI_COMPONENT_TYPE_BANNER_CONTEXT" then
                return "UI_COMPONENT_TYPE_BANNER_CONTEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_VIEWPORT_VISIBILITY" then
                return "UI_COMPONENT_TYPE_VIEWPORT_VISIBILITY"
            end

            if a1 == "UI_COMPONENT_TYPE_PROGRESS" then
                return "UI_COMPONENT_TYPE_PROGRESS"
            end

            if a1 == "UI_COMPONENT_TYPE_LINE_LIMITED_TEXT" then
                return "UI_COMPONENT_TYPE_LINE_LIMITED_TEXT"
            end

            if a1 == "UI_COMPONENT_TYPE_CUSTOM_FORM" then
                return "UI_COMPONENT_TYPE_CUSTOM_FORM"
            end

            if a1 == "UI_COMPONENT_TYPE_ACCORDION" then
                return "UI_COMPONENT_TYPE_ACCORDION"
            end

            if a1 == "UI_COMPONENT_TYPE_ACCORDION_ITEM" then
                return "UI_COMPONENT_TYPE_ACCORDION_ITEM"
            end

            if a1 == "UI_COMPONENT_TYPE_CONFIG_DRIVEN_FORM" then
                return "UI_COMPONENT_TYPE_CONFIG_DRIVEN_FORM"
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ROOT" then
                return "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ROOT"
            end

            if a1 == "UI_COMPONENT_TYPE_SEARCH_AUTOCOMPLETE_SUGGESTION" then
                return "UI_COMPONENT_TYPE_SEARCH_AUTOCOMPLETE_SUGGESTION"
            end

            if a1 == "UI_COMPONENT_TYPE_REACTIONS" then
                return "UI_COMPONENT_TYPE_REACTIONS"
            end

            if a1 == "UI_COMPONENT_TYPE_BANNER" then
                return "UI_COMPONENT_TYPE_BANNER"
            end

            if a1 == "UI_COMPONENT_TYPE_SHEET" then
                return "UI_COMPONENT_TYPE_SHEET"
            end

            if a1 == "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ITEM" then
                return "UI_COMPONENT_TYPE_EXPANDABLE_LIST_ITEM"
            end

            if a1 == "UI_COMPONENT_TYPE_STATUS_BADGE" then
                return "UI_COMPONENT_TYPE_STATUS_BADGE"
            end

            if a1 == "UI_COMPONENT_TYPE_MURAL_SECTION" then
                return "UI_COMPONENT_TYPE_MURAL_SECTION"
            end

            if a1 == "UI_COMPONENT_TYPE_STATUS_INDICATOR" then
                return "UI_COMPONENT_TYPE_STATUS_INDICATOR"
            end

            if a1 == "UI_COMPONENT_TYPE_RATING" then
                return "UI_COMPONENT_TYPE_RATING"
            end

            if a1 == "UI_COMPONENT_TYPE_FLOATING_BANNER" then
                return "UI_COMPONENT_TYPE_FLOATING_BANNER"
            end

            if a1 == "UI_COMPONENT_TYPE_DROPDOWN_CHIP" then
                return "UI_COMPONENT_TYPE_DROPDOWN_CHIP"
            end

            if a1 == "UI_COMPONENT_TYPE_FULL_BLEED_HERO" then
                return "UI_COMPONENT_TYPE_FULL_BLEED_HERO"
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR_ICON" then
                return "UI_COMPONENT_TYPE_AVATAR_ICON"
            end

            if a1 == "UI_COMPONENT_TYPE_LOADING" then
                return "UI_COMPONENT_TYPE_LOADING"
            end

            if a1 == "UI_COMPONENT_TYPE_AVATAR" then
                return "UI_COMPONENT_TYPE_AVATAR"
            end

            if a1 == "UI_COMPONENT_TYPE_CHECKBOX" then
                return "UI_COMPONENT_TYPE_CHECKBOX"
            end

            if a1 == "UI_COMPONENT_TYPE_FOCUS_NAV_ACTIONS" then
                return "UI_COMPONENT_TYPE_FOCUS_NAV_ACTIONS"
            end

            if a1 == "UI_COMPONENT_TYPE_FRAGMENT" then
                return "UI_COMPONENT_TYPE_FRAGMENT"
            end

            if a1 == "UI_COMPONENT_TYPE_EXPERIMENTAL" then
                return "UI_COMPONENT_TYPE_EXPERIMENTAL"
            end

            if a1 == "UI_COMPONENT_TYPE_VERTICAL_FEED" then
                return "UI_COMPONENT_TYPE_VERTICAL_FEED"
            end

            if a1 == "UI_COMPONENT_TYPE_SNAPPING_FEED" then
                return "UI_COMPONENT_TYPE_SNAPPING_FEED"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_VIRTUALIZED_FEED" then
                return "UI_COMPONENT_TYPE_CATALOG_VIRTUALIZED_FEED"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_GROUP" then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_GROUP"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_CAROUSEL" then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_CATEGORY_MENU" then
                return "UI_COMPONENT_TYPE_CATALOG_CATEGORY_MENU"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_HERO_UNIT" then
                return "UI_COMPONENT_TYPE_CATALOG_HERO_UNIT"
            end

            if a1 == "UI_COMPONENT_TYPE_MARKETPLACE_FAVORITES_CATEGORY_MENU" then
                return "UI_COMPONENT_TYPE_MARKETPLACE_FAVORITES_CATEGORY_MENU"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_GRID" then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_GRID"
            end

            if a1 == "UI_COMPONENT_TYPE_ITEM_MEDIA_HEADER" then
                return "UI_COMPONENT_TYPE_ITEM_MEDIA_HEADER"
            end

            if a1 == "UI_COMPONENT_TYPE_CATALOG_ITEM_CARD" then
                return "UI_COMPONENT_TYPE_CATALOG_ITEM_CARD"
            end

            if a1 == "UI_COMPONENT_TYPE_FILTER_PILLS_CAROUSEL" then
                return "UI_COMPONENT_TYPE_FILTER_PILLS_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_PILL_TABS_CAROUSEL" then
                return "UI_COMPONENT_TYPE_PILL_TABS_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_USER_LIST" then
                return "UI_COMPONENT_TYPE_USER_LIST"
            end

            if a1 == "UI_COMPONENT_TYPE_FRIEND_REQUEST_BUTTON" then
                return "UI_COMPONENT_TYPE_FRIEND_REQUEST_BUTTON"
            end

            if a1 == "UI_COMPONENT_TYPE_FRIEND_CAROUSEL" then
                return "UI_COMPONENT_TYPE_FRIEND_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_PYMK_CAROUSEL" then
                return "UI_COMPONENT_TYPE_PYMK_CAROUSEL"
            end

            if a1 == "UI_COMPONENT_TYPE_FRIENDS_OWNED_CHIP" then
                return "UI_COMPONENT_TYPE_FRIENDS_OWNED_CHIP"
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_FORUM_POST_PREVIEW" then
                return "UI_COMPONENT_TYPE_GROUP_FORUM_POST_PREVIEW"
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_SIDEBAR" then
                return "UI_COMPONENT_TYPE_GROUP_SIDEBAR"
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_SECTION" then
                return "UI_COMPONENT_TYPE_GROUP_SECTION"
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_HEADER" then
                return "UI_COMPONENT_TYPE_GROUP_HEADER"
            end

            if a1 == "UI_COMPONENT_TYPE_GROUP_MEMBERS_LIST" then
                return "UI_COMPONENT_TYPE_GROUP_MEMBERS_LIST"
            end

            if a1 == "UI_COMPONENT_TYPE_PARENTAL_CONTROLS_BAR_CHART" then
                return "UI_COMPONENT_TYPE_PARENTAL_CONTROLS_BAR_CHART"
            end

            if a1 == "UI_COMPONENT_TYPE_MOCK_COMPONENT" then
                return "UI_COMPONENT_TYPE_MOCK_COMPONENT"
            end

            return nil
        end,
    },
}

return {UiComponentType = v1.UiComponentType}