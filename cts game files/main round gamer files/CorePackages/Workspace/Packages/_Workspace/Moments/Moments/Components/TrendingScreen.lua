-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.TrendingScreen
-- Decompile time: 51.59 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AppNavBar = require(Parent.AppNavBar)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppEvents = require(Parent.RobloxAppEvents)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local View = Foundation.View
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local useMomentsSearchSession_2 = require(Moments.Components.MomentSearch.useMomentsSearchSession)
local u40 = if not FFlagMomentsSearchInterface then
    function() -- Line: 33
        return {
            isOpen = false,
            onClose = function() -- Line: 37
            end,
        }
    end
else
    useMomentsSearchSession_2
local TopBar = require(Moments.Components.TopBar)
local MomentsFeedSurface = require(Moments.Components.MomentsFeedSurface)
local Feed = require(Moments.Components.Feed)
local CreationFlowScreen = require(Parent.MomentsCreation).CreationFlowScreen
local FTUXEducationScreen = require(Moments.Components.FTUXEducationScreen)
local useMomentsHost = require(Moments.MomentsHostContext).useMomentsHost
local Constants = require(Moments.Constants)
local useScreenBottomInset = require(Moments.Hooks.useScreenBottomInset)
local useFeedPlaybackActive = require(Moments.Hooks.useFeedPlaybackActive)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local useEngagementToastSurface = if not FFlagMomentsEngagementToasts then
    nil
else
    require(Moments.Engagement.useEngagementToastSurface)
local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsFlushDwellBeforeNavigation = require(Moments.Flags.FFlagMomentsFlushDwellBeforeNavigation)
local FFlagMomentsPersonalizedRecommendationsEntryPoint = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local useCreationEntry = require(Moments.Hooks.useCreationEntry)
local useUploadHost = require(Moments.Hooks.useUploadHost)
local logCreateIntent = require(Moments.Analytics.logCreateIntent)
local GetUploadStore = require(Moments.Stores.GetUploadStore)
local SignalsReact = require(Parent.SignalsReact)
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local FIntMomentsNavBarHideAfterSwipes = require(Moments.Flags.FIntMomentsNavBarHideAfterSwipes)
local FFlagMomentsFixFeedForDeviceSafeInsets = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local u163 = FFlagMomentsFixFeedForDeviceSafeInsets and shouldUseDeviceSafeInsets
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
local MomentsLocalStorage = require(Parent.MomentsCommon.MomentsLocalStorage)
local MomentsLocalStorageKeys = require(Parent.MomentsCommon.MomentsLocalStorageKeys)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local createMomentsFeedSource = require(Moments.Stores.GetMomentsStore.createMomentsFeedSource)
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local useFeedSelection = if not FFlagMomentsFollowingFeed then
    nil
else
    require(Moments.Hooks.useFeedSelection)
local FeedSwitchFade = if not FFlagMomentsFollowingFeed then
    nil
else
    require(Moments.Components.FeedSwitchFade)
local createSignalTracker = (require(Moments.SignalTracker)).createSignalTracker
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local FFlagMomentsPostFeedbackIxpEnabled = require(Moments.Flags.FFlagMomentsPostFeedbackIxpEnabled)
local isStudio = require(Parent.MomentsCommon.isStudio)
local reportModalCovering = require(Parent.MomentsCommon).Media.reportModalCovering
local accountSettingsCovering = require(Moments.Components.Feed.accountSettingsCovering)
local GetFFlagArgusStudioMockFeed = require(Moments.Flags.GetFFlagArgusStudioMockFeed)
local createMockFeedSource = Feed.createMockFeedSource
local u253 = if not FFlagEnableArgus then nil else createSignalTracker()
local MomentUnavailableDialog = require(Moments.Components.MomentUnavailableDialog)
local createRecommendationTelemetry = Feed.createRecommendationTelemetry
local MomentsCommon = require(Parent.MomentsCommon)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local SessionManager = Analytics.SessionManager
local FunnelEventNames = Analytics.FunnelEventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local fireFunnelAnalyticsEvent = Analytics.fireFunnelAnalyticsEvent
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local u273 = nil

