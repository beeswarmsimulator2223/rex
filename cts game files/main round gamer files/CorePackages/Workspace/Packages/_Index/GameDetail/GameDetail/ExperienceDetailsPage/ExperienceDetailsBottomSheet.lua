-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsBottomSheet
-- Decompile time: 23.01 ms

local GameDetail = script:FindFirstAncestor("GameDetail")
local Parent = GameDetail.Parent
local FFlagSduiEdpRenderStarted = require(GameDetail.Flags.FFlagSduiEdpRenderStarted)
local ExperienceDetailsPageUtils = require(script.Parent.ExperienceDetailsPageUtils)
local ExperienceDetailsPageConstants = require(script.Parent.ExperienceDetailsPageConstants)
local ExperienceDetailsPageScopeFields = require(script.Parent.ExperienceDetailsPageScopeFields)
local ExperienceDetailsBottomSheetTopBar = require(script.Parent.ExperienceDetailsBottomSheetTopBar)
local fetchExperienceDetailsPage = require(script.Parent.fetchExperienceDetailsPage)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local removeGameDetailSessionIfDeparted = require(script.Parent.removeGameDetailSessionIfDeparted)
local useEdpFunctionallyReadyLogger = require(script.Parent.useEdpFunctionallyReadyLogger)
local createExperienceDetailsPageTimer = require(script.Parent.createExperienceDetailsPageTimer)
local useMotionJitterMetric = require(script.Parent.useMotionJitterMetric)
local ExperienceDetailsFallbackActionBar = require(script.Parent.Fallback.ExperienceDetailsFallbackActionBar)
local ExperienceDetailsFallbackFeed = require(script.Parent.Fallback.ExperienceDetailsFallbackFeed)
local SetTabBarVisible = require(Parent.AppTabBarRodux).Actions.SetTabBarVisible
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local gameDetailsPeekViewEvents = require(Parent.DiscoveryAnalytics).Events.gameDetailsPeekViewEvents
local Navigation = require(Parent.Navigation)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Sheet = Foundation.Sheet
local OverlayProvider = Foundation.OverlayProvider
local useTokens = Foundation.Hooks.useTokens
local useNavigation = Navigation.useNavigation
local getSafeAreaSize = require(Parent.InputUi).getSafeAreaSize
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local DataHydration = require(Parent.DataHydration)
local useTopBarHeight = require(Parent.RobloxAppHooks).useTopBarHeight
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppSessionService = RoactServiceTags.AppSessionService
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local useGetCurrentLegacyRoute = require(Parent.DiscoveryRouting).useGetCurrentLegacyRoute
local hasPageInCurrentRoute = require(Parent.DiscoveryRouting).hasPageInCurrentRoute
local PeekViewState = require(Parent.PeekView).PeekViewState
local SetGameDetailsPeekViewState = require(GameDetail.PeekView.SetGameDetailsPeekViewState)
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
local FFlagEnableExperienceDetailsBottomSheetTopBar = SharedFlags.FFlagEnableExperienceDetailsBottomSheetTopBar
local FFlagEnableMotionJitterMetric = SharedFlags.FFlagEnableMotionJitterMetric
local FFlagSduiEdpPersistentActionBarPlayButton = SharedFlags.FFlagSduiEdpPersistentActionBarPlayButton
local FFlagLuaAppEdpBottomSheetPeekViewEvents = SharedFlags.FFlagLuaAppEdpBottomSheetPeekViewEvents
local FFlagSduiPlayWithRewardRefactor = SharedFlags.FFlagSduiPlayWithRewardRefactor
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets

local function snapPointIndexFor(a1) -- Line: 88; types: a1: boolean
    if a1 then
        return 2
    end

    return 1
end

