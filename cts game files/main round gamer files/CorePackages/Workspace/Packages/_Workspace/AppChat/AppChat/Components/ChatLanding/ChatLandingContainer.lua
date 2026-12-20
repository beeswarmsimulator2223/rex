-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingContainer
-- Decompile time: 235.03 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local AppNavBar = require(Parent.AppNavBar)
local VisibilityControl = AppNavBar.VisibilityControl
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Components = require(Parent.FriendsLanding.Components)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local SharedFlags = require(Parent.SharedFlags)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local UIBlox = require(Parent.UIBlox)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useNavigation = require(Parent.Navigation).useNavigation
local usePrevious = require(Parent.RoactUtils).Hooks.usePrevious
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ChatLoadingContainer = require(script.Parent.ChatLoading.ChatLoadingContainer)
local ChatLandingTelemetryEvents = require(script.Parent.ChatLandingTelemetryEvents)
local ConversationGroupsEntryContainer = require(script.Parent.ConversationGroupsEntryContainer)
local ConversationListWithTopBar = require(script.Parent.ConversationListWithTopBar)
local u107 = (require(script.Parent.Logger)):new(script.Name)
local NoConversationsLanding = require(script.Parent.NoConversationsLanding)
local mapDispatchToProps = require(script.Parent.mapDispatchToProps)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local compose = require(AppChat.SocialLibraries).RoduxTools.compose
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local CreateConversationError = require(AppChat.Analytics.Enums.CreateConversationError)
local EmptyStateType = require(AppChat.Analytics.Enums.EmptyStateType)
local EnumScreens = require(AppChat.EnumScreens)
local EventNames = require(AppChat.Analytics.EventNames)
local fetchConversationsByPage = require(AppChat.Conversations.Thunks.fetchConversationsByPage)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local RoactPaginator = require(AppChat.SocialLibraries).RoactPaginator
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local useAppChatIsWideMode = require(AppChat.Hooks.useAppChatIsWideMode)
local useIsAppLoaded = require(AppChat.Hooks.useIsAppLoaded)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useChatSettingsRetrievalStatus = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useIsChatEnabledFromReason = require(AppChat.Hooks.useIsChatEnabledFromReason)
local useAnalytics_2 = require(AppChat.Analytics.useAnalytics)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatServerSideConversationSearch)
local FFlagAppChatSearchSendPlacement = require(AppChat.Flags.FFlagAppChatSearchSendPlacement)
local FFlagAppChatSkipSearchWhenChatDisabled = require(AppChat.Flags.FFlagAppChatSkipSearchWhenChatDisabled)
local useCallback = React.useCallback
local useEffect = React.useEffect
local IsVRAppBuild = AppCommonLib.IsVRAppBuild
local useTokens = Foundation.Hooks.useTokens
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local NoFriendsView = Components.NoFriendsView
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableScrollAwayContentScrollableFix = SharedFlags.FFlagEnableScrollAwayContentScrollableFix
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local FFlagSignalsNavDeferProjection = SharedFlags.FFlagSignalsNavDeferProjection
local useSignalsEffect = if not FFlagSignalsNavDeferProjection then
    nil
else
    require(Parent.RobloxAppHooks).useSignalsEffect
local isChatVisible = if not FFlagSignalsNavDeferProjection then
    nil
else
    require(AppChat.Utils.getIsChatVisibleNow).isChatVisible
