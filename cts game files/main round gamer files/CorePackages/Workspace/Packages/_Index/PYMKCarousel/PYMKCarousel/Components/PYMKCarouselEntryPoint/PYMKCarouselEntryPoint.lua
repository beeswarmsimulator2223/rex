-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKCarouselEntryPoint.PYMKCarouselEntryPoint
-- Decompile time: 3.78 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Parent = PYMKCarousel.Parent
local dependencies = require(PYMKCarousel.dependencies)
local React = dependencies.React
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SharedFlags = require(Parent.SharedFlags)
local useSelector = dependencies.Hooks.useSelector
local useLocalUserId = RobloxAppHooks.useLocalUserId
local setupFireEvent = require(PYMKCarousel.Analytics).setupFireEvent
local getSessionIdByKey = dependencies.RoduxAnalytics.Selectors.getSessionIdByKey
local RECOMMENDATION_SESSION_ID_KEY = require(PYMKCarousel.Common.Constants).RECOMMENDATION_SESSION_ID_KEY
local HomepagePYMKCarouselSourceName = require(PYMKCarousel.Common.Constants).HomepagePYMKCarouselSourceName
local PYMKCollectionCarousel = require(PYMKCarousel.Components.PYMKCollectionCarousel)

require(PYMKCarousel.Analytics.AnalyticsTypes)
require(PYMKCarousel.Common.DirectRecommendationTypes)

local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = SharedFlags.FFlagProfilePlatformSeededPymk
local FFlagPYMKCarouselSettingsMenuEnabled = require(PYMKCarousel.Flags.FFlagPYMKCarouselSettingsMenuEnabled)

return function(a1)
    -- Line: 65
    -- upvalues: useLocalUserId (val), FFlagLuaAppEnableSduiHomePage (val), FFlagPymkCarouselExtendProps (val)
    -- upvalues: useSelector (val), getSessionIdByKey (val), RECOMMENDATION_SESSION_ID_KEY (val), React (val)
    -- upvalues: setupFireEvent (val), HomepagePYMKCarouselSourceName (val), PYMKCollectionCarousel (val)
    -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (val), FFlagProfilePlatformSeededPymk (val)
    -- upvalues: FFlagPYMKCarouselSettingsMenuEnabled (val)
    -- types: a1: table
    local recommendationSessionId
    local u2 = useLocalUserId()

    if FFlagLuaAppEnableSduiHomePage then
        recommendationSessionId = a1.recommendationSessionId
    elseif not FFlagPymkCarouselExtendProps then
        recommendationSessionId = useSelector(function(a1)
            -- Line: 79
            -- upvalues: getSessionIdByKey (upval), RECOMMENDATION_SESSION_ID_KEY (upval)
            return getSessionIdByKey(a1)(RECOMMENDATION_SESSION_ID_KEY)
        end)
    else
        recommendationSessionId = useSelector(function(a1)
            -- Line: 72
            -- upvalues: getSessionIdByKey (upval), RECOMMENDATION_SESSION_ID_KEY (upval)
            return getSessionIdByKey(a1)(RECOMMENDATION_SESSION_ID_KEY)
        end)

        if a1.recommendations then
            recommendationSessionId = a1.recommendationSessionId
        end
    end

    local useMemo = React.useMemo
    local v1 = {}
    local v2 = recommendationSessionId
    local sortAnalyticsData = a1.sortAnalyticsData
    local analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface
    v1[1] = u2
    v1[2] = v2
    v1[3] = sortAnalyticsData
    v1[4] = analyticsSurface
    local v3 = useMemo(
        function()
            -- Line: 85
            -- upvalues: setupFireEvent (upval), u2 (val), recommendationSessionId (ref), a1 (val)
            -- upvalues: FFlagPymkCarouselExtendProps (upval), HomepagePYMKCarouselSourceName (upval)
            return setupFireEvent({
                infoForAllEvents = {
                    rowNumber = 1,
                    uid = u2,
                    recommendationSessionId = recommendationSessionId,
                    sortIndex = a1.sortAnalyticsData.sortIndex,
                    sortId = a1.sortAnalyticsData.sortId,
                    appPage = a1.sortAnalyticsData.appPage,
                    feedRowNumber = a1.sortAnalyticsData.startRow,
                    source = if not FFlagPymkCarouselExtendProps then
                        nil
                    else
                        if not a1.analyticsSurface then
                            HomepagePYMKCarouselSourceName
                        else
                            a1.analyticsSurface.source,
                },
                analytics = {Diag = a1.diagService, EventStream = a1.eventIngestService},
                context = if not FFlagPymkCarouselExtendProps then
                    nil
                else
                    if not a1.analyticsSurface then nil else a1.analyticsSurface.context,
            })
        end,
        v1
    )

    if not u2 then
        return nil
    end

    if not recommendationSessionId and not a1.findFriendsTileEnabled then
        return nil
    end

    local createElement = React.createElement
    local v4 = {
        findFriendsTileEnabled = a1.findFriendsTileEnabled,
        seeAllTileEnabled = a1.seeAllTileEnabled,
        recommendationSessionId = recommendationSessionId,
        carouselTitle = a1.carouselTitle,
        sideMargin = a1.sideMargin,
        openProfilePeekView = a1.openProfilePeekView,
        showToast = a1.showToast,
        goToAddFriendsPage = a1.goToAddFriendsPage,
        shouldShowContactImporterBadge = a1.shouldShowContactImporterBadge,
        pageContext = a1.pageContext,
        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
        fireAnalyticsEvent = v3,
        appCompositionEnabled = a1.appCompositionEnabled,
    }
    v4.sortAnalyticsData = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
        nil
    else
        a1.sortAnalyticsData
    v4.recommendations = if FFlagPymkCarouselExtendProps then
        a1.recommendations
    else
        if not FFlagLuaAppEnableSduiHomePage then nil else a1.recommendations
    v4.onRecommendationsShown = if not FFlagPymkCarouselExtendProps then nil else a1.onRecommendationsShown
    v4.analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface
    v4.seedUserDisplayName = if not FFlagProfilePlatformSeededPymk then nil else a1.seedUserDisplayName
    v4.personalizationSettingsSurfaceKey = if not FFlagPYMKCarouselSettingsMenuEnabled then
        nil
    else
        a1.personalizationSettingsSurfaceKey

    return (createElement(PYMKCollectionCarousel, v4))
end