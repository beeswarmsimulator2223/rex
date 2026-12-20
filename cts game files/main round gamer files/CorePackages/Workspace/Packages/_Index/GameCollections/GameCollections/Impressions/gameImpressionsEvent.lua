-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.gameImpressionsEvent
-- Decompile time: 13.32 ms

local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameCollections").Parent
local Cryo = require(Parent.Cryo)
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local t = require(Parent.t)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ContentType = require(Parent.UnifiedLogging).ContentType
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppGameImpressionsMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGameImpressionsMobileAdsId
local FFlagTraversalHistoryDiscoveryTelemetry = require(Parent.SharedFlags).FFlagTraversalHistoryDiscoveryTelemetry
local FFlagLuaAppMigrateGameEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateGameEventsTelemetryService
local FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local v1 = game:DefineFastInt("LuaAppGameImpressionsEventThrottlingHundredthsPercent", 10000)
local v2 = game:DefineFastInt("LuaAppGameImpressionsShadowThrottlingHundredthsPercent", 10000)
local FFlagLuaAppGameImpressionsAddUnifiedFields = require(Parent.SharedFlags).FFlagLuaAppGameImpressionsAddUnifiedFields
local FFlagLuaAppSduiLandingPageEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiLandingPageEnabled
local FFlagLuaAppSduiFullTakeoverEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiFullTakeoverEnabled
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local FFlagBuildInspirationTab = require(Parent.SharedFlags).FFlagBuildInspirationTab
local FFlagLuaAppAddAnalyticsDataToSeeAllImpressions = require(Parent.SharedFlags).FFlagLuaAppAddAnalyticsDataToSeeAllImpressions
local FFlagSduiSearchResultsPageEnabled = require(Parent.SharedFlags).FFlagSduiSearchResultsPageEnabled
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FFlagLuaAppDiscoveryMomentVideoTelemetry = require(Parent.SharedFlags).FFlagLuaAppDiscoveryMomentVideoTelemetry
local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary
local u114 = nil

if FFlagLuaAppMigrateGameEventsTelemetryService then
    u114 = {
        eventName = "gameImpressions",
        description = "Fires when game tiles become visible to the user",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 2, 4},
    }
end

local u125 = nil

if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
    u125 = {
        eventName = "gameImpressionsShadow",
        description = "Shadow traffic for gameImpressions event recovery percentage",
        backends = {"EventIngest"},
        throttlingPercentage = v2,
        lastUpdated = {26, 3, 4},
    }
end

