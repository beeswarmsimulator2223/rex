-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKCollectionCarousel
-- Decompile time: 22.74 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local useSelector = dependencies.Hooks.useSelector
local RecommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType
local Parent = PYMKCarousel.Parent
local React = require(Parent.React)
local SocialStopwatch = require(Parent.SocialStopwatch)
local tutils = require(Parent.tutils)
local useCollectionImpressionsSignal = require(Parent.CollectionViews).useCollectionImpressionsSignal
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local useThrottledCallback = require(Parent.RoactUtils).Hooks.useThrottledCallback
local Dash = require(Parent.Dash)
local Impressions = require(Parent.Impressions)
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local Analytics = require(PYMKCarousel.Analytics)
local BtnValues = Analytics.BtnValues
local EventNames = Analytics.EventNames
local useUserSeenEvent = Analytics.useUserSeenEvent
local useUserSeenCollectionEvent = Analytics.useUserSeenCollectionEvent

require(PYMKCarousel.Analytics.AnalyticsTypes)

local UserList = require(Parent.UserList)
local HorizontalUserList = UserList.HorizontalUserList.HorizontalUserList
local ContactsContext = UserList.ContactsContext
local usePYMKCarouselItemList = require(PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselItemList)
local getPYMKSortedRecommendationIds = require(PYMKCarousel.installReducer.Selectors.getPYMKSortedRecommendationIds)
local useCallbackWhenVisible = require(PYMKCarousel.Components.useCallbackWhenVisible)
local usePYMKCarouselUserEntitiesList = require(PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselUserEntitiesList)
local useContactsContext = require(PYMKCarousel.Components.PYMKCarouselComponent.useContactsContext)
local PYMKUser = require(PYMKCarousel.Components.PYMKUser)

require(PYMKCarousel.Common.DirectRecommendationTypes)