return React.memo(function(a1)
    -- Line: 94
    -- upvalues: ExperienceDetailsPageUtils (val), getExperienceDetailsPageKey (val), usePageScopeRef (val), React (val)
    -- upvalues: FFlagEDPTTIParityDefinitions (val), createExperienceDetailsPageTimer (val), EDPTTIConstants (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), getSduiClientPageScope (val), FFlagSduiEdpRenderStarted (val)
    -- upvalues: useEdpFunctionallyReadyLogger (val), useTokens (val), useNavigation (val), useRoactService (val)
    -- upvalues: AppSessionService (val), useDispatch (val), FFlagLuaAppEdpBottomSheetPeekViewEvents (val)
    -- upvalues: AppEventIngestService (val), useGetCurrentLegacyRoute (val), SetTabBarVisible (val)
    -- upvalues: FFlagSduiPlayWithRewardRefactor (val), FilterPlayWithReward (val)
    -- upvalues: FFlagEnableExperienceDetailsBottomSheetTopBar (val), useTopBarHeight (val), useScreenSize (val)
    -- upvalues: useDeviceInsets (val), FFlagFixOverlayTopInsetForDeviceSafeInsets (val)
    -- upvalues: shouldUseDeviceSafeInsets (val), getSafeAreaSize (val), FFlagSduiContainerQueries (val)
    -- upvalues: usePublishContainerWidth (val), DiscoveryTypes (val), useEntrySurfacing (val)
    -- upvalues: ExperienceDetailsPageConstants (val), useStore (val), PeekViewState (val)
    -- upvalues: gameDetailsPeekViewEvents (val), SetGameDetailsPeekViewState (val), hasPageInCurrentRoute (val)
    -- upvalues: AppPage (val), FFlagEnableMotionJitterMetric (val), useMotionJitterMetric (val)
    -- upvalues: removeGameDetailSessionIfDeparted (val), SessionType (val), fetchExperienceDetailsPage (val)
    -- upvalues: useUiStatus (val), UiStatus (val), DataHydration (val), OverlayProvider (val)
    -- upvalues: ExperienceDetailsBottomSheetTopBar (val), Sheet (val), Foundation (val), SduiPageEntryPoint (val)
    -- upvalues: FFlagSduiPageEntryUseSharedHooks (val), CompositionTags (val), ExperienceDetailsFallbackFeed (val)
    -- upvalues: FFlagSduiEdpPersistentActionBarPlayButton (val), ExperienceDetailsPersistentActionBar (val)
    -- upvalues: SduiFeatureEntryPoint (val), ExperienceDetailsFallbackActionBar (val)
    local heightOffset, v1, v2, v3
    local u4 = ExperienceDetailsPageUtils.getUniverseId(a1)
    local u9 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "onPeekViewClosed")
    local u12 = getExperienceDetailsPageKey(u4)

    usePageScopeRef(u12)

    local u20 = React.useMemo(
        function()
            -- Line: 100
            -- upvalues: ExperienceDetailsPageUtils (upval), a1 (val), FFlagEDPTTIParityDefinitions (upval)
            -- upvalues: createExperienceDetailsPageTimer (upval), u12 (val), EDPTTIConstants (upval)
            -- upvalues: SduiSurfaceLoadTimeTracker (upval), getSduiClientPageScope (upval)
            local v1 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "pageTimer")
            local v2 = if not FFlagEDPTTIParityDefinitions then
                v1
                    or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                        u12,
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
                        u12,
                        {
                            page = "Untracked",
                            category = EDPTTIConstants.EDP_IMPLEMENTATION.SDUI_PEEK_VIEW,
                        }
                    )

            getSduiClientPageScope(u12).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v2)

            return v2
        end,
        {}
    )

    if FFlagSduiEdpRenderStarted then
        u20.logRenderStarted()
    end

    useEdpFunctionallyReadyLogger(u20, u4)

    local v4 = useTokens()
    local u33 = useNavigation()
    local u36 = useRoactService(AppSessionService)
    local u38 = useDispatch()
    local u44 = nil

    if FFlagLuaAppEdpBottomSheetPeekViewEvents then
        u44 = useRoactService(AppEventIngestService)
    end

    local u46 = useGetCurrentLegacyRoute()
    local v5 = {u38}

    React.useEffect(
        function() -- Line: 140; upvalues: u38 (val), SetTabBarVisible (upval)
            u38(SetTabBarVisible(false))
        end,
        v5
    )

    local u60 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "referralSource")
    local u65 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "experienceJoinData")
    local u70 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "placeIdOverride")
    local v6 = {u12, u60, u65, u70}

    React.useEffect(
        function()
            -- Line: 148
            -- upvalues: getSduiClientPageScope (upval), u12 (val), u60 (val), u65 (val), u70 (val)
            -- upvalues: FFlagSduiPlayWithRewardRefactor (upval), FilterPlayWithReward (upval)
            local v1 = getSduiClientPageScope(u12)
            v1.set("referralSource", u60)
            v1.set("experienceJoinData", u65)
            v1.set("placeId", u70)
            v1.set("launchSource", "LuaGameCard")

            if FFlagSduiPlayWithRewardRefactor then
                v1.set(FilterPlayWithReward, nil)
            end
        end,
        v6
    )

    local u96 = nil

    if FFlagEnableExperienceDetailsBottomSheetTopBar then
        u96 = useTopBarHeight()
    end

    local u88 = useScreenSize()
    local u90 = useDeviceInsets()

    if FFlagEnableExperienceDetailsBottomSheetTopBar
        and FFlagFixOverlayTopInsetForDeviceSafeInsets
        and shouldUseDeviceSafeInsets then
        u96 = u96 + u90.top
    end

    local u102 = getSafeAreaSize(u88, u90)
    local u107 = math.min(u102.X.Offset, 640)
    local v7 = nil

    if FFlagSduiContainerQueries then
        v7 = usePublishContainerWidth(u12)
    end

    local v8 = nil

    if FFlagEnableExperienceDetailsBottomSheetTopBar then
        v8 = React.useRef(nil)
    end

    local v9 = React.useRef(nil)
    local v10, v11 = React.useState(nil)
    local u137, u138 = React.useState(DiscoveryTypes.Constants.GAME_DETAILS_ACTION_BAR_HEIGHT)
    local v12 = React.useCallback(
        function(a1) -- Line: 186; upvalues: u138 (val); types: a1: userdata
            local Y = a1.AbsoluteSize.Y

            if Y > 0 then
                u138(Y)
            end
        end,
        {}
    )
    local v13 = useEntrySurfacing(u12, ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER, "peekView")

    if not v13 then
        heightOffset = 0
    else
        heightOffset = v13.heightOffset

        if not heightOffset then
            heightOffset = 0
        end
    end

    local useMemo_2 = React.useMemo
    local v14 = if not FFlagEnableExperienceDetailsBottomSheetTopBar then
        {u107, u137, heightOffset, u102.Y.Offset}
    else
        {u107, u137, heightOffset, u88.Y, u90.bottom, u96}
    local v15 = useMemo_2(
        function()
            -- Line: 197
            -- upvalues: u107 (val), u137 (val), heightOffset (val)
            -- upvalues: FFlagEnableExperienceDetailsBottomSheetTopBar (upval), u88 (val), u90 (val), u96 (ref)
            -- upvalues: u102 (val)
            local v1 = u107 + u137 + heightOffset + 25
            local Offset = if not FFlagEnableExperienceDetailsBottomSheetTopBar then
                u102.Y.Offset
            else
                (math.ceil(u88.Y)) - u90.bottom - u96

            return {v1, Offset}
        end,
        v14
    )
    local v16 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(a1, "mountAsFullView")
    local u212 = v16 == true
    local v17 = nil

    if FFlagLuaAppEdpBottomSheetPeekViewEvents then
        local u216 = useStore()
        local u221 = ExperienceDetailsPageUtils.getAnalyticsSource(a1)
        local u225 = ExperienceDetailsPageUtils.getTilePositionIndex(a1)
        local u230 = React.useMemo(
            function() -- Line: 233; upvalues: u216 (val)
                return u216:getState().GameDetailsPeekView.viewState
            end,
            {}
        )

        if v16 == nil then
            v1 = true

            if u230 ~= PeekViewState.Full then
                v1 = u230 == PeekViewState.Extended
            end

            u212 = v1
        else
            u212 = v16 == true
        end

        React.useEffect(
            function()
                -- Line: 242
                -- upvalues: u4 (val), u212 (ref), u230 (val), PeekViewState (upval), gameDetailsPeekViewEvents (upval)
                -- upvalues: u44 (ref), u221 (val), u225 (val), ExperienceDetailsPageConstants (upval), u38 (val)
                -- upvalues: SetGameDetailsPeekViewState (upval), hasPageInCurrentRoute (upval), u46 (val)
                -- upvalues: AppPage (upval)
                local v1

                if u4 and not u212 then
                    v1 = if u230 ~= PeekViewState.Brief then
                        if u230 ~= PeekViewState.Closed then nil else "OpenPeekView"
                    else
                        "SwitchGame"

                    if v1 then
                        gameDetailsPeekViewEvents(u44, v1, u4, u221, u225, ExperienceDetailsPageConstants.EDP_BOTTOM_SHEET_SURFACE)
                    end
                end

                v1 = u38
                local Full = if not u212 then PeekViewState.Brief else PeekViewState.Full

                v1(SetGameDetailsPeekViewState(Full))

                return function()
                    -- Line: 265
                    -- upvalues: hasPageInCurrentRoute (upval), u46 (upval), AppPage (upval), u38 (upval)
                    -- upvalues: SetGameDetailsPeekViewState (upval), PeekViewState (upval)
                    if not hasPageInCurrentRoute(u46(), AppPage.GameDetail) then
                        u38(SetGameDetailsPeekViewState(PeekViewState.Closed))
                    end
                end
            end,
            {}
        )

        local u312 = React.useRef(if not u212 then 1 else 2)
        v2 = {u44, u4, u221, u225, u38, u33}
        v17 = React.useCallback(
            function(a1, a2)
                -- Line: 275
                -- upvalues: u312 (val), u33 (val), u38 (val), SetGameDetailsPeekViewState (upval)
                -- upvalues: PeekViewState (upval), u4 (val), gameDetailsPeekViewEvents (upval), u44 (ref), u221 (val)
                -- upvalues: u225 (val), ExperienceDetailsPageConstants (upval)
                -- types: a1: number, a2: number
                local current = u312.current
                u312.current = a2

                if u33.isFocused() then
                    local Full = if a2 ~= 2 then PeekViewState.Brief else PeekViewState.Full
                    u38(SetGameDetailsPeekViewState(Full))
                end

                if u4 and current == 1 and a2 == 2 then
                    gameDetailsPeekViewEvents(u44, "GoToFullView", u4, u221, u225, ExperienceDetailsPageConstants.EDP_BOTTOM_SHEET_SURFACE)
                end
            end,
            v2
        )
    end

    local v18 = if not u212 then 1 else 2

    if FFlagEnableMotionJitterMetric then
        useMotionJitterMetric(v9, ExperienceDetailsPageConstants.EDP_BOTTOM_SHEET_SURFACE, false, "AbsolutePosition")
    end

    local v19 = {u33, u36, u9, u46}
    local v20 = React.useCallback(
        function()
            -- Line: 311
            -- upvalues: u33 (val), u46 (val), u9 (val), removeGameDetailSessionIfDeparted (upval), u36 (val)
            if u33.isFocused() then
                local v1 = u46()

                if u9 and typeof(u9) == "function" then
                    u9()
                end

                u33.goBack()
                removeGameDetailSessionIfDeparted(u36, v1)
            end
        end,
        v19
    )
    v1 = {u33, u36, u9}
    local v21 = React.useCallback(
        function() -- Line: 329; upvalues: u33 (val), u9 (val), AppPage (upval), u36 (val), SessionType (upval)
            if u33.isFocused() then
                if u9 and typeof(u9) == "function" then
                    u9()
                end

                u33.clearAppScreens({AppPage.GameDetail})

                if u36 then
                    u36:RemoveSession(SessionType.StructuralIdentifier.GameDetailSource)
                end
            end
        end,
        v1
    )
    v19 = if not FFlagLuaAppEdpBottomSheetPeekViewEvents then if not u212 then v21 else v20 else v21
    local v22 = {u4, u20}

    React.useEffect(
        function() -- Line: 350; upvalues: u4 (val), u20 (val), fetchExperienceDetailsPage (upval)
            if u4 and u20 then
                fetchExperienceDetailsPage(u4, u20)
            end
        end,
        v22
    )

    local u473 = useUiStatus(u12)
    v2 = {u473, u4}

    React.useEffect(
        function() -- Line: 357; upvalues: u473 (val), UiStatus (upval), u4 (val), DataHydration (upval)
            if u473 == UiStatus.Error and u4 then
                DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(
                    u4,
                    function(a1) -- Line: 359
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
        v2
    )

    v2 = {u4, u20}
    local v23 = React.useCallback(
        function() -- Line: 366; upvalues: u4 (val), u20 (val), fetchExperienceDetailsPage (upval)
            if u4 and u20 then
                fetchExperienceDetailsPage(u4, u20, true)
            end
        end,
        v2
    )

    if u4 == nil then
        return nil
    end

    local createElement = React.createElement
    local v24 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = v11}
    local v25 = {}

    if not v10 then
        v3 = nil
    else
        local createElement_2 = React.createElement
        local v26 = {
            TopBar = if not FFlagEnableExperienceDetailsBottomSheetTopBar then
                nil
            else
                React.createElement(
                    ExperienceDetailsBottomSheetTopBar,
                    {
                        tokens = v4,
                        navigation = u33,
                        deviceInsets = u90,
                        topBarHeight = u96,
                        briefH = v15[1],
                        fullH = v15[2],
                        overlayFrame = v10,
                        sheetContentRef = v8,
                        shouldMountAsFullView = u212,
                        onBack = v20,
                        onClose = v21,
                    }
                ),
        }
        local createElement_4 = React.createElement
        local Root = Sheet.Root
        local v27 = {}
        local createElement_5 = React.createElement
        local Content = Sheet.Content
        local v28 = {}
        local createElement_6 = React.createElement
        local View = Foundation.View
        local v29 = {}
        local createElement_7 = React.createElement
        local v30 = {
            includeNavigationHeaderBar = false,
            snackbarPortalLayoutOrder = 2147483647,
            appPage = AppPage.GameDetail,
            configKey = u12,
        }
        local EDP_FEED_IDENTIFIER = if not FFlagSduiPageEntryUseSharedHooks then
            ExperienceDetailsPageUtils.getResolvedIdentifier(u12, ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER_SUFFIX)
        else
            ExperienceDetailsPageConstants.EDP_FEED_IDENTIFIER
        v30.identifier = EDP_FEED_IDENTIFIER
        v30.pageTimer = u20
        v30.backgroundStyle = v4.Color.Surface.Surface_100
        v30.scrollingFrameRef = v9
        v30.contentTag = CompositionTags.ContentRegion.Body
        v30.loadingSlot = React.createElement(
            ExperienceDetailsFallbackFeed.Skeleton,
            {isSmallScreen = true, launchSource = "LuaGameCard", universeId = u4}
        )
        v30.errorSlot = React.createElement(
            ExperienceDetailsFallbackFeed.Error,
            {
                isSmallScreen = true,
                launchSource = "LuaGameCard",
                universeId = u4,
                refresh = v23,
                referralSource = u60,
                experienceJoinData = u65,
                placeIdOverride = u70,
            }
        )
        v29.Content = createElement_7(SduiPageEntryPoint, v30)
        v28.ContentWrapper = createElement_6(
            View,
            {
                tag = "col size-full-0 auto-y",
                ref = if not FFlagSduiContainerQueries then nil else v7,
            },
            v29
        )
        v27.Content = createElement_5(
            Content,
            {
                isContentFullBleed = true,
                scrollingFrameRef = v9,
                ref = if not FFlagEnableExperienceDetailsBottomSheetTopBar then nil else v8,
            },
            v28
        )
        local createElement_10 = React.createElement
        local Actions = Sheet.Actions
        v28 = {}
        local createElement_11 = React.createElement
        local View_2 = Foundation.View
        local v31 = {tag = "col size-full-0 auto-y", padding = UDim.new(0, -v4.Margin.Small)}
        v29 = {}
        local v32 = if not FFlagSduiEdpPersistentActionBarPlayButton then
            React.createElement(
                SduiFeatureEntryPoint,
                {
                    appPage = AppPage.GameDetail,
                    configKey = u12,
                    identifier = ExperienceDetailsPageConstants.EDP_ACTION_BAR_IDENTIFIER,
                    loadTimer = u20,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    onAbsoluteSizeChange = v12,
                    loadingSlot = React.createElement(
                        ExperienceDetailsFallbackActionBar.Skeleton,
                        {
                            launchSource = "LuaGameCard",
                            universeId = u4,
                            referralSource = u60,
                            experienceJoinData = u65,
                            placeIdOverride = u70,
                        }
                    ),
                    errorSlot = React.createElement(
                        ExperienceDetailsFallbackActionBar.Error,
                        {
                            launchSource = "LuaGameCard",
                            universeId = u4,
                            referralSource = u60,
                            experienceJoinData = u65,
                            placeIdOverride = u70,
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
                    configKey = u12,
                    loadTimer = u20,
                    referralSource = u60,
                    experienceJoinData = u65,
                    placeIdOverride = u70,
                    onAbsoluteSizeChange = v12,
                }
            )
        v29.ActionBar = v32
        v28.ActionBarWrapper = createElement_11(View_2, v31, v29)
        v27.Actions = createElement_10(
            Actions,
            {},
            v28
        )
        v26.SheetRoot = createElement_4(
            Root,
            {
                isOpen = true,
                testId = "--experience-details-bottom-sheet",
                onClose = v19,
                snapPoints = v15,
                defaultSnapPointIndex = v18,
                onSnapPointChanged = if not FFlagLuaAppEdpBottomSheetPeekViewEvents then nil else v17,
            },
            v27
        )
        v3 = createElement_2(
            OverlayProvider,
            {gui = v10},
            v26
        ) or nil
    end

    v25.SheetProvider = v3

    return (createElement("Frame", v24, v25))
end)