local v3 = t.strictInterface({
    absPositions = t.string,
    topicDataPositions = t.string,
    rootPlaceIds = t.string,
    universeIds = t.string,
    gameSetTypeId = t.string,
    sortPos = t.number,
    locale = t.string,
    thumbnailAssetIds = t.optional(t.string),
    thumbnailListIds = t.optional(t.string),
    videoThumbnailAssetIds = t.optional(t.string),
    videoIsMoment_arr = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else t.optional(t.string),
    componentType = t.optional(t.string),
    gameSetTargetId = t.optional(t.number),
    pageId = t.optional(t.string),
    adFlags = t.optional(t.string),
    adIds = t.optional(t.string),
    rows = t.optional(t.string),
    rowsOnPage = t.optional(t.string),
    positionsInRows = t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    appliedFilters = t.optional(t.string),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    footerTextLiterals = t.optional(t.string),
    footerLocalizationKeys = t.optional(t.string),
    loadSource = t.optional(t.string),
    tileTypes = t.optional(t.string),
    sortSubId = t.optional(t.string),
    analyticsData = t.optional(t.table),
    contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local u363 = t.strictInterface({
    absPositions = t.string,
    topicDataPositions = t.string,
    rootPlaceIds = t.string,
    universeIds = t.string,
    gameSetTypeId = t.string,
    locale = t.string,
    seeAllFlag = t.number,
    gameSetTargetId = t.optional(t.number),
    pageId = t.optional(t.string),
    adFlags = t.optional(t.string),
    adIds = t.optional(t.string),
    thumbnailAssetIds = t.optional(t.string),
    thumbnailListIds = t.optional(t.string),
    videoThumbnailAssetIds = t.optional(t.string),
    videoIsMoment_arr = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    appliedFilters = t.optional(t.string),
    footerTextLiterals = t.optional(t.string),
    footerLocalizationKeys = t.optional(t.string),
    tileTypes = t.optional(t.string),
    analyticsData = if not FFlagLuaAppAddAnalyticsDataToSeeAllImpressions then nil else t.optional(t.table),
    contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local v4 = t.strictInterface({
    absPositions = t.string,
    topicDataPositions = t.string,
    rootPlaceIds = t.string,
    universeIds = t.string,
    searchUuid = t.string,
    emphasisFlag = t.number,
    seeAllFlag = t.number,
    sortPos = t.optional(t.number),
    gameSetTypeId = t.optional(t.string),
    locale = t.optional(t.string),
    adFlags = t.optional(t.string),
    adIds = t.optional(t.string),
    rows = t.optional(t.string),
    rowsOnPage = t.optional(t.string),
    positionsInRows = t.optional(t.string),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    thumbnailAssetIds = t.optional(t.string),
    thumbnailListIds = t.optional(t.string),
    videoThumbnailAssetIds = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else t.optional(t.string),
    videoIsMoment_arr = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else t.optional(t.string),
    footerTextLiterals = t.optional(t.string),
    footerLocalizationKeys = t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    componentType = t.optional(t.string),
    tileTypes = t.optional(t.string),
    analyticsData = if not FFlagSduiSearchResultsPageEnabled then nil else t.optional(t.table),
    contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local v5 = t.strictInterface({
    absPositions = t.string,
    topicDataPositions = t.string,
    rootPlaceIds = t.string,
    universeIds = t.string,
    refId = t.string,
    adFlags = t.optional(t.string),
    adIds = t.optional(t.string),
    locale = t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    tileTypes = t.optional(t.string),
    contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local v6 = t.strictInterface({
    absPositions = t.string,
    topicDataPositions = t.string,
    rootPlaceIds = t.string,
    universeIds = t.string,
    sortPos = t.number,
    gameSetTypeId = t.optional(t.string),
    locale = t.optional(t.string),
    thumbnailAssetIds = t.optional(t.string),
    videoThumbnailAssetIds = t.optional(t.string),
    videoIsMoment_arr = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else t.optional(t.string),
    componentType = t.optional(t.string),
    rowsOnPage = t.optional(t.string),
    positionsInRows = t.optional(t.string),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    gameSetTargetId = t.optional(t.number),
    adFlags = t.optional(t.string),
    adIds = t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    thumbnailListIds = t.optional(t.string),
    tileTypes = t.optional(t.string),
    contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local v7 = if not FFlagTraversalHistoryDiscoveryTelemetry then
    nil
else
    t.strictInterface({
        absPositions = t.string,
        positionsInRows = t.optional(t.string),
        rootPlaceIds = t.string,
        rows = t.string,
        rowsOnPage = t.string,
        topicDataPositions = t.string,
        universeIds = t.string,
        locale = t.optional(t.string),
        tileBadgeContexts = t.optional(t.string),
        contentType = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
        interactionUuid = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.string),
        hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
    })
local v8 = t.strictInterface({
    universeIds = t.string,
    rootPlaceIds = t.string,
    absPositions = t.string,
    topicDataPositions = t.string,
    locale = t.string,
    gameSetTypeId = t.string,
    sortPos = t.number,
    tileTypes = t.optional(t.string),
    tileBadgeContexts = t.optional(t.string),
    componentType = t.optional(t.string),
    rows = t.optional(t.string),
    rowsOnPage = t.optional(t.string),
    positionsInRows = t.optional(t.string),
    analyticsData = t.optional(t.table),
    mobileAdvertisingId = if not FFlagLuaAppGameImpressionsMobileAdsId then nil else t.optional(t.string),
    hasSponsoredContent = if not FFlagLuaAppGameImpressionsAddUnifiedFields then nil else t.optional(t.boolean),
})
local u831 = {[AppPage.Home] = v3, [AppPage.Games] = v3}
local v9 = if not FFlagAppIaHomeCampaignSubTab then nil else v3
u831[AppPage.Campaign] = v9
v9 = if not FFlagLuaAppSduiLandingPageEnabled then nil else v3
u831[AppPage.SduiLandingPage] = v9
v9 = if not FFlagLuaAppSduiFullTakeoverEnabled then nil else v3
u831[AppPage.SduiFullTakeover] = v9
v9 = if not FFlagUserLibrary then nil else v8
u831[AppPage.UserLibrary] = v9
v9 = if not FFlagUserLibrary then nil else v8
u831[AppPage.UserLibraryCollection] = v9
v9 = if not FFlagBuildInspirationTab then nil else v3
u831[AppPage.Build] = v9
u831[AppPage.SearchPage] = v4
u831[AppPage.SearchLandingPage] = v6
u831.recommended = v5
u831.Deeplink = u363
u831.InExpHistoryPage = v7

return function(a1, a2, a3)
    -- Line: 272
    -- upvalues: AppPage (val), u363 (val), FFlagAppIaHomeCampaignSubTab (val), u831 (val)
    -- upvalues: DiscoveryEventErrorLogger (val), FFlagLuaAppGameImpressionsAddUnifiedFields (val), Cryo (val)
    -- upvalues: HttpService (val), ContentType (val), FFlagLuaAppMigrateGameEventsTelemetryService (val)
    -- upvalues: TelemetryService (val), u114 (ref), getPlatformTarget (val)
    -- upvalues: FFlagLuaAppGameEventsTelemetryServiceShadowTraffic (val), u125 (ref)
    local v1 = if not a3.seeAllFlag then
        if not FFlagAppIaHomeCampaignSubTab then
            u831[a2]
        else
            if not a3.seeAllFlag then
                u831[a2]
            else
                if a2 ~= AppPage.Campaign then u831[a2] else u363
    else
        if a2 == AppPage.Home then
            u363
        else
            if a2 ~= AppPage.Games then
                if not FFlagAppIaHomeCampaignSubTab then
                    u831[a2]
                else
                    if not a3.seeAllFlag then
                        u831[a2]
                    else
                        if a2 ~= AppPage.Campaign then u831[a2] else u363
            else
                u363

    if not v1 then
        DiscoveryEventErrorLogger.reportError(
            "GameImpressionsEventMissingInterface",
            ("Missing interface for eventContext %* to type check gameImpressions event parameters"):format(a2),
            {eventContext = a2}
        )
    else
        local v2, v3 = v1(a3)

        if not v2 then
            DiscoveryEventErrorLogger.reportError("GameImpressionsEventInvalidInterface", v3)
        end
    end

    local v4 = if not FFlagLuaAppGameImpressionsAddUnifiedFields then
        a3
    else
        Cryo.Dictionary.join(
            {
                interactionUuid = HttpService:GenerateGUID(false),
                contentType = ContentType.Game,
            },
            a3
        )

    if v4.analyticsData then
        v4 = Cryo.Dictionary.join(
            v4.analyticsData,
            v4,
            {analyticsData = Cryo.None}
        )
    end

    if not FFlagLuaAppMigrateGameEventsTelemetryService then
        a1:sendEventDeferred(a2, "gameImpressions", v4)
    else
        TelemetryService:LogEvent(
            u114,
            {
                eventContext = a2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v4,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end

    if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
        TelemetryService:LogEvent(
            u125,
            {
                eventContext = a2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v4,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end
end