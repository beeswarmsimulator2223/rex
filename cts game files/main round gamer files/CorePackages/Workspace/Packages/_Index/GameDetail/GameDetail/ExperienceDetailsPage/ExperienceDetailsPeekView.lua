-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsPeekView
-- Decompile time: 17.19 ms

local GameDetail = script:FindFirstAncestor("GameDetail")
local Parent = GameDetail.Parent
local FFlagSduiEdpRenderStarted = require(GameDetail.Flags.FFlagSduiEdpRenderStarted)
local ExperienceDetailsPageUtils = require(script.Parent.ExperienceDetailsPageUtils)
local ExperienceDetailsPageConstants = require(script.Parent.ExperienceDetailsPageConstants)
local ExperienceDetailsPageScopeFields = require(script.Parent.ExperienceDetailsPageScopeFields)
local fetchExperienceDetailsPage = require(script.Parent.fetchExperienceDetailsPage)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local PeekViewTopBar = require(script.Parent.PeekViewTopBar)
local useEdpFunctionallyReadyLogger = require(script.Parent.useEdpFunctionallyReadyLogger)
local createExperienceDetailsPageTimer = require(script.Parent.createExperienceDetailsPageTimer)
local useMotionJitterMetric = require(script.Parent.useMotionJitterMetric)
local ExperienceDetailsFallbackActionBar = require(script.Parent.Fallback.ExperienceDetailsFallbackActionBar)
local ExperienceDetailsFallbackFeed = require(script.Parent.Fallback.ExperienceDetailsFallbackFeed)
local SetTabBarVisible = require(Parent.AppTabBarRodux).Actions.SetTabBarVisible
local gameDetailsPeekViewEvents = require(Parent.DiscoveryAnalytics).Events.gameDetailsPeekViewEvents

require(Parent.Navigation)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeekView = require(Parent.PeekView)
local useTokens = Foundation.Hooks.useTokens
local useNavigation = require(Parent.Navigation).useNavigation
local PeekViewWithTopBar = PeekView.PeekViewWithTopBar
local PeekViewState = PeekView.PeekViewState
local getSafeAreaSize = require(Parent.InputUi).getSafeAreaSize
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local DataHydration = require(Parent.DataHydration)
local useTopBarHeight = require(Parent.RobloxAppHooks).useTopBarHeight
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppSessionService = RoactServiceTags.AppSessionService
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local EDPTTIConstants = (require(Parent.GameDetailTelemetry)).EDPTTIConstants
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local UiStatus = SduiSharedUtilities.UiStatus
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local useUiStatus = SduiSharedUtilities.useUiStatus
local useEntrySurfacing = SduiSharedUtilities.useEntrySurfacing
local FilterPlayWithReward = ExperienceDetailsPageScopeFields.FilterPlayWithReward
local CompositionTags = require(Parent.AppComposition).CompositionTags
local ExperienceDetailsPersistentActionBar = require(script.Parent.ExperienceDetailsPersistentActionBar)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiContainerQueries = SharedFlags.FFlagSduiContainerQueries
local FFlagEDPTTIParityDefinitions = SharedFlags.FFlagEDPTTIParityDefinitions
local FFlagSduiPageEntryUseSharedHooks = SharedFlags.FFlagSduiPageEntryUseSharedHooks
local FFlagEnableMotionJitterMetric = SharedFlags.FFlagEnableMotionJitterMetric
local FFlagSduiEdpPersistentActionBarPlayButton = SharedFlags.FFlagSduiEdpPersistentActionBarPlayButton
local FFlagLuaAppEdpBottomSheetPeekViewEvents = SharedFlags.FFlagLuaAppEdpBottomSheetPeekViewEvents