local getFFlagChatTabHideGroupsLinkOnVR = require(AppChat.Flags.getFFlagChatTabHideGroupsLinkOnVR)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local SquadQuickStartExperimentation = require(Parent.SocialExperiments).SquadQuickStartExperimentation
local useCanAccessParty = require(Parent.Squads.useCanAccessParty)
local useConversationList = require(AppChat.Hooks.useConversationList)
local useConversationSearchListProps = require(AppChat.Hooks.useConversationSearchListProps)
local useChatSearchSession = require(AppChat.Hooks.useChatSearchSession)
local FFlagAppChatSearchSessionTelemetry = require(AppChat.Flags.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatVisibleIsInConversation = require(AppChat.Flags.FFlagAppChatVisibleIsInConversation)
local getIsInConversationForTelemetry = require(script.Parent.Utils.getIsInConversationForTelemetry)
local FFlagAppChatConversationLoadRetry = require(AppChat.Flags.FFlagAppChatConversationLoadRetry)
local u355 = if not (0 < game.PlaceId) then nil else tostring(game.PlaceId)
local u363 = if not (0 < game.GameId) then nil else tostring(game.GameId)
local u364 = {topBarHeight = 0, isShowingFilterBox = false}

function u364.navigateToSquadLobby() -- Line: 123
end

local function finishChatLandingTTIIfReady(a1, a2)
    -- Line: 126
    -- upvalues: AppChatPerfTracker (val)
    -- types: a1: boolean, a2: number
    if a1 and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
        AppChatPerfTracker.finish(
            AppChatPerfTracker.Events.ChatLandingTTI,
            {numElementsRendered = a2}
        )
    end
end

function ChatLandingContainer(a1)
    -- Line: 137
    -- upvalues: Cryo (val), u364 (val), useAnalytics (val), useChatPlacementContext (val), useDispatch (val)
    -- upvalues: useIsChatEnabled (val), useIsGroupChatEnabled (val), useIsChatEnabledFromReason (val)
    -- upvalues: useIsInExperience (val), useAppChatIsWideMode (val), FFlagAppChatPerfTracking (val)
    -- upvalues: FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val), useIsAppLoaded (val)
    -- upvalues: useLocalUserId (val), useNavigation (val), useThemeBackground (val), useStyle (val)
    -- upvalues: useTextSizeOffset (val), useAnalytics_2 (val), FFlagAppChatConsoleFocusFixes (val), useTokens (val)
    -- upvalues: useConversationList (val), FFlagAppChatConversationLoadRetry (val)
    -- upvalues: FFlagAppChatServerSideConversationSearch (val), FFlagAppChatSkipSearchWhenChatDisabled (val)
    -- upvalues: useConversationSearchListProps (val), FFlagAppChatSearchSendPlacement (val)
    -- upvalues: FFlagAppChatSearchSessionTelemetry (val), useChatSearchSession (val), usePrevious (val)
    -- upvalues: useEffect (val), u107 (val), fetchConversationsByPage (val), React (val), getOtherParticipants (val)
    -- upvalues: useIsUserPending (val), ConversationChannels (val), getConversationTitle (val), useTelemetry (val)
    -- upvalues: ChatLandingTelemetryLayer (val), ChatLandingTelemetryState (val), useEffectOnMount (val)
    -- upvalues: ChatLandingTelemetryEvents (val), useLocalization (val), useCallback (val)
    -- upvalues: PartyPageCarouselExperimentation (val), HttpService (val), EventNames (val), u355 (val), u363 (val)
    -- upvalues: EnumScreens (val), createConversation (val), parseCreateConversationErrors (val)
    -- upvalues: CreateConversationError (val), useChatSettingsRetrievalStatus (val)
    -- upvalues: useIsExternalNavigationAvailable (val), FFlagAppIaScrollAway (val), AppNavBar (val)
    -- upvalues: useCanAccessParty (val), SquadQuickStartExperimentation (val), ChatLoadingContainer (val)
    -- upvalues: Foundation (val), NoFriendsView (val), EmptyStateType (val), AppPage (val)
    -- upvalues: NoConversationsLanding (val), ConversationListWithTopBar (val)
    -- upvalues: FFlagEnableScrollAwayContentScrollableFix (val), VisibilityControl (val)
    -- upvalues: getFFlagChatTabHideGroupsLinkOnVR (val), IsVRAppBuild (val), GetTopBarStore (val)
    -- upvalues: ConversationGroupsEntryContainer (val), useChatIsVisible (val)
    -- upvalues: FFlagAppChatVisibleIsInConversation (val), getIsInConversationForTelemetry (val)
    -- upvalues: FFlagSignalsNavDeferProjection (val), useSignalsEffect (val), isChatVisible (val)
    -- upvalues: FFlagSignalsNavP3hMisc (val)
    -- types: a1: table
    local Fragment, Transparency, chatPlacement, createElement, createElement_3, createElement_4, createElement_7,
        filterText, filterText_3, globalRulesEnabled, items, join, listStatus, navigateToConversation,
        privacySettingsEnabled, thirdPartyPrivacySettingsEnabled, topBarHeight, topBarHeight_2, u10, u12, u1365, u14,
        u1525, u1538, u16, u250, u27, u306, u307, u308, u312, u316, u318, u321, u347, u478, u50, u519, u52, u563, u6,
        u62, u727, u728, u8, u85, useEffect_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36
    local dispatch = 0

    while true do
        if dispatch < 72 then
            if dispatch < 36 then
                if dispatch < 18 then
                    if dispatch < 9 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    u6 = Cryo.Dictionary.join(u364, a1)
                                    u8 = useAnalytics()
                                    u10 = useChatPlacementContext()
                                    u12 = useDispatch()
                                    u14 = useIsChatEnabled()
                                    u16 = useIsGroupChatEnabled()
                                    privacySettingsEnabled = useIsChatEnabledFromReason("privacySettingsEnabled")
                                    globalRulesEnabled = useIsChatEnabledFromReason("globalRulesEnabled")
                                    thirdPartyPrivacySettingsEnabled = useIsChatEnabledFromReason("thirdPartyPrivacySettingsEnabled")
                                    u27 = useIsInExperience()
                                    v1 = useAppChatIsWideMode(u27)
                                    dispatch = if not FFlagAppChatPerfTracking then 4 else 1
                                else
                                    dispatch = if not FFlagAppChatMessageTTIMilestones then 4 else 2
                                end
                            elseif dispatch < 3 then
                                dispatch = if not AppChatPerfTracker.Hooks then 4 else 3
                            else
                                v2 = AppChatPerfTracker.getEventName(AppChatPerfTracker.Events.ChatLandingTTI)
                                    or ""
                                AppChatPerfTracker.Hooks.useTTIRenderAndMountedTracking(v2)

                                dispatch = 4
                            end
                        elseif dispatch < 6 then
                            if dispatch < 5 then
                                v2 = useIsAppLoaded()
                                u50 = useLocalUserId()
                                u52 = useNavigation()
                                dispatch = if useThemeBackground() ~= nil then 6 else 5
                            else
                                v3 = false
                                dispatch = 7
                            end
                        elseif dispatch < 7 then
                            v3 = true
                            dispatch = 7
                        elseif dispatch < 8 then
                            v4 = useStyle()
                            v5 = useTextSizeOffset()
                            u62 = useAnalytics_2()
                            dispatch = if not FFlagAppChatConsoleFocusFixes then 9 else 8
                        else
                            v6 = useTokens()
                            dispatch = 10
                        end
                    elseif dispatch < 13 then
                        if dispatch < 11 then
                            if dispatch < 10 then
                                v6 = nil
                                dispatch = 10
                            else
                                dispatch = if not FFlagAppChatConsoleFocusFixes then 12 else 11
                            end
                        else
                            v7 = if dispatch < 12 then
                                v6.Size.Size_1600 + 2 * v5
                            else
                                64 + 2 * v5
                            dispatch = 13
                        end
                    elseif dispatch < 15 then
                        if dispatch < 14 then
                            u85 = u52.getScreenProps(
                                "navigateToLuaAppPages",
                                {}
                            )
                            v8 = useConversationList(true)
                            items = v8.items
                            listStatus = v8.listStatus
                            dispatch = if listStatus.isFetchingConversations == true then 15 else 14
                        else
                            v9 = false
                            dispatch = 16
                        end
                    elseif dispatch < 16 then
                        v9 = true
                        dispatch = 16
                    elseif dispatch < 17 then
                        dispatch = if #items > 0 then 18 else 17
                    else
                        v10 = false
                        dispatch = 19
                    end
                elseif dispatch < 27 then
                    if dispatch < 22 then
                        if dispatch < 20 then
                            if dispatch < 19 then
                                v10 = true
                                dispatch = 19
                            else
                                dispatch = if listStatus.oldestConversationIsFetched == true then 21 else 20
                            end
                        else
                            v11 = not (dispatch < 21)
                            dispatch = 22
                        end
                    elseif dispatch < 24 then
                        if dispatch < 23 then
                            v12 = false
                            v13 = false
                            dispatch = if not FFlagAppChatConversationLoadRetry then 32 else 23
                        else
                            dispatch = if listStatus.isFetchingNextPage == true then 25 else 24
                        end
                    elseif dispatch < 25 then
                        v14 = false
                        dispatch = 26
                    elseif dispatch < 26 then
                        v14 = true
                        dispatch = 26
                    else
                        v15 = false
                        dispatch = if listStatus.isFetchingConversations ~= true then 28 else 27
                    end
                elseif dispatch < 31 then
                    if dispatch < 29 then
                        if dispatch < 28 then
                            v15 = not v14
                            dispatch = 28
                        else
                            v12 = v15
                            v15 = false
                            dispatch = if listStatus.error == nil then 31 else 29
                        end
                    elseif dispatch < 30 then
                        v15 = false
                        dispatch = if listStatus.hasFetchedInitialPage == true then 31 else 30
                    else
                        v15 = not v12
                        dispatch = 31
                    end
                elseif dispatch < 33 then
                    if dispatch < 32 then
                        v13 = v15
                        dispatch = 32
                    else
                        v14 = false
                        v15 = {}
                        dispatch = if not FFlagAppChatServerSideConversationSearch then 42 else 33
                    end
                elseif dispatch < 34 then
                    dispatch = if u6.isShowingFilterBox == true then 35 else 34
                else
                    v16 = not (dispatch < 35)
                    dispatch = 36
                end
            elseif dispatch < 54 then
                if dispatch < 45 then
                    if dispatch < 40 then
                        if dispatch < 38 then
                            if dispatch < 37 then
                                dispatch = if not FFlagAppChatSkipSearchWhenChatDisabled then 38 else 37
                            else
                                v16 = v16 and u14
                                dispatch = 38
                            end
                        elseif dispatch < 39 then
                            v17 = useConversationSearchListProps
                            filterText = u6.filterText
                            navigateToConversation = u6.navigateToConversation
                            dispatch = if not FFlagAppChatSearchSendPlacement then 40 else 39
                        else
                            chatPlacement = u10.chatPlacement
                            dispatch = 41
                        end
                    elseif dispatch < 42 then
                        if dispatch < 41 then
                            chatPlacement = nil
                            dispatch = 41
                        else
                            v17, v18 = v17(filterText, v16, u50, u16, navigateToConversation, chatPlacement)
                            v14 = v17
                            v15 = v18
                            dispatch = 42
                        end
                    elseif dispatch < 43 then
                        dispatch = if not FFlagAppChatSearchSessionTelemetry then 52 else 43
                    elseif dispatch < 44 then
                        v16 = false
                        dispatch = if u6.isShowingFilterBox ~= true then 48 else 44
                    else
                        v16 = false
                        dispatch = if u6.filterText == nil then 48 else 45
                    end
                elseif dispatch < 49 then
                    if dispatch < 47 then
                        if dispatch < 46 then
                            dispatch = if u6.filterText:match("%S") ~= nil then 47 else 46
                        else
                            v16 = false
                            dispatch = 48
                        end
                    elseif dispatch < 48 then
                        v16 = true
                        dispatch = 48
                    else
                        dispatch = if not FFlagAppChatServerSideConversationSearch then 51 else 49
                    end
                elseif dispatch < 51 then
                    if dispatch < 50 then
                        dispatch = if not FFlagAppChatSkipSearchWhenChatDisabled then 51 else 50
                    else
                        v16 = v16 and u14
                        dispatch = 51
                    end
                elseif dispatch < 52 then
                    useChatSearchSession(v16, FFlagAppChatServerSideConversationSearch)

                    dispatch = 52
                elseif dispatch < 53 then
                    u250 = usePrevious(u14)
                    v19 = {u12, u14, u250}

                    useEffect(
                        function()
                            -- Line: 222
                            -- upvalues: u107 (upval), u250 (val), u14 (val), u12 (val)
                            -- upvalues: fetchConversationsByPage (upval)
                            u107:debug("Comparing previousIsChatEnabled ({}) --> isChatEnabled ({})", u250, u14)

                            if u250 ~= nil and u250 ~= u14 and u14 then
                                u107:info("Chat has become enabled, fetching conversations")
                                u12(fetchConversationsByPage())
                            end
                        end,
                        v19
                    )

                    v19 = {items, u16, u50}
                    u306, u307, u308 = React.useMemo(
                        function()
                            -- Line: 238
                            -- upvalues: items (val), Cryo (upval), getOtherParticipants (upval), u50 (val)
                            -- upvalues: useIsUserPending (upval), ConversationChannels (upval)
                            -- upvalues: getConversationTitle (upval), u16 (val)
                            local join, v1, v2, v3
                            local v4 = 0
                            local v5 = 0
                            local v6 = {}
                            local v7 = nil
                            local v8 = nil

                            for i, j in items, v7, v8 do
                                if j.otherParticipants ~= nil then
                                    v2 = j
                                else
                                    join = Cryo.Dictionary.join
                                    v1 = {otherParticipants = getOtherParticipants(j, u50)}
                                    v2 = join(j, v1)
                                end

                                if useIsUserPending(v2) then
                                    v4 = v4 + 1
                                end

                                if v2.moderationType
                                    == ConversationChannels.ModerationType.TrustedComms then
                                    v5 = v5 + 1
                                end

                                v3 = getConversationTitle(v2)

                                if u16 or v2.conversationType ~= "MultiUserConversation" then
                                    table.insert(
                                        v6,
                                        (Cryo.Dictionary.join(
                                            v2,
                                            {title = v3}
                                        ))
                                    )
                                end
                            end

                            return v6, v4, v5
                        end,
                        v19
                    )
                    u312 = useTelemetry(ChatLandingTelemetryLayer.Context)
                    u316 = React.useRef(u312.emit)
                    u316.current = u312.emit

                    function u318(...) -- Line: 277; upvalues: u316 (val)
                        u316.current(...)
                    end

                    u321 = ChatLandingTelemetryState.useSetState()
                    v22 = {#u306, u307, u308, u321}

                    useEffect(
                        function()
                            -- Line: 282
                            -- upvalues: u321 (val), Cryo (upval), u306 (val), u307 (val), u308 (val)
                            u321(function(a1)
                                -- Line: 283
                                -- upvalues: Cryo (upval), u306 (upval), u307 (upval), u308 (upval)
                                return Cryo.Dictionary.join(
                                    a1,
                                    {
                                        chatLandingListCount = #u306,
                                        pendingConversationCount = u307,
                                        unfilteredConversationCount = u308,
                                    }
                                )
                            end)
                        end,
                        v22
                    )

                    useEffectOnMount(function()
                        -- Line: 292
                        -- upvalues: u312 (val), ChatLandingTelemetryEvents (upval), u14 (val)
                        u312.emit(
                            ChatLandingTelemetryEvents.ScreenRendered,
                            {isChatEnabled = u14}
                        )
                    end)

                    v20 = useLocalization
                    v21 = {
                        chatUnavailableWithUser = "Feature.Chat.Message.ChatUnavailableWithUser",
                        networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
                    }
                    dispatch = if not FFlagAppChatConversationLoadRetry then 54 else 53
                else
                    v22 = "CommonUI.Messages.Response.PageError"
                    dispatch = 55
                end
            elseif dispatch < 63 then
                if dispatch < 58 then
                    if dispatch < 56 then
                        if dispatch < 55 then
                            v22 = nil
                            dispatch = 55
                        else
                            v21.conversationLoadError = v22
                            dispatch = if not FFlagAppChatConversationLoadRetry then 57 else 56
                        end
                    else
                        v22 = if dispatch < 57 then "CommonUI.Controls.Action.Refresh" else nil
                        dispatch = 58
                    end
                elseif dispatch < 60 then
                    if dispatch < 59 then
                        v21.refresh = v22
                        u347 = v20(v21)
                        v23 = {u8, u10, u52, u355, u363}
                        v21 = useCallback(
                            function()
                                -- Line: 307
                                -- upvalues: PartyPageCarouselExperimentation (upval), HttpService (upval), u8 (val)
                                -- upvalues: EventNames (upval), u10 (val), u355 (upval), u363 (upval), u52 (val)
                                -- upvalues: EnumScreens (upval)
                                if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                                    local v1 = HttpService:GenerateGUID(false)
                                    u8.fireAnalyticsEvent(
                                        EventNames.ChatLandingPartyQuickStartButtonClicked,
                                        {
                                            clickLocation = u10.chatPlacement,
                                            partyAttemptId = v1,
                                            placeId = u355,
                                            universeId = u363,
                                        }
                                    )

                                    u52.navigate(
                                        EnumScreens.QuickStartSquadInviteFriends,
                                        {uuid = v1}
                                    )
                                end
                            end,
                            v23
                        )
                        v24 = {u12, u347, parseCreateConversationErrors, u52, u62}
                        v22 = useCallback(
                            function(a1)
                                -- Line: 324
                                -- upvalues: PartyPageCarouselExperimentation (upval), u12 (val)
                                -- upvalues: createConversation (upval), u62 (val), FFlagAppChatPerfTracking (upval)
                                -- upvalues: AppChatPerfTracker (upval), u52 (val), EnumScreens (upval)
                                -- upvalues: parseCreateConversationErrors (upval), u347 (val), EventNames (upval)
                                -- upvalues: CreateConversationError (upval)
                                if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                                    ((u12(
                                        (createConversation(
                                            "one_to_one",
                                            {a1},
                                            u62,
                                            "navigateToConversationFromSocialCarousel"
                                        ))
                                    )):andThen(function(a1)
                                        -- Line: 338
                                        -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
                                        -- upvalues: u52 (upval), EnumScreens (upval)
                                        if FFlagAppChatPerfTracking then
                                            AppChatPerfTracker.start(
                                                AppChatPerfTracker.Events.ChatConversationTTI,
                                                {conversationId = a1.id}
                                            )
                                        end

                                        u52.navigate(
                                            EnumScreens.ChatConversation,
                                            {conversationId = a1.id}
                                        )
                                    end)):catch(function(a1)
                                        -- Line: 348
                                        -- upvalues: parseCreateConversationErrors (upval), u347 (upval), u52 (upval)
                                        -- upvalues: EnumScreens (upval), u62 (upval), EventNames (upval)
                                        -- upvalues: CreateConversationError (upval)
                                        local chatUnavailableWithUser = if parseCreateConversationErrors(a1)
                                            ~= "participant_chat_disabled" then
                                            u347.networkErrorText
                                        else
                                            u347.chatUnavailableWithUser
                                        u52.navigate(
                                            EnumScreens.RoactChatToast,
                                            {
                                                toastProps = {toastContent = {toastTitle = chatUnavailableWithUser}},
                                            }
                                        )

                                        if u62 then
                                            u62.fireAnalyticsEvent(
                                                EventNames.NewConversationCreated,
                                                {createConversationResult = CreateConversationError.FetchConversationError}
                                            )
                                        end
                                    end)
                                end
                            end,
                            v24
                        )
                        v23 = Cryo.isEmpty(u306)
                        dispatch = if useChatSettingsRetrievalStatus() ~= "Done" then 60 else 59
                    else
                        v24 = false
                        dispatch = 61
                    end
                elseif dispatch < 61 then
                    v24 = true
                    dispatch = 61
                elseif dispatch < 62 then
                    u478 = v24
                    dispatch = if u478 then 65 else 62
                else
                    dispatch = if not v23 then 64 else 63
                end
            elseif dispatch < 67 then
                if dispatch < 65 then
                    if dispatch < 64 then
                        u478 = v9
                        dispatch = if u478 then 65 else 64
                    else
                        u478 = v23 and v10
                        dispatch = 65
                    end
                elseif dispatch < 66 then
                    v26 = false
                    u727 = false
                    u728 = false
                    v27 = useIsExternalNavigationAvailable({
                        EnumScreens.AddFriends,
                        EnumScreens.PrivacySettings,
                        EnumScreens.Groups,
                    })
                    u519 = FFlagAppIaScrollAway
                    dispatch = if not u519 then 68 else 66
                else
                    u519 = not u27
                    dispatch = if not u519 then 68 else 67
                end
            elseif not (dispatch < 69) then
                dispatch = if dispatch < 70 then
                    if not u14 then 73 else 70
                else
                    if dispatch < 71 then if v14 then 73 else 71 else if not v23 then 73 else 72
            elseif dispatch < 68 then
                u519 = AppNavBar.getScrollAwayEnabled()
                dispatch = 68
            else
                v28 = useCanAccessParty()
                v29 = SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and v28
                u563 = u478
                dispatch = if not FFlagAppChatConversationLoadRetry then 73 else 69
            end
        elseif dispatch < 108 then
            if dispatch < 90 then
                if dispatch < 81 then
                    if dispatch < 76 then
                        if dispatch < 74 then
                            if dispatch < 73 then
                                u563 = u563 or v12
                                dispatch = 73
                            else
                                dispatch = if not u563 then 82 else 74
                            end
                        elseif dispatch < 75 then
                            createElement = React.createElement
                            v31 = ChatLoadingContainer
                            v32 = {
                                cellWidth = 375,
                                topBarHeight = u6.topBarHeight,
                                pageHeaderText = u6.pageHeaderText,
                                cellHeight = v7,
                            }
                            dispatch = if not FFlagAppIaScrollAway then 77 else 75
                        else
                            dispatch = if not u519 then 77 else 76
                        end
                    elseif dispatch < 78 then
                        topBarHeight = if dispatch < 77 then u6.topBarHeight else nil
                        dispatch = 78
                    elseif dispatch < 79 then
                        v32.topPadding = topBarHeight
                        dispatch = if not v3 then 80 else 79
                    else
                        v33 = if dispatch < 80 then 1 else nil
                        dispatch = 81
                    end
                elseif dispatch < 85 then
                    if not (dispatch < 83) then
                        dispatch = if dispatch < 84 then
                            if not u14 then 90 else 84
                        else
                            if v14 then 90 else 85
                    elseif dispatch < 82 then
                        v32.pageBackgroundTransparency = v33
                        v25 = createElement(v31, v32)
                        v26 = true
                        dispatch = 118
                    else
                        dispatch = if not FFlagAppChatConversationLoadRetry then 90 else 83
                    end
                elseif dispatch < 87 then
                    dispatch = if dispatch < 86 then
                        if not v23 then 90 else 86
                    else
                        if not v2 then 90 else 87
                elseif dispatch < 88 then
                    dispatch = if v9 then 90 else 88
                elseif dispatch < 89 then
                    dispatch = if not v13 then 90 else 89
                else
                    v25 = React.createElement(
                        Foundation.Empty,
                        {
                            text = u347.conversationLoadError,
                            button = {text = u347.refresh, onActivated = u6.onRetryConversations},
                        }
                    )
                    v26 = true
                    dispatch = 118
                end
            elseif dispatch < 99 then
                if dispatch < 94 then
                    dispatch = if dispatch < 92 then
                        if dispatch < 91 then if not u14 then 95 else 91 else if v14 then 101 else 92
                    else
                        if dispatch < 93 then if not v23 then 101 else 93 else if not v2 then 101 else 94
                elseif dispatch < 96 then
                    dispatch = if dispatch < 95 then
                        if v9 then 101 else 95
                    else
                        if not u14 then 100 else 96
                elseif dispatch < 97 then
                    createElement_4 = React.createElement
                    v32 = {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = v4.Theme.BackgroundDefault.Color,
                    }
                    dispatch = if not v3 then 98 else 97
                else
                    Transparency = if dispatch < 98 then
                        1
                    else
                        v4.Tokens.Color.None.Transparency
                    dispatch = 99
                end
            elseif dispatch < 103 then
                if dispatch < 101 then
                    if dispatch < 100 then
                        v32.BackgroundTransparency = Transparency
                        v25 = createElement_4(
                            "Frame",
                            v32,
                            {
                                NoFriendsView = React.createElement(
                                    NoFriendsView,
                                    {
                                        noFriendsHeaderKey = "Feature.Chat.Label.AddFriends",
                                        noFriendsTextLabelKey = "Feature.Chat.Text.NoFriends",
                                        addFriendsBtnLabelKey = "Feature.Chat.Label.AddFriends",
                                        pageRenderReport = function()
                                            -- Line: 438
                                            -- upvalues: u312 (val), ChatLandingTelemetryEvents (upval)
                                            -- upvalues: EmptyStateType (upval)
                                            u312.emit(
                                                ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered,
                                                {emptyStateType = EmptyStateType.NoFriendsView}
                                            )
                                        end,
                                        openAddFriendsPage = function()
                                            -- Line: 443
                                            -- upvalues: u312 (val), ChatLandingTelemetryEvents (upval), u85 (val)
                                            -- upvalues: AppPage (upval)
                                            u312.emit(
                                                ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked,
                                                {}
                                            )

                                            u85[AppPage.CoHubAddConnections]()
                                        end,
                                        addFriendsBtnEnabled = v27[EnumScreens.AddFriends],
                                    }
                                ),
                            }
                        )
                        v26 = true
                    else
                        v25 = React.createElement(
                            NoConversationsLanding,
                            {
                                chatEnabled = u14,
                                privacySettingsEnabled = privacySettingsEnabled,
                                globalRulesEnabled = globalRulesEnabled,
                                thirdPartyPrivacySettingsEnabled = thirdPartyPrivacySettingsEnabled,
                                canNavigateToPrivacySettings = v27[EnumScreens.PrivacySettings],
                                canNavigateToAddFriends = v27[EnumScreens.AddFriends],
                                onCallToAction = function(a1)
                                    -- Line: 463
                                    -- upvalues: u6 (val), u312 (val), ChatLandingTelemetryEvents (upval), u85 (val)
                                    -- upvalues: AppPage (upval)
                                    if a1 == "privacy" then
                                        u6.navigateToPrivacy()
                                        return
                                    end

                                    if a1 == "friends" then
                                        u312.emit(
                                            ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked,
                                            {}
                                        )

                                        u85[AppPage.CoHubAddConnections]()
                                    end
                                end,
                                fireRenderEvent = function(a1)
                                    -- Line: 471
                                    -- upvalues: EmptyStateType (upval), u312 (val), ChatLandingTelemetryEvents (upval)
                                    local NoFriendsView = if a1 ~= "friends" then
                                        if a1 ~= "privacy" then
                                            if a1 ~= "regional" then
                                                EmptyStateType.EmptyConversationList
                                            else
                                                EmptyStateType.ChatUnavailableRegionView
                                        else
                                            EmptyStateType.ChatSettingsDisabledView
                                    else
                                        EmptyStateType.NoFriendsView
                                    u312.emit(
                                        ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered,
                                        {emptyStateType = NoFriendsView}
                                    )
                                end,
                            }
                        )
                    end

                    dispatch = 118
                elseif dispatch < 102 then
                    v30 = ("conversationListWithTopBar%*"):format(u6.filterText)
                    v26 = true
                    u727 = true
                    u728 = true
                    createElement_3 = React.createElement
                    v32 = ConversationListWithTopBar
                    join = Cryo.Dictionary.join
                    v34 = u6
                    v35 = {}
                    dispatch = if not u6.isShowingFilterBox then 103 else 102
                else
                    filterText_3 = u6.filterText
                    dispatch = if filterText_3 then 104 else 103
                end
            elseif dispatch < 105 then
                if dispatch < 104 then
                    filterText_3 = nil
                    dispatch = 104
                else
                    v35.filterText = filterText_3
                    v35.key = v30
                    v35.itemList = u306
                    v35.appLoaded = v2
                    v35.localUserId = u50
                    v35.conversationsIsFetching = v9
                    v35.oldestConversationIsFetched = v11
                    v35.entryHeight = v7
                    v35.isInExperience = u27
                    v35.isWideMode = v1
                    dispatch = if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                        106
                    else
                        105
                end
            elseif dispatch < 106 then
                v36 = v22
                dispatch = 107
            elseif dispatch < 107 then
                v36 = nil
                dispatch = 107
            else
                v35.navigateToConversationFromUserId = v36
                dispatch = if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                    109
                else
                    108
            end
        elseif dispatch < 126 then
            if dispatch < 117 then
                if dispatch < 112 then
                    if dispatch < 110 then
                        v36 = if dispatch < 109 then v21 else nil
                        dispatch = 110
                    elseif dispatch < 111 then
                        v35.navigateToQuickStartSquadInviteFriends = v36
                        v35.showGroupsLink = v27[EnumScreens.Groups]
                        dispatch = if not FFlagAppIaScrollAway then 113 else 111
                    else
                        dispatch = if not u519 then 113 else 112
                    end
                elseif dispatch < 114 then
                    topBarHeight_2 = if dispatch < 113 then u6.topBarHeight else nil
                    dispatch = 114
                elseif dispatch < 115 then
                    v35.canvasTopPadding = topBarHeight_2
                    dispatch = if not v3 then 116 else 115
                else
                    v36 = if dispatch < 116 then 1 else nil
                    dispatch = 117
                end
            elseif dispatch < 121 then
                if dispatch < 119 then
                    if dispatch < 118 then
                        v35.pageBackgroundTransparency = v36
                        v35.canAccessParty = v28
                        v35.isPartyQuickStartEnabled = v29
                        v25 = createElement_3(v32, join(v34, v35, v15))
                        dispatch = 118
                    else
                        dispatch = if not FFlagAppIaScrollAway then 121 else 119
                    end
                elseif dispatch < 120 then
                    dispatch = if not FFlagEnableScrollAwayContentScrollableFix then 121 else 120
                else
                    v32 = {u728, u519}
                    useEffect(
                        function() -- Line: 524; upvalues: u519 (val), VisibilityControl (upval), u728 (ref)
                            if not u519 then
                                return
                            end

                            VisibilityControl.setContentScrollable(u728)
                        end,
                        v32
                    )

                    dispatch = 121
                end
            elseif dispatch < 123 then
                dispatch = if dispatch < 122 then
                    if not getFFlagChatTabHideGroupsLinkOnVR() then 124 else 122
                else
                    if not IsVRAppBuild() then 124 else 123
            elseif dispatch < 124 then
                v26 = true
                dispatch = 124
            elseif dispatch < 125 then
                v32 = {u727, u27}
                useEffect(
                    function()
                        -- Line: 537
                        -- upvalues: u27 (val), GetTopBarStore (upval), EnumScreens (upval), u727 (ref)
                        if u27 then
                            (GetTopBarStore(false)).setScreenTopBar(
                                EnumScreens.ChatLanding,
                                {rightHidden = not u727}
                            )
                        end
                    end,
                    v32
                )

                v31 = not v26
                dispatch = if not v31 then 126 else 125
            else
                v31 = v27[EnumScreens.Groups]
                dispatch = 126
            end
        elseif dispatch < 135 then
            if dispatch < 130 then
                if dispatch < 128 then
                    if dispatch < 127 then
                        dispatch = if not v31 then 132 else 127
                    else
                        createElement_7 = React.createElement
                        Fragment = React.Fragment
                        v34 = nil
                        v35 = {}
                        dispatch = if not FFlagAppIaScrollAway then 130 else 128
                    end
                elseif dispatch < 129 then
                    dispatch = if not u519 then 130 else 129
                else
                    v36 = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, u6.topBarHeight)}
                    )
                    dispatch = 131
                end
            elseif dispatch < 132 then
                if dispatch < 131 then
                    v36 = nil
                    dispatch = 131
                else
                    v35.UIPadding = v36
                    v35.groupsLink = React.createElement(
                        ConversationGroupsEntryContainer,
                        {entryHeight = v7}
                    )
                    v35.chatFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, -v7),
                            Position = UDim2.new(0, 0, 0, v7),
                        },
                        {chatContainer = v25}
                    )
                    v30 = createElement_7(Fragment, v34, v35)
                    dispatch = 133
                end
            elseif dispatch < 133 then
                v30 = v25
                dispatch = 133
            elseif dispatch < 134 then
                u1365 = useChatIsVisible()
                v35 = {u1365, u14, u478}

                React.useEffect(
                    function()
                        -- Line: 578
                        -- upvalues: u1365 (val), u318 (val), ChatLandingTelemetryEvents (upval), u14 (val), u478 (val)
                        -- upvalues: FFlagAppChatVisibleIsInConversation (upval)
                        -- upvalues: getIsInConversationForTelemetry (upval), u52 (val)
                        if u1365 then
                            u318(
                                ChatLandingTelemetryEvents.AppChatVisible,
                                {
                                    isChatEnabled = u14,
                                    isChatLoading = u478,
                                    isInConversation = if not FFlagAppChatVisibleIsInConversation then
                                        nil
                                    else
                                        getIsInConversationForTelemetry(u52),
                                }
                            )
                        end
                    end,
                    v35
                )

                dispatch = if not FFlagAppChatPerfTracking then 138 else 134
            else
                useEffect_3 = React.useEffect
                v35 = {u1365, u563, u14, #u306}

                useEffect_3(
                    function()
                        -- Line: 591
                        -- upvalues: u1365 (val), u563 (ref), u14 (val), u107 (upval), u306 (val)
                        -- upvalues: AppChatPerfTracker (upval)
                        if not u1365 then
                            return
                        end

                        local v1 = not u563 and u14
                        u107:debug("TTI Ready Check (ChatLanding): isLoading={}, isChatEnabled={}, itemCount={}, ready={}", u563, u14, #u306, v1)

                        if v1
                            and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
                            AppChatPerfTracker.finish(
                                AppChatPerfTracker.Events.ChatLandingTTI,
                                {numElementsRendered = #u306}
                            )
                        end
                    end,
                    v35
                )

                dispatch = if not FFlagSignalsNavDeferProjection then 138 else 135
            end
        elseif dispatch < 139 then
            if dispatch < 137 then
                if dispatch < 136 then
                    v33 = {isInteractive = not u563 and u14, numElementsRendered = #u306}
                    u1525 = React.useRef(v33)
                    dispatch = if not u1365 then 137 else 136
                else
                    u1525.current = v33
                    dispatch = 137
                end
            elseif dispatch < 138 then
                useSignalsEffect(
                    isChatVisible,
                    function(a1) -- Line: 619; upvalues: u1525 (val), AppChatPerfTracker (upval); types: a1: boolean
                        if a1 then
                            local current = u1525.current
                            local isInteractive = current.isInteractive
                            local numElementsRendered = current.numElementsRendered

                            if isInteractive
                                and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
                                AppChatPerfTracker.finish(
                                    AppChatPerfTracker.Events.ChatLandingTTI,
                                    {numElementsRendered = numElementsRendered}
                                )
                            end
                        end
                    end
                )

                dispatch = 138
            else
                u1538 = React.useRef({isChatEnabled = u14, isChatLoading = u478})
                v36 = {u14, u478}

                React.useEffect(
                    function() -- Line: 631; upvalues: u1538 (val), u14 (val), u478 (val)
                        u1538.current = {isChatEnabled = u14, isChatLoading = u478}
                    end,
                    v36
                )

                v36 = {u1365}
                useEffect(
                    function()
                        -- Line: 640
                        -- upvalues: u1365 (val), u318 (val), ChatLandingTelemetryEvents (upval), u1538 (val)
                        return function()
                            -- Line: 641
                            -- upvalues: u1365 (upval), u318 (upval), ChatLandingTelemetryEvents (upval), u1538 (upval)
                            if u1365 then
                                u318(ChatLandingTelemetryEvents.AppChatClosed, u1538.current)
                            end
                        end
                    end,
                    v36
                )

                dispatch = if not FFlagSignalsNavP3hMisc then 143 else 139
            end
        elseif not (dispatch < 141) then
            if not (dispatch < 142) then
                if not (dispatch < 143) then
                    return v30
                end

                return v34.current
            end

            v34.current = v30
            dispatch = 142
        elseif dispatch < 140 then
            v34 = React.useRef(nil)
            dispatch = if u1365 then 141 else 140
        else
            dispatch = if v34.current ~= nil then 142 else 141
        end
    end
end

local function paginatorParameters() -- Line: 662
    return {pageSize = 30}
end

local v1 = compose(RoactRodux.connect(nil, mapDispatchToProps), RoactPaginator.connect(paginatorParameters))(ChatLandingContainer)
local u696 = compose(RoactRodux.connect(nil, mapDispatchToProps), RoactPaginator.connect(paginatorParameters))(function(a1)
    -- Line: 676
    -- upvalues: RoactPaginator (val), React (val)
    local u3 = a1[RoactPaginator.loadNext]
    local u6 = a1[RoactPaginator.loadPrevious]
    local onPaginatorReady = a1.onPaginatorReady
    local v1 = {u3, u6, onPaginatorReady}

    React.useLayoutEffect(
        function() -- Line: 680; upvalues: onPaginatorReady (val), RoactPaginator (upval), u3 (val), u6 (val)
            onPaginatorReady({[RoactPaginator.loadNext] = u3, [RoactPaginator.loadPrevious] = u6})
        end,
        v1
    )

    return nil
end)
local u702 = RoactRodux.connect(nil, mapDispatchToProps)(ChatLandingContainer)

if FFlagAppChatConversationLoadRetry then
    return function(a1)
        -- Line: 696
        -- upvalues: React (val), useCallback (val), RoactPaginator (val), u696 (val), u702 (val), Cryo (val)
        -- types: a1: table
        local v1, u5 = React.useState(0)
        local u9 = React.useRef({})

        return React.createElement(
            React.Fragment,
            nil,
            {
                Paginator = React.createElement(
                    u696,
                    {
                        key = v1,
                        onPaginatorReady = useCallback(
                            function(a1) -- Line: 704; upvalues: u9 (val); types: a1: table
                                u9.current = a1
                            end,
                            {}
                        ),
                    }
                ),
                Landing = React.createElement(
                    u702,
                    Cryo.Dictionary.join(
                        a1,
                        {
                            [RoactPaginator.loadNext] = useCallback(
                                function(...) -- Line: 707; upvalues: u9 (val), RoactPaginator (upval)
                                    local v1 = u9.current[RoactPaginator.loadNext]

                                    if v1 then
                                        return v1(...)
                                    end

                                    return nil
                                end,
                                {}
                            ),
                            [RoactPaginator.loadPrevious] = useCallback(
                                function(...) -- Line: 714; upvalues: u9 (val), RoactPaginator (upval)
                                    local v1 = u9.current[RoactPaginator.loadPrevious]

                                    if v1 then
                                        return v1(...)
                                    end

                                    return nil
                                end,
                                {}
                            ),
                            ["onRetryConversations"] = useCallback(
                                function() -- Line: 699; upvalues: u5 (val)
                                    u5(function(a1) -- Line: 700
                                        return a1 + 1
                                    end)
                                end,
                                {}
                            ),
                        }
                    )
                ),
            }
        )
    end
end

return v1