local FFlagLuaAppUseFrameBoundsImpressions = require(Parent.SharedFlags).FFlagLuaAppUseFrameBoundsImpressions
local FFlagPYMKCarouselStableSelectors = require(PYMKCarousel.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagLuaAppPYMKSendUserSeenCollection = require(Parent.SharedFlags).FFlagLuaAppPYMKSendUserSeenCollection
local FFlagLuaAppUserSeenCollectionUnifiedFields = require(Parent.SharedFlags).FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local HttpService = if not FFlagPymkCarouselExtendProps then nil else game:GetService("HttpService")
local FFlagPYMKCarouselSettingsMenuEnabled = require(PYMKCarousel.Flags.FFlagPYMKCarouselSettingsMenuEnabled)

require(Parent.Foundation)

local SocialCommon = require(Parent.SocialCommon)
local useGetPersonalizationSettingItem = SocialCommon.Hooks.useGetPersonalizationSettingItem
local SocialPersonalizationSurfaceKeys = SocialCommon.Enums.SocialPersonalizationSurfaceKeys
local u149 = 0
local Home_PeopleYouMayKnow = SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow

local function openPersonalizationSettings(a1) -- Line: 111; upvalues: Parent (val); types: a1: string
    local AccountSettingsEntryPoints = require(Parent.AccountSettingsEntryPoints)
    AccountSettingsEntryPoints.openAccountSettings(
        AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
        {surfaceKey = a1}
    )
end

local u152 = {}
u152[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SeeAll
local u161 = game:DefineFastInt("HomePagePYMKPresenceFetchThrottleInterval", 60)

local function buildDirectRecommendationOverrides(a1)
    -- Line: 126
    -- upvalues: RecommendationContextType (val)
    -- types: a1: table
    local None, v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        None = RecommendationContextType.fromRawValue(j.contextType)
            or RecommendationContextType.None
        v1 = {
            id = j.id,
            rank = j.rank,
            contextType = None,
            mutualFriendsCount = j.mutualFriendsCount,
            hasIncomingFriendRequest = j.hasIncomingFriendRequest,
            entityDisplayName = j.entityDisplayName,
            thumbnailEntities = j.thumbnailEntities,
            absolutePosition = i,
            recommendationRank = j.rank,
            recommendationContextType = None,
        }

        table.insert(v2, v1)

        v3[j.id] = v1
    end

    return {recommendationIds = v2, recommendationsById = v3}
end

return (React.memo(function(a1)
    -- Line: 155
    -- upvalues: FFlagPYMKCarouselSettingsMenuEnabled (val), useGetPersonalizationSettingItem (val)
    -- upvalues: Home_PeopleYouMayKnow (val), openPersonalizationSettings (val), React (val)
    -- upvalues: FFlagPymkCarouselExtendProps (val), HttpService (val), useCollectionImpressionsSignal (val)
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), buildDirectRecommendationOverrides (val), useSelector (val)
    -- upvalues: getPYMKSortedRecommendationIds (val), FFlagPYMKCarouselStableSelectors (val), tutils (val)
    -- upvalues: usePYMKCarouselItemList (val), FFlagLuaAppPYMKSendUserSeenCollection (val), Dash (val)
    -- upvalues: SocialStopwatch (val), useThrottledCallback (val), u161 (val), useCallbackWhenVisible (val)
    -- upvalues: EventNames (val), u149 (ref), BtnValues (val), useUserSeenEvent (val)
    -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (val), useUserSeenCollectionEvent (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), ReactFocusNavigation (val), u152 (val)
    -- upvalues: usePYMKCarouselUserEntitiesList (val), useContactsContext (val), PYMKUser (val)
    -- upvalues: FFlagProfilePlatformSeededPymk (val), ContactsContext (val), HorizontalUserList (val)
    -- upvalues: FFlagLuaAppUseFrameBoundsImpressions (val), FrameBoundsImpressionsTracker (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    local recommendationIds, u11, u89, v1, v2, v3, v4, v5

    if not FFlagPYMKCarouselSettingsMenuEnabled then
        u11 = nil
    else
        v3 = {}
        local personalizationSettingsSurfaceKey = a1.personalizationSettingsSurfaceKey
            or Home_PeopleYouMayKnow
        v3.surfaceKey = personalizationSettingsSurfaceKey
        v3.openPersonalizationSettings = openPersonalizationSettings
        u11 = useGetPersonalizationSettingItem(v3)
    end

    if not FFlagPYMKCarouselSettingsMenuEnabled then
        v3 = nil
    else
        local v6 = {u11}
        v3 = React.useMemo(
            function() -- Line: 163; upvalues: u11 (val)
                if u11 then
                    return {u11}
                end

                return nil
            end,
            v6
        )
    end

    local u24 = React.useRef(nil)
    local u32 = "PYMKCollectionCarousel"

    if FFlagPymkCarouselExtendProps then
        u32 = React.useMemo(
            function() -- Line: 174; upvalues: HttpService (upval)
                return (("PYMKCollectionCarousel%*"):format((HttpService:GenerateGUID(false))))
            end,
            {}
        )
    end

    local v7, v8 = useCollectionImpressionsSignal(a1.scrollViewPositionChangedSignal)
    local recommendationsById = nil

    if FFlagLuaAppEnableSduiHomePage then
        local useMemo_3 = React.useMemo
        v1 = {a1.recommendations}
        v5 = useMemo_3(
            function() -- Line: 186; upvalues: buildDirectRecommendationOverrides (upval), a1 (val)
                return (buildDirectRecommendationOverrides(
                    a1.recommendations or {}
                ))
            end,
            v1
        )
        recommendationIds = v5.recommendationIds
        recommendationsById = v5.recommendationsById
    elseif not FFlagPymkCarouselExtendProps then
        local deepEqual_2 = if not FFlagPYMKCarouselStableSelectors then
            tutils.shallowEqual
        else
            tutils.deepEqual
        recommendationIds = useSelector(
            function(a1) -- Line: 209; upvalues: getPYMKSortedRecommendationIds (upval)
                return getPYMKSortedRecommendationIds(a1.LocalUserId)(a1)
            end,
            deepEqual_2
        )
    else
        local deepEqual = if not FFlagPYMKCarouselStableSelectors then
            tutils.shallowEqual
        else
            tutils.deepEqual
        recommendationIds = useSelector(
            function(a1) -- Line: 195; upvalues: getPYMKSortedRecommendationIds (upval)
                return getPYMKSortedRecommendationIds(a1.LocalUserId)(a1)
            end,
            deepEqual
        )
        local useMemo_4 = React.useMemo
        v1 = {a1.recommendations}
        v5 = useMemo_4(
            function() -- Line: 200; upvalues: buildDirectRecommendationOverrides (upval), a1 (val)
                return (buildDirectRecommendationOverrides(
                    a1.recommendations or {}
                ))
            end,
            v1
        )

        if a1.recommendations then
            recommendationIds = v5.recommendationIds
            recommendationsById = v5.recommendationsById
        end
    end

    if not recommendationIds then
        u89 = 0
    else
        u89 = #recommendationIds

        if not u89 then
            u89 = 0
        end
    end

    local recommendationSessionId = a1.recommendationSessionId
    local fireAnalyticsEvent = a1.fireAnalyticsEvent
    local u103 = usePYMKCarouselItemList({
        recommendationIds = recommendationIds,
        recommendationCount = u89,
        findFriendsTileEnabled = a1.findFriendsTileEnabled,
        seeAllTileEnabled = a1.seeAllTileEnabled,
    })
    local u112 = nil

    if FFlagLuaAppPYMKSendUserSeenCollection then
        v2 = {u103}
        u112 = React.useMemo(
            function() -- Line: 227; upvalues: Dash (upval), u103 (val)
                return Dash.filter(
                    u103,
                    function(a1) -- Line: 228
                        return not a1.isButtonTile and not a1.isTooltip
                    end
                )
            end,
            v2
        )
    end

    v2 = {recommendationSessionId}
    React.useLayoutEffect(
        function() -- Line: 234; upvalues: SocialStopwatch (upval)
            SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.PYMKCarouselLoaded)
            return function() -- Line: 236; upvalues: SocialStopwatch (upval)
                if SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.PYMKCarouselLoaded) then
                    SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.PYMKCarouselLoaded)
                end
            end
        end,
        v2
    )

    local v9, u125 = React.useState(os.clock())
    local u129, u130 = React.useState(0)

    useCallbackWhenVisible({
        elementRef = u24,
        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
        callback = useThrottledCallback(
            function() -- Line: 246; upvalues: u130 (val), u129 (val)
                u130(u129 + 1)
            end,
            u161
        ),
    })

    local v10 = {recommendationSessionId, u89}
    React.useEffect(
        function()
            -- Line: 259
            -- upvalues: fireAnalyticsEvent (val), EventNames (upval), u89 (val), u149 (upval), a1 (val), u125 (val)
            fireAnalyticsEvent(
                EventNames.CarouselLoadedWithUsers,
                {
                    recommendationCount = u89,
                    refreshCount = u149,
                    findFriendsTileEnabled = a1.findFriendsTileEnabled,
                }
            )

            u149 = u149 + 1
            u125(os.clock())
        end,
        v10
    )

    if FFlagPymkCarouselExtendProps then
        local u159 = u89 > 0
        local useEffect_2 = React.useEffect
        v4 = {u159, a1.onRecommendationsShown}

        useEffect_2(
            function() -- Line: 276; upvalues: u159 (val), a1 (val)
                if u159 and a1.onRecommendationsShown then
                    a1.onRecommendationsShown()
                end
            end,
            v4
        )
    end

    local useCallback = React.useCallback
    v10 = {a1.goToAddFriendsPage, fireAnalyticsEvent}
    local u178 = useCallback(
        function() -- Line: 283; upvalues: fireAnalyticsEvent (val), EventNames (upval), BtnValues (upval), a1 (val)
            fireAnalyticsEvent(
                EventNames.CarouselGenericTileClicked,
                {btn = BtnValues.SeeAll.rawValue()}
            )

            a1.goToAddFriendsPage(false)
        end,
        v10
    )
    local u181 = useUserSeenEvent(fireAnalyticsEvent)
    local u224 = nil

    if FFlagLuaAppPYMKSendUserSeenCollection then
        u224 = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
            useUserSeenCollectionEvent(fireAnalyticsEvent)
        else
            useUserSeenCollectionEvent(
                fireAnalyticsEvent,
                {
                    collectionId = if not a1.sortAnalyticsData then nil else a1.sortAnalyticsData.sortId,
                    collectionPosition = if not a1.sortAnalyticsData then nil else a1.sortAnalyticsData.sortIndex,
                    feedRowNumber = if not a1.sortAnalyticsData then nil else a1.sortAnalyticsData.startRow,
                    totalNumberOfItems = u89,
                }
            )
    end

    local v11 = {
        u181,
        u103,
        if not FFlagLuaAppPYMKSendUserSeenCollection then nil else u112,
        if not FFlagLuaAppPYMKSendUserSeenCollection then nil else u224,
    }
    v4 = React.useCallback(
        function(a1)
            -- Line: 308
            -- upvalues: FFlagLuaAppPYMKSendUserSeenCollection (upval), u112 (ref), u224 (ref), u103 (val), u181 (val)
            -- types: a1: table
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                if FFlagLuaAppPYMKSendUserSeenCollection then
                    v1 = u112[j]

                    if v1 and v1.id then
                        u224.addTileToCollection(v1.id, j, v1)
                    end
                end

                table.insert(
                    v2,
                    {item = u103[j]}
                )
            end

            if #u181 > 0 then
                u181[1].onViewableItemsChanged({changed = v2})
            end
        end,
        v11
    )
    local v12 = {u178}
    local u291 = ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function() -- Line: 335; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u178 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.SeeAll] = {handler = InputHandlers.onRelease(u178)}

                return v1
            end,
            v12
        ),
        (ReactFocusNavigation.useEventMap(u152))
    )
    local useEffect_3 = React.useEffect
    local v13 = {}
    local current = u24 and u24.current
    v13[1] = u291
    v13[2] = u24
    v13[3] = current

    useEffect_3(
        function() -- Line: 347; upvalues: u291 (val), u24 (val)
            if u291 and u24 then
                u291(u24.current)
            end

            return function() -- Line: 351; upvalues: u291 (upval)
                u291(nil)
            end
        end,
        v13
    )

    local v14 = usePYMKCarouselUserEntitiesList(u103)
    local v15 = useContactsContext(u103, if FFlagPymkCarouselExtendProps then recommendationsById else if not FFlagLuaAppEnableSduiHomePage then nil else recommendationsById)
    v13 = React.useCallback(
        function(a1_2, a2, a3)
            -- Line: 363
            -- upvalues: React (upval), PYMKUser (upval), a1 (val), fireAnalyticsEvent (val), u32 (ref), u129 (val)
            -- upvalues: FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval)
            -- upvalues: recommendationsById (ref), FFlagProfilePlatformSeededPymk (upval)
            local createElement = React.createElement
            local v1 = PYMKUser
            local v2 = {
                createRow = a1_2,
                entity = a2,
                showToast = a1.showToast,
                fireAnalyticsEvent = fireAnalyticsEvent,
                absolutePosition = a3,
                recommendationSessionId = a1.recommendationSessionId,
                openProfilePeekView = a1.openProfilePeekView,
                impressionsTag = u32,
                forceFetchUserPresence = u129,
            }
            v2.recommendation = if FFlagPymkCarouselExtendProps then
                if not recommendationsById then nil else recommendationsById[tostring(a2.id)]
            else
                if not FFlagLuaAppEnableSduiHomePage or not recommendationsById then
                    nil
                else
                    recommendationsById[tostring(a2.id)]
            v2.analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface
            v2.seedUserDisplayName = if not FFlagProfilePlatformSeededPymk then
                nil
            else
                a1.seedUserDisplayName

            return createElement(v1, v2)
        end,
        {
            a1.showToast,
            fireAnalyticsEvent,
            a1.recommendationSessionId,
            a1.openProfilePeekView,
            u129,
            if FFlagPymkCarouselExtendProps then
                recommendationsById
            else
                if not FFlagLuaAppEnableSduiHomePage then nil else recommendationsById,
            if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface,
            if not FFlagProfilePlatformSeededPymk then nil else a1.seedUserDisplayName,
            if not FFlagPymkCarouselExtendProps then nil else u32,
        }
    )

    if #u103 == 0 then
        return nil
    end

    return (React.createElement(
        React.Fragment,
        nil,
        {
            ContactsContextProvider = React.createElement(
                ContactsContext.Provider,
                {value = v15},
                {
                    PYMKCarousel = React.createElement(
                        HorizontalUserList,
                        {
                            entities = v14,
                            renderRow = v13,
                            header = {
                                title = a1.carouselTitle,
                                onTitleActivated = u178,
                                menuItems = if not FFlagPYMKCarouselSettingsMenuEnabled then nil else v3,
                            },
                            collectionCarouselConfigs = {onViewableItemsChanged = v8, onChangeCanvasPosition = v8},
                            listConfigs = {
                                showSubtitle = false,
                                textTruncation = if not FFlagProfilePlatformSeededPymk then
                                    nil
                                else
                                    Enum.TextTruncate.SplitWord,
                            },
                            scrollingFrameRef = u24,
                            appCompositionEnabled = a1.appCompositionEnabled,
                        }
                    ),
                }
            ),
            ScreenSizeImpressionsTracker = React.createElement(
                if not FFlagLuaAppUseFrameBoundsImpressions then ScreenSizeImpressionsTracker else FrameBoundsImpressionsTracker,
                {
                    pageContext = a1.pageContext,
                    parentRef = u24,
                    impressionsTag = u32,
                    scrollViewPositionChangedSignal = v7,
                    sendImpressions = v4,
                    dataUpdatedTimestamp = v9,
                }
            ),
        }
    ))
end))