return React.memo(function(a1)
    -- Line: 81
    -- upvalues: ExperienceDetailsPageUtils (val), getExperienceDetailsPageKey (val), usePageScopeRef (val), React (val)
    -- upvalues: FFlagEDPTTIParityDefinitions (val), createExperienceDetailsPageTimer (val), EDPTTIConstants (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), getSduiClientPageScope (val), FFlagSduiEdpRenderStarted (val)
    -- upvalues: useEdpFunctionallyReadyLogger (val), useTokens (val), useNavigation (val), useRoactService (val)
    -- upvalues: AppEventIngestService (val), AppSessionService (val), useDispatch (val), SetTabBarVisible (val)
    -- upvalues: FilterPlayWithReward (val), useTopBarHeight (val), useScreenSize (val), useDeviceInsets (val)
    -- upvalues: getSafeAreaSize (val), FFlagSduiContainerQueries (val), usePublishContainerWidth (val)
    -- upvalues: useEntrySurfacing (val), ExperienceDetailsPageConstants (val), useSelector (val), PeekViewState (val)
    -- upvalues: FFlagEnableMotionJitterMetric (val), useMotionJitterMetric (val), AppPage (val), SessionType (val)
    -- upvalues: fetchExperienceDetailsPage (val), useUiStatus (val), UiStatus (val), DataHydration (val)
    -- upvalues: gameDetailsPeekViewEvents (val), FFlagLuaAppEdpBottomSheetPeekViewEvents (val)
    -- upvalues: PeekViewWithTopBar (val), PeekViewTopBar (val), SduiPageEntryPoint (val)
    -- upvalues: FFlagSduiPageEntryUseSharedHooks (val), CompositionTags (val), ExperienceDetailsFallbackFeed (val)
    -- upvalues: FFlagSduiEdpPersistentActionBarPlayButton (val), ExperienceDetailsPersistentActionBar (val)
    -- upvalues: SduiFeatureEntryPoint (val), ExperienceDetailsFallbackActionBar (val)
    local v1
    local u4 = ExperienceDetailsPageUtils.getUniverseId(a1)
    local u8 = ExperienceDetailsPageUtils.getAnalyticsSource(a1)
    local u12 = ExperienceDetailsPageUtils.getTilePositionIndex(a1)
    local u17 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "onPeekViewClosed")
    local u20 = getExperienceDetailsPageKey(u4)

    usePageScopeRef(u20)

    local u28 = React.useMemo(
        function()
            -- Line: 88
            -- upvalues: ExperienceDetailsPageUtils (upval), a1 (val), FFlagEDPTTIParityDefinitions (upval)
            -- upvalues: createExperienceDetailsPageTimer (upval), u20 (val), EDPTTIConstants (upval)
            -- upvalues: SduiSurfaceLoadTimeTracker (upval), getSduiClientPageScope (upval)
            local v1 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "pageTimer")
            local v2 = if not FFlagEDPTTIParityDefinitions then
                v1
                    or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                        u20,
                        {
                            manualSurfaceReady = true,
                            eventName = EDPTTIConstants.EDP_TTI_EVENT_NAME,
                            metadata = {
                                page = "Untracked",
                                category = EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW,
                            },
                        }
                    )
            else
                v1
                    or createExperienceDetailsPageTimer(
                        u20,
                        {
                            page = "Untracked",
                            category = EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW,
                        }
                    )

            getSduiClientPageScope(u20).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v2)

            return v2
        end,
        {}
    )

    if FFlagSduiEdpRenderStarted then
        u28.logRenderStarted()
    end

    useEdpFunctionallyReadyLogger(u28, u4)

    local u39 = useTokens()
    local u41 = useNavigation()
    local u44 = useRoactService(AppEventIngestService)
    local u47 = useRoactService(AppSessionService)
    local u49 = useDispatch()
    local v2 = {u49}

    React.useEffect(
        function() -- Line: 122; upvalues: u49 (val), SetTabBarVisible (upval)
            u49(SetTabBarVisible(false))
        end,
        v2
    )

    local u61 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "referralSource")
    local u66 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "experienceJoinData")
    local u71 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "placeIdOverride")
    local v3 = {u20, u61, u66, u71}

    React.useEffect(
        function()
            -- Line: 129
            -- upvalues: getSduiClientPageScope (upval), u20 (val), u61 (val), u66 (val), u71 (val)
            -- upvalues: FilterPlayWithReward (upval)
            local v1 = getSduiClientPageScope(u20)
            v1.set("referralSource", u61)
            v1.set("experienceJoinData", u66)
            v1.set("placeId", u71)
            v1.set("launchSource", "LuaGameCard")
            v1.set(FilterPlayWithReward, nil)
        end,
        v3
    )

    local v4 = useTopBarHeight()
    local v5 = math.min((getSafeAreaSize(useScreenSize(), (useDeviceInsets()))).X.Offset, 640)
    local v6 = nil

    if FFlagSduiContainerQueries then
        v6 = usePublishContainerWidth(u20)
    end

    local v7 = React.useRef(nil)
    local v8, u112 = React.useState(function() -- Line: 148; upvalues: u39 (val)
        return u39.Padding.Medium + u39.Size.Size_1200
    end)
    local v9 = {u39}
    local v10 = React.useCallback(
        function(a1) -- Line: 154; upvalues: u39 (val), u112 (val); types: a1: userdata
            local Y = a1.AbsoluteSize.Y

            if Y > 0 then
                local v1 = u39.Padding.Medium + u39.Size.Size_1200

                if Y <= v1 + u39.Padding.Medium then
                    Y = v1
                end

                u112(Y)
            end
        end,
        v9
    )
    local v11 = useEntrySurfacing(u20, ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER, "peekView")
    local heightOffset = v11 and v11.heightOffset or 0
    local v12 = UDim.new(0, v5 + v8 + heightOffset)
    local u141 = useSelector(function(a1) -- Line: 170
        return a1.GameDetailsPeekView.viewState
    end)
    local v13 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "mountAsFullView")

    if v13 == nil then
        v1 = true

        if u141 ~= PeekViewState.Full then
            v1 = u141 == PeekViewState.Extended
        end
    else
        v1 = v13
    end

    local v14 = u141 == PeekViewState.Closed

    if FFlagEnableMotionJitterMetric then
        useMotionJitterMetric(v7, ExperienceDetailsPageConstants.EDP_PEEK_VIEW_SURFACE, true, "CanvasPosition")
    end

    local v15 = {u41, u47, u17, u4, u8, u12}
    local u224 = React.useCallback(
        function() -- Line: 188; upvalues: u17 (val), u41 (val), AppPage (upval), u47 (val), SessionType (upval)
            if u17 and typeof(u17) == "function" then
                u17()
            end

            u41.clearAppScreens({AppPage.GameDetail})

            if u47 then
                u47:RemoveSession(SessionType.StructuralIdentifier.GameDetailSource)
            end
        end,
        v15
    )
    local v16 = {u4, u28}

    React.useEffect(
        function() -- Line: 198; upvalues: u4 (val), u28 (val), fetchExperienceDetailsPage (upval)
            if u4 and u28 then
                fetchExperienceDetailsPage(u4, u28)
            end
        end,
        v16
    )

    local u245 = useUiStatus(u20)
    local v17 = {u245, u4}

    React.useEffect(
        function() -- Line: 205; upvalues: u245 (val), UiStatus (upval), u4 (val), DataHydration (upval)
            if u245 == UiStatus.Error and u4 then
                DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(
                    u4,
                    function(a1) -- Line: 209
                        local v1 = true

                        if a1 ~= nil then
                            v1 = a1.creator == nil
                        end

                        return v1
                    end
                )

                DataHydration.Game.getAgeRecommendationStore(false).getAndFetchAgeRecommendation(u4)
            end
        end,
        v17
    )

    v17 = {u4, u28}
    v15 = React.useCallback(
        function() -- Line: 216; upvalues: u4 (val), u28 (val), fetchExperienceDetailsPage (upval)
            if u4 and u28 then
                fetchExperienceDetailsPage(u4, u28, true)
            end
        end,
        v17
    )
    local v18 = {u49, u44, u4, u8, u12, u141, u224}
    v16 = React.useCallback(
        function(a1, a2)
            -- Line: 223
            -- upvalues: u4 (val), PeekViewState (upval), u141 (val), gameDetailsPeekViewEvents (upval), u44 (val)
            -- upvalues: u8 (val), u12 (val), FFlagLuaAppEdpBottomSheetPeekViewEvents (upval)
            -- upvalues: ExperienceDetailsPageConstants (upval), u49 (val), u224 (val)
            local v1 = u4 or ""

            if u4 and a1 == PeekViewState.Brief then
                if u141 == PeekViewState.Brief then
                    gameDetailsPeekViewEvents(u44, "SwitchGame", v1, u8, u12, if not FFlagLuaAppEdpBottomSheetPeekViewEvents then nil else ExperienceDetailsPageConstants.EDP_PEEK_VIEW_SURFACE)
                elseif a2 == PeekViewState.Closed then
                    gameDetailsPeekViewEvents(u44, "OpenPeekView", v1, u8, u12, if not FFlagLuaAppEdpBottomSheetPeekViewEvents then nil else ExperienceDetailsPageConstants.EDP_PEEK_VIEW_SURFACE)
                end
            end

            u49({type = "SetGameDetailsPeekViewState", viewState = a1})

            if u4 and a1 == PeekViewState.Full and a2 == PeekViewState.Brief then
                gameDetailsPeekViewEvents(u44, "GoToFullView", v1, u8, u12, if not FFlagLuaAppEdpBottomSheetPeekViewEvents then nil else ExperienceDetailsPageConstants.EDP_PEEK_VIEW_SURFACE)
            end

            if a1 == PeekViewState.Closed then
                u224()
            end
        end,
        v18
    )

    if u4 == nil then
        return nil
    end

    local createElement = React.createElement
    local v19 = {
        topBarHeight = v4,
        bottomDockedContainerHeight = v8,
        fullViewContentHeight = UDim.new(1, -v4),
        briefViewContentHeight = v12,
        onViewStateChanged = v16,
        viewChangedEventMeta = {universeId = u4, source = u8, index = u12},
        mountAsFullView = v1,
        mountAnimation = v14,
        scrollingFrameRef = v7,
        topBarSlot = React.createElement(
            PeekViewTopBar,
            {pageProps = a1, onClose = u224}
        ),
    }
    local createElement_3 = React.createElement
    local v20 = {
        BackgroundTransparency = 1,
        ref = if not FFlagSduiContainerQueries then nil else v6,
        Size = UDim2.new(1, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v21 = {}
    local createElement_4 = React.createElement
    local v22 = {
        includeNavigationHeaderBar = false,
        snackbarPortalLayoutOrder = 2147483647,
        appPage = AppPage.GameDetail,
        configKey = u20,
    }
    local EDP_FEED_IDENTIFIER = if not FFlagSduiPageEntryUseSharedHooks then
        ExperienceDetailsPageUtils.getResolvedIdentifier(u20, ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER_SUFFIX)
    else
        ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER
    v22.identifier = EDP_FEED_IDENTIFIER
    v22.pageTimer = u28
    v22.backgroundStyle = u39.Color.Surface.Surface_100
    v22.scrollingFrameRef = v7
    v22.contentTag = CompositionTags.ContentRegion.Body
    v22.loadingSlot = React.createElement(
        ExperienceDetailsFallbackFeed.Skeleton,
        {isSmallScreen = true, launchSource = "LuaGameCard", universeId = u4}
    )
    v22.errorSlot = React.createElement(
        ExperienceDetailsFallbackFeed.Error,
        {
            isSmallScreen = true,
            launchSource = "LuaGameCard",
            universeId = u4,
            refresh = v15,
            referralSource = u61,
            experienceJoinData = u66,
            placeIdOverride = u71,
        }
    )
    v21.Content = createElement_4(SduiPageEntryPoint, v22)
    v19.contentSlot = createElement_3("Frame", v20, v21)
    local v23 = if not FFlagSduiEdpPersistentActionBarPlayButton then
        React.createElement(
            SduiFeatureEntryPoint,
            {
                appPage = AppPage.GameDetail,
                configKey = u20,
                identifier = ExperienceDetailsPageConstants.EDP_ACTION_BAR_IDENTIFIER,
                loadTimer = u28,
                AutomaticSize = Enum.AutomaticSize.XY,
                onAbsoluteSizeChange = v10,
                loadingSlot = React.createElement(
                    ExperienceDetailsFallbackActionBar.Skeleton,
                    {
                        launchSource = "LuaGameCard",
                        universeId = u4,
                        referralSource = u61,
                        experienceJoinData = u66,
                        placeIdOverride = u71,
                    }
                ),
                errorSlot = React.createElement(
                    ExperienceDetailsFallbackActionBar.Error,
                    {
                        launchSource = "LuaGameCard",
                        universeId = u4,
                        referralSource = u61,
                        experienceJoinData = u66,
                        placeIdOverride = u71,
                    }
                ),
            }
        )
    else
        React.createElement(
            ExperienceDetailsPersistentActionBar,
            {
                launchSource = "LuaGameCard",
                universeId = u4,
                configKey = u20,
                loadTimer = u28,
                referralSource = u61,
                experienceJoinData = u66,
                placeIdOverride = u71,
                onAbsoluteSizeChange = v10,
            }
        )
    v19.bottomBarSlot = v23

    return createElement(PeekViewWithTopBar, v19)
end)