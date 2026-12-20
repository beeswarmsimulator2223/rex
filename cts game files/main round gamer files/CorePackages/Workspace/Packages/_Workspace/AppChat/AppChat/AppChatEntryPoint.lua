-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatEntryPoint
-- Decompile time: 76.77 ms

local AppChat = script:FindFirstAncestor("AppChat")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)

require(AppChat.types)

local SharedFlags = require(Parent.SharedFlags)
local Logger_2 = require(Parent.Loggers).Logger
local Logger = require(AppChat.Logger)
local getRoactChatStackNavigator = require(AppChat.getRoactChatStackNavigator)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useHeaderBarHeight = Foundation.Hooks.useHeaderBarHeight
local u55 = nil
local u61 = nil
local u45 = not require(AppChat.Flags.getFFlagAppChatRemoveDynamicRequires)()
local usePageSideMargin = require(Parent.CollectionViews).usePageSideMargin

if not u45 then
    u55 = require(AppChat.Navigators.Compact.rootNavigator)
    u61 = require(AppChat.Navigators.Wide.rootNavigator)
end

local AnalyticsProvider = require(AppChat.LegacyAnalytics.AnalyticsProvider)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local LuaAppNavigationContextProvider = require(AppChat.LuaAppNavigationContextProvider)
local SetTabBarVisible = require(Parent.AppTabBarRodux).Actions.SetTabBarVisible
local RoactChatAnalyticsProvider = require(AppChat.Analytics.RoactChatAnalyticsProvider)
local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local UserInputService = game:GetService("UserInputService")
local memo = React.memo
local useCallback = React.useCallback
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useIsVoiceConnected = require(Parent.CrossExperienceVoice).Hooks.useIsVoiceConnected
local usePartyChatReactiveFeatureRestriction = require(AppChat.Hooks.usePartyChatReactiveFeatureRestriction)
local useRef = React.useRef
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useRobloxLocale = require(AppChat.Hooks.useRobloxLocale)
local FFlagAppChatReactivePaneLayoutOnRotation = SharedFlags.FFlagAppChatReactivePaneLayoutOnRotation
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local AppChatNetworking = require(Parent.AppChatNetworking)
local InteractionFeedback = require(Parent.InteractionFeedback)
local HapticFeedbackConfig = require(AppChat.Utils.HapticFeedback).HapticFeedbackConfig
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local fetchLatestConversationDetails = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local FFlagAppChatRefreshHistoryOnPush = SharedFlags.FFlagAppChatRefreshHistoryOnPush
local preparePushHistoryRefresh = if not FFlagAppChatRefreshHistoryOnPush then
    nil
else
    require(AppChat.Conversations.Thunks.preparePushHistoryRefresh)
local rootedChatDetailsNavigation = require(AppChat.Navigators.rootedChatDetailsNavigation)
local EnumScreens = require(script.Parent.EnumScreens)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local GetFFlagEnableCrossExpVoice = require(Parent.SharedFlags).GetFFlagEnableCrossExpVoice
local FFlagAppChatReactiveFeatureRestrictions = SharedFlags.FFlagAppChatReactiveFeatureRestrictions
local EnteredChatFromEntryPoint = require(AppChat.Actions.EnteredChatFromEntryPoint)
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local getFFlagFixChatsBottomInsetBackgroundColor = require(AppChat.Flags.getFFlagFixChatsBottomInsetBackgroundColor)
local FFlagAppChatFoundationHeaderBar = require(AppChat.Flags.FFlagAppChatFoundationHeaderBar)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local navigateWithOsaGate = require(AppChat.Utils.navigateWithOsaGate)
local FFlagAppChatShowOSAOnPageEntry = SharedFlags.FFlagAppChatShowOSAOnPageEntry
local FFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local FFlagLuaAppCompositionAppChat = SharedFlags.FFlagLuaAppCompositionAppChat
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetLastEntryPointStore = require(AppChat.Stores.GetLastEntryPointStore)
local NAV_BAR_WITH_FACEPILE_SIZE = (require(AppChat.Constants)).NAV_BAR_WITH_FACEPILE_SIZE
local u251 = {wideMode = false, notificationCount = 0, initialConversationId = "", logger = Logger_2}