local function getUploadLogger() -- Line: 124; upvalues: u273 (ref), Parent (val)
    if u273 == nil then
        u273 = require(Parent.Loggers).Logger:new("Moments.Upload")
    end

    return u273
end

local function useTabFeedToastSurface(a1, a2)
    -- Line: 144
    -- upvalues: useNavigationFocus (val), useMomentsTabIsVisible (val), useEngagementToastSurface (val)
    -- types: a1: boolean, a2: boolean
    local v1 = useNavigationFocus()
    local v2 = useMomentsTabIsVisible()
    local v3 = v1 and v2 or a1

    if useEngagementToastSurface ~= nil then
        useEngagementToastSurface(v3, a2)
    end
end

return function(a1)
    -- Line: 156
    -- upvalues: React (val), MomentsLocalStorage (val), MomentsLocalStorageKeys (val), useScreenBottomInset (val)
    -- upvalues: u40 (val), useFeedPlaybackActive (val), FFlagMomentsNavigationEvent (val), useMomentsTabIsVisible (val)
    -- upvalues: SignalsReact (val), GetMomentsPreferencesStore (val), useMomentsSession (val), useMomentsHost (val)
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), useMomentsGating (val), useCreationEntry (val)
    -- upvalues: useUploadHost (val), FFlagMomentsPostFeedback (val), FFlagMomentsPostFeedbackIxpEnabled (val)
    -- upvalues: SessionManager (val), FunnelEventNames (val), fireFunnelAnalyticsEvent (val), isStudio (val)
    -- upvalues: GetFFlagArgusStudioMockFeed (val), createMockFeedSource (val), createMomentsFeedSource (val)
    -- upvalues: u253 (val), FFlagEnableArgus (val), createRecommendationTelemetry (val)
    -- upvalues: FFlagMomentsRecommendationFeedType (val), MomentsFeedType (val), FFlagMomentsFollowingFeed (val)
    -- upvalues: FFlagMomentsHideNavBarOnScroll (val), MomentsCommon (val), AppNavBar (val)
    -- upvalues: FIntMomentsNavBarHideAfterSwipes (val), GetImmersiveChromeStore (val), reportModalCovering (val)
    -- upvalues: FFlagMomentsPersonalizedRecommendationsEntryPoint (val), accountSettingsCovering (val)
    -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (val), FFlagMomentsEngagementToasts (val)
    -- upvalues: useNavigationFocus (val), useEngagementToastSurface (val), NavigationDestinationType (val)
    -- upvalues: logCreateIntent (val), useFeedSelection (val), FFlagMomentsFlushDwellBeforeNavigation (val)
    -- upvalues: RoactNavigation (val), RobloxAppEvents (val), AppPage (val), GetUploadStore (val), u273 (ref)
    -- upvalues: Parent (val), fireAnalyticsEvent (val), EventNames (val), TopBar (val)
    -- upvalues: FFlagMomentsFixFeedForDeviceSafeInsets (val), shouldUseDeviceSafeInsets (val)
    -- upvalues: MomentOverlayInsetContext (val), FFlagMomentsFeedAboveNavBar (val), View (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), u163 (val), Constants (val), FeedSwitchFade (val)
    -- upvalues: MomentsFeedSurface (val), Moments (val), MomentUnavailableDialog (val), CreationFlowScreen (val)
    -- upvalues: FTUXEducationScreen (val)
    -- types: a1: table
    local v1, v2
    local u4, u5 = React.useState(function()
        -- Line: 157
        -- upvalues: MomentsLocalStorage (upval), MomentsLocalStorageKeys (upval)
        return not MomentsLocalStorage.getField(MomentsLocalStorageKeys.CreateTooltipSeen)
    end)
    local v3, u10 = React.useState(false)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(nil)
    local u20 = useScreenBottomInset()
    local u22 = u40()
    local u24 = useFeedPlaybackActive()
    local v4 = true
    local v5 = false

    if FFlagMomentsNavigationEvent then
        v4 = useMomentsTabIsVisible()
        v5 = SignalsReact.useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
    end

    local u40_2 = useMomentsSession()
    local v6 = useMomentsHost()
    local openOwnMoments = v6.openOwnMoments
    local openAvatarMomentsCreation = if not FFlagMomentsCreateAvatarPosts then
        nil
    else
        v6.openAvatarMomentsCreation
    local v7 = useMomentsGating()
    local isFlyoutEntryEnabled = v7.isFlyoutEntryEnabled

    if isFlyoutEntryEnabled then
        isFlyoutEntryEnabled = v7.platformIntegrationEnabled
    end

    local isCreationEnabled = false

    if v7 ~= nil then
        isCreationEnabled = v7.isCreationEnabled
    end

    local u55 = useCreationEntry()
    local v8 = useUploadHost({
        onExit = u55.onExitCreation,
        captureSource = u55.captureSource,
        postFeedback = if not FFlagMomentsPostFeedback then nil else true,
        logsPostFeedbackExposure = if not FFlagMomentsPostFeedbackIxpEnabled then nil else true,
    })

    React.useEffect(
        function()
            -- Line: 206
            -- upvalues: SessionManager (upval), FunnelEventNames (upval), fireFunnelAnalyticsEvent (upval)
            local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.AppNavigation)
                or SessionManager.startSession(FunnelEventNames.FunnelTypes.AppNavigation)
            fireFunnelAnalyticsEvent(FunnelEventNames.FunnelTypes.AppNavigation, FunnelEventNames.AppNavigationSteps.TrendingScreenView, v1)
        end,
        {}
    )

    local u88 = React.useCallback(
        function() -- Line: 216; upvalues: u10 (val)
            u10(true)
        end,
        {}
    )
    local v9 = {u40_2, u88}
    local v10 = React.useMemo(
        function()
            -- Line: 220
            -- upvalues: isStudio (upval), GetFFlagArgusStudioMockFeed (upval), createMockFeedSource (upval)
            -- upvalues: createMomentsFeedSource (upval), u40_2 (val), u253 (upval), u88 (val)
            if isStudio() and GetFFlagArgusStudioMockFeed() then
                return createMockFeedSource()
            end

            return createMomentsFeedSource(
                u40_2.getMomentsSessionId,
                {signalTracker = u253, onDeepLinkedMomentUnavailable = u88}
            )
        end,
        v9
    )
    local v11 = {u40_2}
    local v12 = React.useMemo(
        function()
            -- Line: 230
            -- upvalues: FFlagEnableArgus (upval), createRecommendationTelemetry (upval), u40_2 (val), u253 (upval)
            -- upvalues: FFlagMomentsRecommendationFeedType (upval), MomentsFeedType (upval)
            if not FFlagEnableArgus then
                return nil
            end

            return createRecommendationTelemetry({
                getMomentsSessionId = u40_2.getMomentsSessionId,
                signalTracker = u253,
                feedType = if not FFlagMomentsRecommendationFeedType then nil else MomentsFeedType.Trending,
            })
        end,
        v11
    )
    v9 = nil

    if FFlagMomentsRecommendationFeedType and FFlagMomentsFollowingFeed then
        local v13 = {u40_2}
        v9 = React.useMemo(
            function()
                -- Line: 244
                -- upvalues: FFlagEnableArgus (upval), createRecommendationTelemetry (upval), u40_2 (val), u253 (upval)
                -- upvalues: MomentsFeedType (upval)
                if not FFlagEnableArgus then
                    return nil
                end

                return createRecommendationTelemetry({
                    getMomentsSessionId = u40_2.getMomentsSessionId,
                    signalTracker = u253,
                    feedType = MomentsFeedType.Following,
                })
            end,
            v13
        )
    end

    v11 = false

    if FFlagMomentsHideNavBarOnScroll then
        v11 = MomentsCommon.Hooks.useFormFactor()
            == MomentsCommon.Enums.FormFactor.MobilePortrait
    end

    local v14 = if not FFlagMomentsHideNavBarOnScroll then
        nil
    else
        if not AppNavBar.getScrollAwayEnabled() then
            nil
        else
            if not (u20 > 0) then nil else if not v11 then nil else FIntMomentsNavBarHideAfterSwipes
    local u149 = false

    if v14 ~= nil then
        u149 = v14 > 0
    end

    local v15 = SignalsReact.useSignalState(GetImmersiveChromeStore(false).getOverlayCovering)
    local v16 = SignalsReact.useSignalState(reportModalCovering.getCovering)
    local v17 = false

    if FFlagMomentsPersonalizedRecommendationsEntryPoint then
        v17 = SignalsReact.useSignalState(accountSettingsCovering.getCovering)
    end

    local v18 = not u55.isCreating and not v15 and not v3 and not v16 and not v17

    if FFlagMomentsFixRecommendationImpressionLifecycle then
        v18 = v18 and u24
    end

    if FFlagMomentsEngagementToasts then
        local showFtux = not (v18 and u24) or u55.showFtux
        local v19 = useNavigationFocus()
        local v20 = useMomentsTabIsVisible()
        local v21 = v19 and v20 or v15

        if useEngagementToastSurface ~= nil then
            useEngagementToastSurface(v21, showFtux)
        end
    end

    local v22 = u24 and not u55.isCreating and not v3 and not v16 and not v17

    if u22.isOpen then
        v18 = false
        v22 = false
    end

    local ExperienceJoin = nil

    if FFlagMomentsNavigationEvent then
        ExperienceJoin = if not v5 then
            if not u55.isCreating then
                if not v16 then
                    if v4 then nil else NavigationDestinationType.Exit
                else
                    NavigationDestinationType.Report
            else
                NavigationDestinationType.Create
        else
            NavigationDestinationType.ExperienceJoin
    end

    local u377 = React.useCallback(
        function(a1) -- Line: 332; upvalues: u14 (val)
            local current = u14.current

            if current ~= nil then
                current.refresh(a1)
            end
        end,
        {}
    )
    local u382 = React.useCallback(
        function(a1) -- Line: 339; upvalues: u14 (val)
            local current = u14.current

            if current ~= nil then
                current.flushView(a1)
            end
        end,
        {}
    )

    if not FFlagMomentsCreateAvatarPosts then
        v1 = nil
    else
        local v23 = {u382, openAvatarMomentsCreation}
        v1 = React.useCallback(
            function()
                -- Line: 347
                -- upvalues: logCreateIntent (upval), FunnelEventNames (upval), FFlagMomentsNavigationEvent (upval)
                -- upvalues: u382 (val), NavigationDestinationType (upval), openAvatarMomentsCreation (val)
                logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)

                if FFlagMomentsNavigationEvent then
                    u382(NavigationDestinationType.Create)
                end

                if openAvatarMomentsCreation ~= nil then
                    openAvatarMomentsCreation()
                end
            end,
            v23
        )
    end

    local u416 = if not FFlagMomentsCreateAvatarPosts then
        nil
    else
        if openAvatarMomentsCreation == nil then nil else v1
    local u489 = if useFeedSelection == nil then
        nil
    else
        useFeedSelection({
            trendingSource = v10,
            trendingTelemetry = v12,
            followingTelemetry = if not FFlagMomentsRecommendationFeedType then nil else v9,
            refreshFeed = u377,
            flushView = u382,
        })
    local source = if u489 == nil then v10 else u489.source
    local telemetry = if u489 == nil then v12 else u489.telemetry
    local useEffect_2 = React.useEffect
    local v24 = {a1.navigation, u382}

    useEffect_2(
        function()
            -- Line: 374
            -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), a1 (val), RoactNavigation (upval), u382 (val)
            if FFlagMomentsFlushDwellBeforeNavigation and a1.navigation.addListener ~= nil then
                local u11 = a1.navigation.addListener(
                    RoactNavigation.Events.WillBlur,
                    function() -- Line: 379; upvalues: u382 (upval)
                        u382()
                    end
                )
                return function() -- Line: 382; upvalues: u11 (val)
                    u11.remove()
                end
            end

            return nil
        end,
        v24
    )

    local useEffect_3 = React.useEffect
    v24 = {u377, u489, u22.onClose}

    useEffect_3(
        function()
            -- Line: 387
            -- upvalues: RobloxAppEvents (upval), AppPage (upval), u22 (val), u489 (val), MomentsFeedType (upval)
            -- upvalues: u377 (val)
            local u5 = RobloxAppEvents.ReloadPage:connect(function(a1)
                -- Line: 388
                -- upvalues: AppPage (upval), u22 (upval), u489 (upval), MomentsFeedType (upval), u377 (upval)
                if a1 == AppPage.Moments then
                    u22.onClose()

                    if u489 ~= nil and u489.getSelected() == MomentsFeedType.Following then
                        u489.select(MomentsFeedType.Trending)
                        return
                    end

                    u377()
                end
            end)
            return function() -- Line: 401; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v24
    )

    local v25 = GetUploadStore(false)
    local u566 = SignalsReact.useSignalState(v25.getState)
    local u570 = SignalsReact.useSignalState(v25.getUploadedMoment)
    local useEffect_4 = React.useEffect
    local v26 = {u566, u570, u377, u489, u22.onClose}

    useEffect_4(
        function()
            -- Line: 410
            -- upvalues: u566 (val), u18 (val), u489 (val), MomentsFeedType (upval), u273 (upval), Parent (upval)
            -- upvalues: u22 (val), u14 (val), u570 (val), u377 (val)
            if u566 ~= "Success" then
                u18.current = u566
                return
            end

            if u18.current ~= "Success" then
                u18.current = u566

                if u489 ~= nil and u489.getSelected() == MomentsFeedType.Following then
                    if u273 == nil then
                        u273 = require(Parent.Loggers).Logger:new("Moments.Upload")
                    end

                    u273:debug("event=feed_upload_skipped_on_following")

                    return
                end

                u22.onClose()

                local current = u14.current

                if type(u570) == "table" and u570.momentId ~= nil and current ~= nil then
                    if u273 == nil then
                        u273 = require(Parent.Loggers).Logger:new("Moments.Upload")
                    end

                    u273:debug("event=feed_prepend_uploaded momentId={} assetId={}", u570.momentId, (tostring(u570.assetId)))
                    current.prependMoment(u570)

                    return
                end

                if u273 == nil then
                    u273 = require(Parent.Loggers).Logger:new("Moments.Upload")
                end

                u273:debug("event=feed_refresh_after_upload uploadedMoment={} hasController={}", tostring(u570), (tostring(current ~= nil)))
                u377()
            end
        end,
        v26
    )

    local u648 = React.useCallback(
        function() -- Line: 442; upvalues: u5 (val), MomentsLocalStorage (upval), MomentsLocalStorageKeys (upval)
            u5(false)
            MomentsLocalStorage.setField(MomentsLocalStorageKeys.CreateTooltipSeen, true)
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v27 = {u55.onCreatePressed}
    local u662 = useCallback_6(
        function() -- Line: 447; upvalues: logCreateIntent (upval), FunnelEventNames (upval), u55 (val)
            logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)
            u55.onCreatePressed()
        end,
        v27
    )
    local v28 = {u377, u489}
    local u669 = React.useCallback(
        function()
            -- Line: 455
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u489 (val), MomentsFeedType (upval), u377 (val)
            -- upvalues: FFlagMomentsNavigationEvent (upval), NavigationDestinationType (upval)
            fireAnalyticsEvent(EventNames.FeedHomeButtonPressed)

            if u489 ~= nil then
                u489.select(MomentsFeedType.Trending)
                return
            end

            u377(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.Trending)
        end,
        v28
    )
    local v29 = {openOwnMoments, u382}
    local u703 = React.useCallback(
        function()
            -- Line: 464
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), openOwnMoments (val)
            -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), u382 (val), FFlagMomentsNavigationEvent (upval)
            -- upvalues: NavigationDestinationType (upval)
            fireAnalyticsEvent(EventNames.MyCreationButtonPressed)

            if openOwnMoments ~= nil then
                if FFlagMomentsFlushDwellBeforeNavigation then
                    u382(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.MyMoments)
                end

                openOwnMoments()
            end
        end,
        v29
    )
    local v30 = {u669, u489}
    local u710 = React.useCallback(
        function(a1) -- Line: 475; upvalues: MomentsFeedType (upval), u669 (val), u489 (val)
            if a1 == MomentsFeedType.Trending then
                u669()
                return
            end

            if u489 ~= nil then
                u489.select(a1)
            end
        end,
        v30
    )
    local useMemo_4 = React.useMemo
    local v31 = {
        u4,
        u24,
        isCreationEnabled,
        isFlyoutEntryEnabled,
        u648,
        u662,
        if not FFlagMomentsCreateAvatarPosts then nil else u416,
        u669,
        u703,
        u710,
        u489,
        u22.onSearch,
        u22.isOpen,
    }
    v29 = useMemo_4(
        function()
            -- Line: 484
            -- upvalues: React (upval), TopBar (upval), u22 (val), u4 (val), u24 (val), isCreationEnabled (val)
            -- upvalues: isFlyoutEntryEnabled (val), u648 (val), u662 (val), FFlagMomentsCreateAvatarPosts (upval)
            -- upvalues: u416 (val), u669 (val), u703 (val), u489 (val), u710 (val)
            return React.createElement(
                TopBar,
                {
                    isBaseScreen = true,
                    showTopScrim = true,
                    onSearch = u22.onSearch,
                    showFtuxTooltip = u4 and u24 and isCreationEnabled and not u22.isOpen,
                    showHamburger = isFlyoutEntryEnabled,
                    onFtuxTooltipDismissed = u648,
                    onCreatePressed = if not isCreationEnabled then nil else u662,
                    onCreateAvatarMomentPressed = if not FFlagMomentsCreateAvatarPosts then nil else u416,
                    onNavigateToTrending = u669,
                    onNavigateToMyMoments = u703,
                    selectedFeedType = if u489 == nil then nil else u489.selected,
                    onFeedTypeSelected = if u489 == nil then nil else u710,
                }
            )
        end,
        v31
    )
    local top = 0

    if FFlagMomentsFixFeedForDeviceSafeInsets then
        v31 = MomentsCommon.Hooks.useDeviceInsets()
        top = if not shouldUseDeviceSafeInsets then 0 else v31.top
    end

    local v32 = {u20, top, u489, u149}
    v31 = React.useCallback(
        function(a1)
            -- Line: 530
            -- upvalues: React (upval), MomentOverlayInsetContext (upval), u20 (val), u149 (val), AppNavBar (upval)
            -- upvalues: FFlagMomentsFeedAboveNavBar (upval), View (upval), FFlagMomentsRenderAvatarPostsInFeed (upval)
            -- upvalues: u163 (upval), top (ref), Constants (upval), FeedSwitchFade (upval), u489 (val)
            local v1 = {value = u20}
            local v2 = React.createElement(
                MomentOverlayInsetContext.Context.Provider,
                v1,
                {Feed = a1}
            )
            local RatioContext = MomentOverlayInsetContext.RatioContext

            if u149 and RatioContext ~= nil then
                v2 = React.createElement(
                    RatioContext.Provider,
                    {value = AppNavBar.VisibilityControl.getFooterBinding()},
                    {Feed = v2}
                )
            end

            v1 = if not FFlagMomentsFeedAboveNavBar or u149 then
                nil
            else
                {bottom = UDim.new(0, u20)}
            local createElement_3 = React.createElement
            local v3 = View
            local v4 = {
                testId = "--moments-feed-container-full-bleed",
                backgroundStyle = if not FFlagMomentsRenderAvatarPostsInFeed then nil else {Transparency = 1},
            }
            v4.tag = {["size-full"] = not u163}
            v4.Position = if not u163 then nil else UDim2.fromOffset(0, -top)
            v4.Size = if not u163 then nil else UDim2.new(1, 0, 1, top)
            v4.padding = v1
            v4.ZIndex = Constants.DisplayOrder.Feed
            local v5 = {Feed = v2}
            v5.SwitchFade = if FeedSwitchFade == nil or u489 == nil then
                nil
            else
                React.createElement(
                    FeedSwitchFade,
                    {ZIndex = 2, feedKey = u489.selected}
                )

            return createElement_3(v3, v4, v5)
        end,
        v32
    )
    local createElement = React.createElement
    local v33 = {backgroundStyle = if not FFlagMomentsRenderAvatarPostsInFeed then nil else {Transparency = 1}}
    v33.tag = {
        ["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
        ["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed,
    }
    local v34 = {}
    local createElement_2 = React.createElement
    local v35 = {
        trackSurfaceLoad = true,
        source = source,
        active = v18,
        playbackActive = v22,
        telemetry = telemetry,
        inactiveDestination = ExperienceJoin,
        controllerRef = u14,
        header = v29,
        renderFeedContainer = v31,
        emptyState = if u489 == nil then nil else u489.emptyState,
        caughtUpState = if u489 == nil then nil else u489.caughtUpState,
        appNavBarHideAfterSwipes = v14,
    }
    v34.Surface = createElement_2(MomentsFeedSurface, v35)

    if not u22.isOpen or u22.provider == nil then
        v2 = nil
    else
        local createElement_3 = React.createElement
        v35 = {
            tag = "size-full",
            ZIndex = Constants.DisplayOrder.Modals,
            padding = {bottom = UDim.new(0, u20)},
        }
        local v36 = {}
        local createElement_4 = React.createElement
        local MomentSearchContainer = require(Moments.Components.MomentSearch.MomentSearchContainer)
        local v37 = {provider = u22.provider, onBack = u22.onClose}
        local v38 = u24
            and not v16 and not u55.isCreating and not v15 and not v3 and not v17
        v37.playbackActive = v38
        v37.bottomInset = u20
        v36.Screen = createElement_4(MomentSearchContainer, v37)
        v2 = createElement_3(View, v35, v36)
    end

    v34.Search = v2
    v34.MomentUnavailableDialog = if not u24 or not v3 then
        nil
    else
        React.createElement(
            MomentUnavailableDialog,
            {
                onDismiss = function() -- Line: 633; upvalues: u10 (val)
                    u10(false)
                end,
            }
        )
    v34.CreationFlowOverlay = if not u55.isCreating then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full", ZIndex = Constants.DisplayOrder.Modals},
            {
                Screen = React.createElement(
                    CreationFlowScreen,
                    {host = v8}
                ),
            }
        )
    v34.FtuxOverlay = if not u55.showFtux then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full", ZIndex = Constants.DisplayOrder.Modals},
            {
                Screen = React.createElement(
                    FTUXEducationScreen,
                    {onClose = u55.onExitFtux}
                ),
            }
        )

    return (createElement(View, v33, v34))
end