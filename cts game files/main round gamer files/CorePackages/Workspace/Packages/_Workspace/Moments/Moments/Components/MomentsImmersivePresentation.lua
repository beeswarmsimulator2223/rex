-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsImmersivePresentation
-- Decompile time: 31.34 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local isStudio = require(Parent.MomentsCommon.isStudio)
local Constants = require(Moments.Constants)
local ImmersiveFeedKind = Constants.ImmersiveFeedKind
local MomentsHostShell = require(Moments.Components.MomentsHostShell)

require(Moments.MomentsHostContext)

local MomentsFeedSurface = require(Moments.Components.MomentsFeedSurface)
local MomentsBackHeader = require(Moments.Components.MomentsBackHeader)
local CreationFlowScreen = require(Parent.MomentsCreation).CreationFlowScreen
local FTUXEducationScreen = require(Moments.Components.FTUXEducationScreen)
local Feed = require(Moments.Components.Feed)
local MomentPushedFeedSafeAreaContext = require(Moments.Components.Feed.Items.Moment.MomentPushedFeedSafeAreaContext)
local createMomentsStore = require(Moments.Stores.GetMomentsStore.createMomentsStore)
local createMomentsFeedSource = require(Moments.Stores.GetMomentsStore.createMomentsFeedSource)
local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)
local createUserMomentsFeedSource = require(Moments.Stores.GetMomentsStore.createUserMomentsFeedSource)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local useCreationEntry = require(Moments.Hooks.useCreationEntry)
local useUploadHost = require(Moments.Hooks.useUploadHost)
local logCreateIntent = require(Moments.Analytics.logCreateIntent)
local logMomentsLayerExposure = MomentsCommon.Utils.logMomentsLayerExposure
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagMomentsFlushDwellBeforeNavigation = require(Moments.Flags.FFlagMomentsFlushDwellBeforeNavigation)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsPersonalizedRecommendationsEntryPoint = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local u132 = game:DefineFastFlag("MomentsImmersiveNavigationMenu", false)
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local GetFFlagArgusStudioMockFeed = require(Moments.Flags.GetFFlagArgusStudioMockFeed)
local createSignalTracker = require(Moments.SignalTracker).createSignalTracker
local View = Foundation.View
local useNavigationFocus = Navigation.useNavigationFocus
local useNavigation = Navigation.useNavigation
local useSignalState = SignalsReact.useSignalState
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsStatsDeepLink = SharedFlags.FFlagMomentsStatsDeepLink
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local FunnelEventNames = Analytics.FunnelEventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local feedPlaybackSuspension = MomentsCommon.Media.feedPlaybackSuspension
local reportModalCovering = MomentsCommon.Media.reportModalCovering
local accountSettingsCovering = require(Moments.Components.Feed.accountSettingsCovering)
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local createRecommendationTelemetry = Feed.createRecommendationTelemetry
local createMockFeedSource = Feed.createMockFeedSource

local function PushedFeedSafeAreaProvider(a1)
    -- Line: 126
    -- upvalues: useDeviceInsets (val), React (val), MomentPushedFeedSafeAreaContext (val)
    -- types: a1: table
    return React.createElement(
        MomentPushedFeedSafeAreaContext.Context.Provider,
        {value = useDeviceInsets()},
        {Content = a1.children}
    )
end