function u251.setTabBarVisible() -- Line: 133
end

function u251.setInitialConversationId(a1) -- Line: 134
end

u251.chatPlacement = ChatPlacementContext.Enum.Unknown

local function useReactivePaneRestore(a1) -- Line: 147; upvalues: useRef (val), useCallback (val)
    local u8 = useRef(if not a1.parameters then nil else a1.parameters.conversationId)
    local v1 = {a1.setActiveConversationId}
    local v2 = useCallback(
        function(a1_2) -- Line: 151; upvalues: u8 (val), a1 (val)
            u8.current = a1_2
            local setActiveConversationId = a1.setActiveConversationId

            if setActiveConversationId then
                setActiveConversationId(a1_2)
            end
        end,
        v1
    )
    local u17 = useRef(a1.navigateToRootStack)
    u17.current = a1.navigateToRootStack
    v1 = useCallback(
        function(...) -- Line: 164; upvalues: u17 (val)
            local current = u17.current

            if current then
                current(...)
            end
        end,
        {}
    )

    return u8, v2, if not a1.navigateToRootStack then a1.navigateToRootStack else v1
end

function AppChatEntryPoint(a1)
    -- Line: 176
    -- upvalues: Cryo (val), u251 (val), ChatPlacementContext (val), FFlagAppChatReactiveFeatureRestrictions (val)
    -- upvalues: usePartyChatReactiveFeatureRestriction (val), useTokens (val), u45 (val), u55 (ref), AppChat (val)
    -- upvalues: u61 (ref), useSelector (val), useCallback (val), useSignalState (val), GetLastEntryPointStore (val)
    -- upvalues: useDispatch (val), useEffect (val), AppChatNetworking (val), Logger (val), useChatIsVisible (val)
    -- upvalues: FFlagAppChatReactivePaneLayoutOnRotation (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: useReactivePaneRestore (val), React (val), RoactNavigation (val), getRoactChatStackNavigator (val)
    -- upvalues: useRef (val), GetOverlayStore (val), EnumScreens (val), createConversation (val)
    -- upvalues: fetchLatestConversationDetails (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: FFlagAppChatShowOSAOnPageEntry (val), navigateWithOsaGate (val), rootedChatDetailsNavigation (val)
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val), preparePushHistoryRefresh (val), FFlagAppChatPerfTracking (val)
    -- upvalues: AppChatPerfTracker (val), EnteredChatFromEntryPoint (val), NavigateIntoChat (val)
    -- upvalues: useCurrentSquadParentChannelId (val), GetFFlagEnableCrossExpVoice (val), useIsVoiceConnected (val)
    -- upvalues: usePageSideMargin (val), FFlagLuaAppCompositionAppChat (val), FFlagAppChatFoundationHeaderBar (val)
    -- upvalues: useHeaderBarHeight (val), useStyle (val), SetTabBarVisible (val), UserInputService (val)
    -- upvalues: NAV_BAR_WITH_FACEPILE_SIZE (val), FFlagEnableHeaderBarButtonsUpdate (val)
    -- upvalues: FFlagChatPushUpsellPromptsEnabled (val), LuaAppNavigationContextProvider (val)
    -- upvalues: InteractionFeedback (val), HapticFeedbackConfig (val), LayerCollectorProvider (val)
    -- upvalues: useRobloxLocale (val), RbxAnalyticsService (val), AnalyticsProvider (val), AppTelemetryLayer (val)
    -- upvalues: getFFlagFixChatsBottomInsetBackgroundColor (val), RoactChatAnalyticsProvider (val)
    local navigateToRootStack, setActiveConversationId, v1, v2, v3, v4
    local u6 = Cryo.Dictionary.join(u251, a1)
    local u10 = ChatPlacementContext.isPlacementInExperience(u6.chatPlacement)

    if FFlagAppChatReactiveFeatureRestrictions then
        usePartyChatReactiveFeatureRestriction(u6.isVisible and not u10)
    end

    local v5 = useTokens()

    if u45 then
        u55 = require(AppChat.Navigators.Compact.rootNavigator)
        u61 = require(AppChat.Navigators.Wide.rootNavigator)
    end

    local localUserId = useSelector(
        useCallback(
            function(a1) -- Line: 191
                return a1.LocalUserId
            end,
            {}
        )
    )

    if not localUserId then
        localUserId = u6.localUserId
    end

    local v6 = useSelector(
        useCallback(
            function(a1) -- Line: 194
                return a1.GlobalGuiInset
            end,
            {}
        )
    )
        or {bottom = 0}
    local u55_2 = useSignalState(GetLastEntryPointStore(false).getLastEntryPoint)
    local u57 = useDispatch()
    local v7 = {u57, localUserId, u10}

    useEffect(
        function() -- Line: 201; upvalues: u57 (val), AppChatNetworking (upval), u10 (val), Logger (upval)
            (u57((AppChatNetworking.rodux.GetChatLandingModal.API(u10)))):catch(function(a1)
                -- Line: 202
                -- upvalues: Logger (upval)
                Logger:warning("Error in GetChatLandingModal request. Error: {}", (tostring(a1)))
            end)
        end,
        v7
    )

    local v8 = useChatIsVisible()
    local v9 = FFlagAppChatReactivePaneLayoutOnRotation or FFlagKeepSideSheetOpenBesideMenu and u10
    local u77 = nil

    if not v9 then
        setActiveConversationId = u6.setActiveConversationId
        navigateToRootStack = u6.navigateToRootStack
    else
        v1, v2, v3 = useReactivePaneRestore(u6)
        u77 = v1
        setActiveConversationId = v2
        navigateToRootStack = v3
    end

    local useMemo = React.useMemo
    v3 = {
        u6.wideMode,
        u61,
        u55,
        navigateToRootStack,
        u6.androidBackButtonSignal,
        u6.androidBackButtonConnection,
        u77,
    }
    v1 = useMemo(
        function()
            -- Line: 225
            -- upvalues: RoactNavigation (upval), getRoactChatStackNavigator (upval), u6 (val), u61 (upval), u55 (upval)
            -- upvalues: navigateToRootStack (ref), u77 (ref)
            local v1 = getRoactChatStackNavigator
            local v2 = RoactNavigation.createAppContainer(v1(u6.wideMode and u61 or u55, navigateToRootStack, u6.androidBackButtonSignal, u6.androidBackButtonConnection))

            return {
                container = v2,
                restoreParameters = if not u77 or not u77.current then nil else {conversationId = u77.current},
            }
        end,
        v3
    )
    v2 = useRef(nil)

    if not FFlagAppChatReactivePaneLayoutOnRotation and not u10 and v2.current == nil then
        v2.current = RoactNavigation.createAppContainer(getRoactChatStackNavigator(u6.wideMode and u61 or u55, u6.navigateToRootStack, u6.androidBackButtonSignal, u6.androidBackButtonConnection))
    end

    local current = if u10 then
        v1.container
    else
        if not FFlagAppChatReactivePaneLayoutOnRotation then v2.current else v1.container
    local u149 = useRef(false)
    local u152 = useRef(nil)
    local u155 = useRef(function(...) -- Line: 276
    end)
    local v10 = {u6.logger}

    useEffect(
        function() -- Line: 278; upvalues: u6 (val), Logger (upval)
            if u6.logger then
                Logger:setParent(u6.logger)
            end
        end,
        v10
    )

    v10 = {u149, u155}
    local u169 = useCallback(
        function(a1) -- Line: 284; upvalues: u149 (val), u155 (val)
            if not u149.current then
                return
            end

            if u155.current then
                u155.current(a1)
            end
        end,
        v10
    )
    local navigateToLuaAppPages = u6.navigateToLuaAppPages
    local v11 = {navigateToLuaAppPages}

    useEffect(
        function() -- Line: 295; upvalues: GetOverlayStore (upval), navigateToLuaAppPages (val), EnumScreens (upval)
            GetOverlayStore(false).setOverlayDefaultProps({
                onViewUserProfile = if not navigateToLuaAppPages then
                    nil
                else
                    navigateToLuaAppPages[EnumScreens.ViewUserProfile],
            })
        end,
        v11
    )

    local u179 = useCallback(
        function(a1) -- Line: 304; upvalues: RoactNavigation (upval), EnumScreens (upval)
            return RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1}})
        end,
        {}
    )
    local v12 = {u6.wideMode}
    local u184 = useCallback(
        function(a1, a2) -- Line: 312; upvalues: RoactNavigation (upval), EnumScreens (upval), u6 (val)
            local v1 = {
                RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1}}),
                (RoactNavigation.Actions.navigate({
                    routeName = EnumScreens.SquadLobby,
                    params = {conversationId = a1, extraParams = a2},
                })),
            }

            if u6.wideMode then
                return RoactNavigation.Actions.navigate({
                    routeName = EnumScreens.ChatLanding,
                    params = {conversationId = a1},
                    action = RoactNavigation.StackActions.reset({index = 2, actions = v1}),
                })
            end

            table.insert(
                v1,
                1,
                (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatLanding}))
            )

            return RoactNavigation.Actions.navigate({
                routeName = EnumScreens.ChatLandingStack,
                params = {conversationId = a1},
                action = RoactNavigation.StackActions.reset({index = 3, actions = v1}),
            })
        end,
        v12
    )
    local v13 = {u57}
    local u196 = useCallback(
        function(a1) -- Line: 361; upvalues: u57 (val), createConversation (upval)
            return u57(
                createConversation(
                    "one_to_one",
                    {a1}
                )
            )
        end,
        v13
    )
    local v14 = {u57}
    local u201 = useCallback(
        function(a1) -- Line: 365; upvalues: u57 (val), fetchLatestConversationDetails (upval); types: a1: string
            return u57(fetchLatestConversationDetails(a1))
        end,
        v14
    )
    local v15 = {
        u155,
        u196,
        u57,
        u201,
        u179,
        u184,
        u6.updateExternalNavigationForScreen,
        u6.wideMode,
    }
    v13 = useCallback(
        function(a1)
            -- Line: 370
            -- upvalues: u155 (val), u6 (val), GetFFlagIsSquadEnabled (upval), Cryo (upval)
            -- upvalues: FFlagAppChatShowOSAOnPageEntry (upval), navigateWithOsaGate (upval), u57 (val), u184 (val)
            -- upvalues: EnumScreens (upval), rootedChatDetailsNavigation (upval), u201 (val), RoactNavigation (upval)
            -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval), preparePushHistoryRefresh (upval)
            -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval), u179 (val), Logger (upval)
            -- upvalues: u196 (val)
            -- types: a1: function
            u155.current = a1

            if not u6.updateExternalNavigationForScreen then
                return function() -- Line: 373; upvalues: u155 (upval)
                    u155.current = nil
                end
            end

            local updateExternalNavigationForScreen = u6.updateExternalNavigationForScreen

            if GetFFlagIsSquadEnabled() then
                updateExternalNavigationForScreen(
                    function(a1_2)
                        -- Line: 380
                        -- upvalues: Cryo (upval), FFlagAppChatShowOSAOnPageEntry (upval), navigateWithOsaGate (upval)
                        -- upvalues: u57 (upval), a1 (val), u184 (upval)
                        local conversationId = a1_2.conversationId
                        local u7 = Cryo.Dictionary.omit(a1_2, "conversationId")

                        if FFlagAppChatShowOSAOnPageEntry then
                            navigateWithOsaGate({
                                requireMultiUserForU13 = true,
                                conversationId = conversationId,
                                dispatch = u57,
                                onAccepted = function()
                                    -- Line: 387
                                    -- upvalues: a1 (upval), u184 (upval), conversationId (val), u7 (val)
                                    a1(u184(conversationId, u7))
                                end,
                            })
                            return
                        end

                        a1(u184(conversationId, u7))
                    end,
                    EnumScreens.SquadLobby
                )
            end

            updateExternalNavigationForScreen(
                function(a1_2)
                    -- Line: 398
                    -- upvalues: rootedChatDetailsNavigation (upval), a1 (val), u57 (upval), u201 (upval)
                    -- upvalues: RoactNavigation (upval), EnumScreens (upval)
                    if not a1_2
                        or not a1_2.conversationId
                        or rootedChatDetailsNavigation.tryNavigateToRootedChatDetails(
                            {callback = a1, dispatch = u57, fetchLatestConversationDetails = u201},
                            a1_2
                        ) then
                        return
                    end

                    a1(
                        RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatDetails, params = a1_2})
                    )
                end,
                EnumScreens.ChatDetails
            )

            updateExternalNavigationForScreen(
                function(a1_2)
                    -- Line: 420
                    -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval), u57 (upval)
                    -- upvalues: preparePushHistoryRefresh (upval), FFlagAppChatShowOSAOnPageEntry (upval)
                    -- upvalues: navigateWithOsaGate (upval), FFlagAppChatPerfTracking (upval)
                    -- upvalues: AppChatPerfTracker (upval), a1 (val), u179 (upval), u201 (upval), Logger (upval)
                    -- upvalues: u196 (upval)
                    local conversationId = a1_2

                    if conversationId then
                        conversationId = a1_2.conversationId
                    end

                    if not conversationId then
                        local userId = a1_2

                        if userId then
                            userId = a1_2.userId
                        end

                        if not userId then
                            return
                        end

                        spawn(function()
                            -- Line: 480
                            -- upvalues: u196 (upval), userId (val), FFlagAppChatPerfTracking (upval)
                            -- upvalues: AppChatPerfTracker (upval), Logger (upval)
                            -- upvalues: FFlagAppChatShowOSAOnPageEntry (upval), navigateWithOsaGate (upval)
                            -- upvalues: u57 (upval), a1 (upval), u179 (upval)
                            ((u196(userId)):andThen(function(a1_2)
                                -- Line: 482
                                -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
                                -- upvalues: Logger (upval), userId (upval), FFlagAppChatShowOSAOnPageEntry (upval)
                                -- upvalues: navigateWithOsaGate (upval), u57 (upval), a1 (upval), u179 (upval)
                                if FFlagAppChatPerfTracking then
                                    AppChatPerfTracker.start(
                                        AppChatPerfTracker.Events.ChatConversationTTI,
                                        {conversationId = a1_2.id}
                                    )
                                end

                                Logger:info("Successfully fetched conversation details for userId {} for external navigation", userId)

                                if FFlagAppChatShowOSAOnPageEntry then
                                    navigateWithOsaGate({
                                        conversationId = a1_2.id,
                                        dispatch = u57,
                                        onAccepted = function() -- Line: 496; upvalues: a1 (upval), u179 (upval), a1_2 (val)
                                            a1(u179(a1_2.id))
                                        end,
                                    })
                                    return
                                end

                                a1(u179(a1_2.id))
                            end)):catch(function(a1) -- Line: 504; upvalues: Logger (upval)
                                Logger:warning("Error in CreateConversation request before navigate to conversation. error: {}", (tostring(a1)))
                            end)
                        end)

                        return
                    end

                    local u12 = if not FFlagAppChatRefreshHistoryOnPush then
                        nil
                    else
                        if not a1_2.isPushNotification then
                            nil
                        else
                            u57(preparePushHistoryRefresh(conversationId))

                    if FFlagAppChatShowOSAOnPageEntry then
                        navigateWithOsaGate({
                            conversationId = conversationId,
                            dispatch = u57,
                            afterAcceptedWithDetails = if not FFlagAppChatRefreshHistoryOnPush then nil else u12,
                            onAccepted = function()
                                -- Line: 432
                                -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
                                -- upvalues: conversationId (val), a1 (upval), u179 (upval)
                                if FFlagAppChatPerfTracking then
                                    AppChatPerfTracker.start(
                                        AppChatPerfTracker.Events.ChatConversationTTI,
                                        {conversationId = conversationId}
                                    )
                                end

                                a1(u179(conversationId))
                            end,
                        })
                        return
                    end

                    if FFlagAppChatPerfTracking then
                        AppChatPerfTracker.start(
                            AppChatPerfTracker.Events.ChatConversationTTI,
                            {conversationId = conversationId}
                        )
                    end

                    ;((u201(conversationId)):andThen(function(a1_2)
                        -- Line: 449
                        -- upvalues: Logger (upval), conversationId (val), a1 (upval), u179 (upval)
                        -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval), u12 (val)
                        Logger:info("Successfully fetched conversation details for conversationId {} for external navigation", conversationId)
                        a1(u179(conversationId))

                        if FFlagAppChatRefreshHistoryOnPush and u12 and a1_2 then
                            u12()
                        end
                    end)):catch(function(a1)
                        -- Line: 459
                        -- upvalues: Logger (upval), FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
                        -- upvalues: conversationId (val)
                        Logger:warning("Error in fetchLatestConversationDetails request before navigate to conversation. error: {}", (tostring(a1)))

                        if FFlagAppChatPerfTracking then
                            AppChatPerfTracker.cancel(
                                AppChatPerfTracker.Events.ChatConversationTTI,
                                {conversationId = conversationId}
                            )
                        end
                    end)
                end,
                EnumScreens.ChatConversation
            )

            updateExternalNavigationForScreen(
                function(a1_2)
                    -- Line: 514
                    -- upvalues: a1 (val), RoactNavigation (upval), EnumScreens (upval), u6 (upval)
                    a1(
                        RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatLanding, params = a1_2})
                    )

                    if u6.wideMode then
                        a1(
                            RoactNavigation.Actions.navigate({routeName = EnumScreens.EmptyConversation})
                        )
                    end
                end,
                EnumScreens.ChatLanding
            )

            return function()
                -- Line: 526
                -- upvalues: updateExternalNavigationForScreen (val), EnumScreens (upval)
                -- upvalues: GetFFlagIsSquadEnabled (upval), u155 (upval)
                updateExternalNavigationForScreen(nil, EnumScreens.ChatLanding)
                updateExternalNavigationForScreen(nil, EnumScreens.ChatDetails)
                updateExternalNavigationForScreen(nil, EnumScreens.ChatConversation)

                if GetFFlagIsSquadEnabled() then
                    updateExternalNavigationForScreen(nil, EnumScreens.SquadLobby)
                end

                u155.current = nil
            end
        end,
        v15
    )
    local v16 = {u152, u169}
    local u219 = useCallback(
        function(a1) -- Line: 549; upvalues: u152 (val), u169 (val)
            if u152.current then
                u152.current:disconnect()

                u152.current = nil
            end

            if a1 then
                u152.current = a1:connect(u169)
            end
        end,
        v16
    )

    useEffect(
        function()
            -- Line: 561
            -- upvalues: u149 (val), u219 (val), u6 (val), u57 (val), EnteredChatFromEntryPoint (upval)
            u149.current = true
            u219(u6.rnBypassActionSignal)

            return function()
                -- Line: 565
                -- upvalues: u149 (upval), u219 (upval), u57 (upval), EnteredChatFromEntryPoint (upval)
                u149.current = false
                u219(nil)
                u57(EnteredChatFromEntryPoint())
            end
        end,
        {}
    )

    local v17 = {u57, localUserId, u6.initialConversationId, u6.setInitialConversationId}
    useEffect(
        function()
            -- Line: 574
            -- upvalues: u6 (val), u10 (val), u57 (val), NavigateIntoChat (upval), EnumScreens (upval)
            -- upvalues: localUserId (val)
            if u6.initialConversationId and u6.initialConversationId ~= "" and u10 then
                u57(
                    NavigateIntoChat({
                        screen = EnumScreens.ChatConversation,
                        params = {userId = localUserId, conversationId = u6.initialConversationId},
                    })
                )

                u6.setInitialConversationId("")
            end

            return function() -- Line: 583
            end
        end,
        v17
    )

    v17 = {u57, u10, u6.requestedRoute, u6.clearRequestedRoute}
    useEffect(
        function() -- Line: 586; upvalues: u6 (val), u10 (val), u57 (val), NavigateIntoChat (upval)
            if u6.requestedRoute and u10 then
                u57(NavigateIntoChat(u6.requestedRoute))

                if u6.clearRequestedRoute then
                    u6.clearRequestedRoute()
                end
            end

            return function() -- Line: 594
            end
        end,
        v17
    )

    local u255 = nil
    local u260 = nil

    if GetFFlagIsSquadEnabled() then
        u255 = useCurrentSquadParentChannelId()

        if GetFFlagEnableCrossExpVoice() then
            u260 = useIsVoiceConnected()
        end
    end

    useEffect(
        function()
            -- Line: 612
            -- upvalues: GetFFlagIsSquadEnabled (upval), u10 (val), u6 (val), u255 (ref)
            -- upvalues: GetFFlagEnableCrossExpVoice (upval), u260 (ref), u57 (val), NavigateIntoChat (upval)
            -- upvalues: EnumScreens (upval), localUserId (val)
            if GetFFlagIsSquadEnabled()
                and u10
                and u6.initialConversationId == ""
                and u6.requestedRoute == nil
                and u255 then
                if GetFFlagEnableCrossExpVoice() and u260 then
                    u57(
                        NavigateIntoChat({
                            screen = EnumScreens.SquadLobby,
                            params = {userId = localUserId, conversationId = u255},
                        })
                    )
                    return
                end

                u57(
                    NavigateIntoChat({
                        screen = EnumScreens.ChatConversation,
                        params = {userId = localUserId, conversationId = u255},
                    })
                )
            end
        end,
        {}
    )

    local v18 = {u6.rnBypassActionSignal, u219}
    useEffect(
        function() -- Line: 634; upvalues: u219 (val), u6 (val)
            u219(u6.rnBypassActionSignal)
        end,
        v18
    )

    local u283 = usePageSideMargin(current.current, FFlagLuaAppCompositionAppChat)
    local v19 = {u283, u10}
    local u290 = React.useMemo(
        function() -- Line: 639; upvalues: u10 (val), u283 (val)
            return {
                default = 12,
                outer = if not u10 then u283 else 12,
                inner = if not u10 then u283 else 12,
            }
        end,
        v19
    )
    v18 = if not FFlagAppChatFoundationHeaderBar then nil else useHeaderBarHeight()
    v19 = useStyle()
    local v20 = {u57}
    local v21 = useCallback(
        function(a1) -- Line: 652; upvalues: u57 (val), SetTabBarVisible (upval)
            u57(SetTabBarVisible(a1))
        end,
        v20
    )
    local u327 = if not FFlagAppChatFoundationHeaderBar then
        math.max(UserInputService.NavBarSize.Y, if not v5 then NAV_BAR_WITH_FACEPILE_SIZE else v5.Size.Size_1400)
    else
        v18
    local Size_100 = if not FFlagEnableHeaderBarButtonsUpdate then nil else v5.Size.Size_100
    local renderChatLandingPrompts = if not FFlagChatPushUpsellPromptsEnabled then
        nil
    else
        u6.renderChatLandingPrompts

    local function createScreenProps()
        -- Line: 662
        -- upvalues: u6 (val), u327 (val), u10 (val), u290 (val), Size_100 (val), u10 (val)
        -- upvalues: renderChatLandingPrompts (val)
        return {
            navigateToLuaAppPages = u6.navigateToLuaAppPages,
            topBarHeight = u327,
            wideMode = u6.wideMode,
            isInExperience = u10,
            isVisible = u6.isVisible,
            notificationCount = u6.notificationCount,
            appChatOuterPadding = u290.outer,
            appChatInnerPadding = u290.inner,
            appChatDefaultPadding = u290.default,
            topBarUtilityIconSideMargin = Size_100,
            showSearchRow = u10,
            navigateToRootStack = u6.navigateToRootStack,
            navigateToAddFriends = u6.navigateToAddFriends,
            renderChatLandingPrompts = renderChatLandingPrompts,
        }
    end

    local v22 = if not FFlagAppChatFoundationHeaderBar then
        createScreenProps()
    else
        React.useMemo(
            createScreenProps,
            {
                u6.navigateToLuaAppPages,
                u327,
                u6.wideMode,
                u10,
                u6.isVisible,
                u6.notificationCount,
                u290,
                Size_100,
                u10,
                u6.navigateToRootStack,
                u6.navigateToAddFriends,
                renderChatLandingPrompts,
            }
        )
    local createElement = React.createElement
    local v23 = {externalDispatchConnector = v13}
    local restoreParameters = if not v9 then u6.parameters else v1.restoreParameters
    v23.parameters = restoreParameters
    v23.setActiveConversationId = setActiveConversationId
    v23.setBackButtonEnabled = u6.setBackButtonEnabled
    v23.setTabBarVisible = v21
    v23.chatIsVisible = v8
    v23.screenProps = v22
    local v24 = createElement(current, v23)
    v24 = React.createElement(
        LuaAppNavigationContextProvider,
        {navigateToLuaAppPages = u6.navigateToLuaAppPages, dispatch = u57},
        {navigation = v24}
    )
    local useMemo_4 = React.useMemo
    local v25 = {u6.chatPlacement}
    v24 = React.createElement(
        ChatPlacementContext.Provider,
        {
            value = useMemo_4(
                function() -- Line: 718; upvalues: u6 (val)
                    return {chatPlacement = u6.chatPlacement}
                end,
                v25
            ),
        },
        {navigation = v24}
    )
    v24 = React.createElement(
        InteractionFeedback.InteractionFeedbackContext.Provider,
        {value = HapticFeedbackConfig},
        {navigation = v24}
    )

    if not u10 then
        v24 = React.createElement(
            LayerCollectorProvider,
            {},
            {navigation = v24}
        )
    end

    local u512 = useRobloxLocale()
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
    local u522 = if not GetFFlagIsSquadEnabled() then
        nil
    else
        useSelector(function(a1) -- Line: 745
            local Squad = a1.Squad
                and a1.Squad.Squad and a1.Squad.Squad.currentSquad

            if Squad and Squad.squadId then
                return Squad.squadId
            end

            return nil
        end)
    local useMemo_5 = React.useMemo
    local v26 = {u512, u55_2, localUserId, PlaySessionId, u522, u6.chatPlacement}
    local v27 = useMemo_5(
        function()
            -- Line: 750
            -- upvalues: u512 (val), u55_2 (val), localUserId (val), PlaySessionId (val), u522 (val), u6 (val)
            return {
                context = "platformChat",
                locale = u512,
                entryPoint = u55_2 or "unknown",
                userId = localUserId,
                playSessionId = PlaySessionId,
                currentSquadId = u522,
                placement = u6.chatPlacement,
            }
        end,
        v26
    )
    local createElement_6 = React.createElement
    local v28 = {}
    local createElement_7 = React.createElement
    local Provider_3 = AppTelemetryLayer.Provider
    local v29 = {navigation = v24}

    if not (0 < v6.bottom) then
        v4 = nil
    else
        local createElement_8 = React.createElement
        local v30 = {BorderSizePixel = 0, ZIndex = 3}
        local Color = if not getFFlagFixChatsBottomInsetBackgroundColor() then
            v19.Theme.NavigationBar.Color
        else
            v19.Theme.BackgroundDefault.Color
        v30.BackgroundColor3 = Color
        local Transparency = if not getFFlagFixChatsBottomInsetBackgroundColor() then
            v19.Theme.NavigationBar.Transparency
        else
            v19.Theme.BackgroundDefault.Transparency
        v30.BackgroundTransparency = Transparency
        v30.Position = UDim2.new(0, 0, 1, 0)
        v30.Size = UDim2.new(1, 0, 0, v6.bottom)
        v4 = createElement_8("Frame", v30)
    end

    v29.BottomInsetBackground = v4
    v28.telemetry = createElement_7(
        Provider_3,
        {value = v27},
        v29
    )
    local v31 = createElement_6(
        AnalyticsProvider,
        {localUserId = localUserId, entryPoint = u55_2},
        v28
    )

    if FFlagAppChatPerfTracking then
        v28 = {u6.chatPlacement, u55_2, u522}
        useEffect(
            function() -- Line: 788; upvalues: AppChatPerfTracker (upval), u6 (val), u55_2 (val), u522 (val)
                AppChatPerfTracker.setSharedContext({
                    placement = u6.chatPlacement,
                    entryPoint = u55_2,
                    hasActiveParty = u522 ~= nil,
                })
            end,
            v28
        )
    end

    return (React.createElement(
        RoactChatAnalyticsProvider,
        {entryPoint = u55_2},
        {v31}
    ))
end

return (memo(AppChatEntryPoint))