return React.memo(function(a1)
    -- Line: 136
    -- upvalues: React (val), createMomentsStore (val), FFlagEnableArgus (val), createSignalTracker (val)
    -- upvalues: FFlagMomentsOptimisticProfilePending (val), useCreationEntry (val), useUploadHost (val)
    -- upvalues: logCreateIntent (val), FunnelEventNames (val), useMomentsGating (val), ImmersiveFeedKind (val)
    -- upvalues: GetDeepLinkStore (val), FFlagMomentsStatsDeepLink (val), createUserMomentsFeedSource (val)
    -- upvalues: isStudio (val), GetFFlagArgusStudioMockFeed (val), createMockFeedSource (val)
    -- upvalues: createMomentsFeedSource (val), createRecommendationTelemetry (val), MomentsFeedType (val)
    -- upvalues: Moments (val), logMomentsLayerExposure (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: Analytics (val), useNavigationFocus (val), useSignalState (val), feedPlaybackSuspension (val)
    -- upvalues: GetMomentsPreferencesStore (val), reportModalCovering (val)
    -- upvalues: FFlagMomentsPersonalizedRecommendationsEntryPoint (val), accountSettingsCovering (val)
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), FFlagMomentsNavigationEvent (val), NavigationDestinationType (val)
    -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (val), useNavigation (val), RoactNavigation (val), u132 (val)
    -- upvalues: MomentsBackHeader (val), MomentsFeedSurface (val), PushedFeedSafeAreaProvider (val), View (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), Constants (val), CreationFlowScreen (val)
    -- upvalues: FTUXEducationScreen (val), MomentsHostShell (val), FFlagMomentsAvatarLookTryOn (val)
    -- types: a1: table
    local v1, v2
    local u4 = React.useRef(nil)
    local v3 = React.useRef(nil)

    if v3.current == nil then
        v3.current = createMomentsStore()
    end

    local current = v3.current
    local v4 = React.useRef(nil)

    if v4.current == nil and FFlagEnableArgus then
        v4.current = createSignalTracker()
    end

    local current_2 = v4.current
    local feedKind = a1.feedKind
    local targetUserId = a1.targetUserId
    local initialIndex = a1.initialIndex
    local initialMomentId = if not FFlagMomentsOptimisticProfilePending then nil else a1.initialMomentId
    local v5 = useCreationEntry({manageTabBarVisibility = false})
    local v6 = useUploadHost({onExit = v5.onExitCreation, captureSource = v5.captureSource})
    local onCreatePressed = if v5 == nil then nil else v5.onCreatePressed
    local v7 = {onCreatePressed}
    local u52 = React.useCallback(
        function() -- Line: 170; upvalues: onCreatePressed (val), logCreateIntent (upval), FunnelEventNames (upval)
            if onCreatePressed ~= nil then
                logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)
                onCreatePressed()
            end
        end,
        v7
    )
    local isCreationEnabled = (useMomentsGating()).isCreationEnabled
    local u61 = false

    if feedKind == ImmersiveFeedKind.Trending then
        u61 = isCreationEnabled
    end

    local isCreating = u61

    if isCreating then
        isCreating = false

        if v5 ~= nil then
            isCreating = v5.isCreating
        end
    end

    local showFtux = u61

    if showFtux then
        showFtux = false

        if v5 ~= nil then
            showFtux = v5.showFtux
        end
    end

    local deepLinkedMomentId = a1.deepLinkedMomentId
    local deepLinkedMomentTargetIdType = a1.deepLinkedMomentTargetIdType
    local v8 = React.useRef(nil)

    if deepLinkedMomentId ~= nil then
        local v9 = ("%*:%*"):format(deepLinkedMomentId, (tostring(deepLinkedMomentTargetIdType)))

        if v8.current ~= v9 then
            GetDeepLinkStore().setDeepLinkedMoment(deepLinkedMomentId, deepLinkedMomentTargetIdType)

            v8.current = v9
        end
    end

    local statsFeedItemId = if not FFlagMomentsStatsDeepLink then
        nil
    else
        if feedKind ~= ImmersiveFeedKind.User then nil else a1.statsFeedItemId
    local u114 = if not FFlagMomentsStatsDeepLink then nil else React.useRef(nil)

    if u114 ~= nil then
        u114.current = a1.onStatsMomentUnavailable
    end

    if FFlagMomentsStatsDeepLink then
        v1 = {statsFeedItemId}
        React.useEffect(
            function() -- Line: 210; upvalues: statsFeedItemId (val), GetDeepLinkStore (upval)
                if statsFeedItemId == nil then
                    return nil
                end

                local u3 = GetDeepLinkStore()
                u3.setPendingStatsFeedItemId(statsFeedItemId)

                return function() -- Line: 216; upvalues: u3 (val), statsFeedItemId (upval)
                    if (u3.getPendingStatsFeedItemId(false)) == statsFeedItemId then
                        u3.setPendingStatsFeedItemId(nil)
                    end
                end
            end,
            v1
        )
    end

    local u134 = if statsFeedItemId == nil then
        nil
    else
        function() -- Line: 225; upvalues: GetDeepLinkStore (upval), u114 (val)
            GetDeepLinkStore().setPendingStatsFeedItemId(nil)

            local current = if u114 == nil then nil else u114.current

            if current ~= nil then
                current()
            end
        end
    local v10 = {feedKind, targetUserId, initialIndex, initialMomentId, current, current_2}

    if FFlagMomentsStatsDeepLink then
        table.insert(v10, statsFeedItemId or false)
    end

    v1 = React.useMemo(
        function()
            -- Line: 242
            -- upvalues: feedKind (val), ImmersiveFeedKind (upval), createUserMomentsFeedSource (upval)
            -- upvalues: targetUserId (val), initialIndex (val), initialMomentId (val), statsFeedItemId (val)
            -- upvalues: u134 (val), isStudio (upval), GetFFlagArgusStudioMockFeed (upval), createMockFeedSource (upval)
            -- upvalues: createMomentsFeedSource (upval), current (val), current_2 (val)
            if feedKind == ImmersiveFeedKind.User then
                return createUserMomentsFeedSource(
                    targetUserId or 0,
                    {
                        initialIndex = initialIndex,
                        initialMomentId = initialMomentId,
                        statsFeedItemId = statsFeedItemId,
                        onStatsTargetUnavailable = u134,
                    }
                )
            end

            if isStudio() and GetFFlagArgusStudioMockFeed() then
                return createMockFeedSource()
            end

            return createMomentsFeedSource(
                current.getMomentsSessionId,
                {signalTracker = current_2}
            )
        end,
        v10
    )
    local v11 = {feedKind, current, current_2}
    local v12 = React.useMemo(
        function()
            -- Line: 259
            -- upvalues: feedKind (val), ImmersiveFeedKind (upval), FFlagEnableArgus (upval)
            -- upvalues: createRecommendationTelemetry (upval), current (val), current_2 (val), MomentsFeedType (upval)
            if feedKind == ImmersiveFeedKind.Trending and FFlagEnableArgus then
                return createRecommendationTelemetry({
                    getMomentsSessionId = current.getMomentsSessionId,
                    signalTracker = current_2,
                    feedType = MomentsFeedType.Trending,
                })
            end

            return nil
        end,
        v11
    )
    local sessionSource = a1.sessionSource
    local v13 = {sessionSource, current}

    React.useEffect(
        function()
            -- Line: 276
            -- upvalues: current (val), sessionSource (val), Moments (upval), logMomentsLayerExposure (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), Analytics (upval)
            current.setSessionSource(sessionSource)

            if require(Moments.Flags.FFlagMomentsCTAIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsCTAIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsCreatorAttributionIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsCreatorAttributionIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsFeedIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsFeedIxpLayer))
            end

            if require(Moments.Flags.FFlagMomentsReactionsIxpEnabled) then
                logMomentsLayerExposure(require(Moments.Flags.FStringMomentsReactionsIxpLayer))
            end

            fireAnalyticsEvent(
                EventNames.TapMomentsTab,
                {
                    moments_session_id = current.getMomentsSessionId(false),
                    source = sessionSource,
                }
            )

            Analytics.reportMomentsSessionStarted(sessionSource)

            local u68 = Analytics.createMomentsSessionHeartbeat()

            if u68 ~= nil then
                u68.start(sessionSource)
            end

            return function()
                -- Line: 304
                -- upvalues: u68 (val), current (upval), fireAnalyticsEvent (upval), EventNames (upval)
                -- upvalues: sessionSource (upval), Analytics (upval)
                if u68 ~= nil then
                    u68.stop()
                end

                local v1 = os.clock() - current.getSessionStartTime(false)
                fireAnalyticsEvent(
                    EventNames.MomentsSessionEnded,
                    {
                        moments_session_id = current.getMomentsSessionId(false),
                        source = sessionSource,
                        duration_seconds = tostring((math.floor(v1))),
                    }
                )

                Analytics.reportMomentsSessionEnded(sessionSource)
            end
        end,
        v13
    )

    v11 = useNavigationFocus()
    local v14 = useSignalState(feedPlaybackSuspension.getSuspended)
    v13 = useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)
    local v15 = useSignalState(reportModalCovering.getCovering)
    local v16 = false

    if FFlagMomentsPersonalizedRecommendationsEntryPoint then
        v16 = useSignalState(accountSettingsCovering.getCovering)
    end

    local u316 = React.useCallback(
        function(a1) -- Line: 344; upvalues: u4 (val)
            local current = u4.current

            if current ~= nil then
                current.flushView(a1)
            end
        end,
        {}
    )

    if not FFlagMomentsCreateAvatarPosts then
        v2 = nil
    else
        local useCallback_3 = React.useCallback
        local v17 = {u316, a1.openAvatarMomentsCreation}
        v2 = useCallback_3(
            function()
                -- Line: 352
                -- upvalues: logCreateIntent (upval), FunnelEventNames (upval), FFlagMomentsNavigationEvent (upval)
                -- upvalues: u316 (val), NavigationDestinationType (upval), a1 (val)
                logCreateIntent(FunnelEventNames.CreationIntentSource.TopBar)

                if FFlagMomentsNavigationEvent then
                    u316(NavigationDestinationType.Create)
                end

                if a1.openAvatarMomentsCreation ~= nil then
                    a1.openAvatarMomentsCreation()
                end
            end,
            v17
        )
    end

    local u333 = if not FFlagMomentsCreateAvatarPosts then
        nil
    else
        if a1.openAvatarMomentsCreation == nil then nil else v2
    local u341 = React.useCallback(
        function(a1) -- Line: 366; upvalues: u4 (val)
            local current = u4.current

            if current ~= nil then
                current.refresh(a1)
            end
        end,
        {}
    )
    local u346 = nil

    if FFlagMomentsFlushDwellBeforeNavigation then
        u346 = useNavigation()
    end

    local v18 = {u346, u316}
    React.useEffect(
        function()
            -- Line: 378
            -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), u346 (ref), RoactNavigation (upval), u316 (val)
            if FFlagMomentsFlushDwellBeforeNavigation and u346 ~= nil and u346.addListener ~= nil then
                local u10 = u346.addListener(
                    RoactNavigation.Events.WillBlur,
                    function() -- Line: 383; upvalues: u316 (upval)
                        u316()
                    end
                )
                return function() -- Line: 386; upvalues: u10 (val)
                    u10.remove()
                end
            end

            return nil
        end,
        v18
    )

    local onBack = a1.onBack
    local v19 = {onBack, u316}
    local u369 = React.useCallback(
        function()
            -- Line: 392
            -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), u316 (val), FFlagMomentsNavigationEvent (upval)
            -- upvalues: NavigationDestinationType (upval), onBack (val)
            if FFlagMomentsFlushDwellBeforeNavigation then
                u316(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.Exit)
            end

            onBack()
        end,
        v19
    )
    local v20 = {u341}
    local u376 = React.useCallback(
        function()
            -- Line: 398
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), u341 (val), FFlagMomentsNavigationEvent (upval)
            -- upvalues: NavigationDestinationType (upval)
            fireAnalyticsEvent(EventNames.FeedHomeButtonPressed)
            u341(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.Trending)
        end,
        v20
    )
    local openOwnMoments = a1.openOwnMoments
    local v21 = {openOwnMoments, u316}
    local u384 = React.useCallback(
        function()
            -- Line: 403
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), openOwnMoments (val)
            -- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), u316 (val), FFlagMomentsNavigationEvent (upval)
            -- upvalues: NavigationDestinationType (upval)
            fireAnalyticsEvent(EventNames.MyCreationButtonPressed)

            if openOwnMoments ~= nil then
                if FFlagMomentsFlushDwellBeforeNavigation then
                    u316(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.MyMoments)
                end

                openOwnMoments()
            end
        end,
        v21
    )
    local u395 = u132

    if u395 then
        u395 = feedKind == ImmersiveFeedKind.Trending
    end

    local v22 = {
        u369,
        u61,
        u52,
        if not FFlagMomentsCreateAvatarPosts then nil else u333,
        u395,
        u376,
        u384,
    }
    v21 = React.useMemo(
        function()
            -- Line: 414
            -- upvalues: React (upval), MomentsBackHeader (upval), u369 (val), u61 (val), u52 (val)
            -- upvalues: FFlagMomentsCreateAvatarPosts (upval), u333 (val), u395 (val), u376 (val), u384 (val)
            return React.createElement(
                MomentsBackHeader,
                {
                    onBack = u369,
                    onCreatePressed = if not u61 then nil else u52,
                    onCreateAvatarMomentPressed = if not FFlagMomentsCreateAvatarPosts then nil else u333,
                    onNavigateToTrending = if not u395 then nil else u376,
                    onNavigateToMyMoments = if not u395 then nil else u384,
                }
            )
        end,
        v22
    )
    local Create = nil

    if FFlagMomentsNavigationEvent then
        Create = if not isCreating then
            if not v15 then nil else NavigationDestinationType.Report
        else
            NavigationDestinationType.Create
    end

    v22 = React.createElement(
        MomentsFeedSurface,
        {
            source = v1,
            telemetry = v12,
            inactiveDestination = Create,
            active = v11 and not v15 and not isCreating and not v16,
            playbackActive = v11 and not v14 and not v13 and not v15 and not isCreating and not v16,
            initialIndex = initialIndex,
            header = v21,
            controllerRef = u4,
        }
    )
    local v23 = React.createElement(PushedFeedSafeAreaProvider, nil, v22)
    local v24 = v23

    if u61 then
        v24 = React.createElement(
            View,
            {
                backgroundStyle = if not FFlagMomentsRenderAvatarPostsInFeed then nil else {Transparency = 1},
                tag = {
                    ["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
                    ["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed,
                },
            },
            {
                Feed = v23,
                CreationFlowOverlay = if not isCreating then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "size-full", ZIndex = Constants.DisplayOrder.Modals},
                        {
                            Screen = React.createElement(
                                CreationFlowScreen,
                                {host = v6}
                            ),
                        }
                    ),
                FtuxOverlay = if not showFtux then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "size-full", ZIndex = Constants.DisplayOrder.Modals},
                        {
                            Screen = React.createElement(
                                FTUXEducationScreen,
                                {onClose = v5.onExitFtux}
                            ),
                        }
                    ),
            }
        )
    end

    return (React.createElement(
        MomentsHostShell,
        {
            sessionStore = current,
            openProfile = a1.openProfile,
            openOwnMoments = a1.openOwnMoments,
            openMomentsFeedReport = a1.openMomentsFeedReport,
            openAvatarLookTryOn = if not FFlagMomentsAvatarLookTryOn then nil else a1.openAvatarLookTryOn,
            openMomentCommentReport = a1.openMomentCommentReport,
            openBlockUser = a1.openBlockUser,
        },
        v24
    ))
end)