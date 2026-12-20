-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatConversationContainer
-- Decompile time: 250.98 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local IXPService = game:GetService("IXPService")
local Logger = require(script.Parent.Logger)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local RoactNavigation = require(Parent.RoactNavigation)
local UniversalAppPolicy_3 = (require(Parent.UniversalAppPolicy)).UniversalAppPolicy
local ChatConversation = require(script.Parent.ChatConversation)
local PendingStateConversationPage = require(script.Parent.PendingState.PendingStateConversationPage)
local RoactChatAnalytics = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local useAnalytics = require(AppChat.LegacyAnalytics.useAnalytics)
local selectMessagesPure = require(AppChat.Components.ChatConversation.Messages.Selectors.selectMessagesPure)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local Conversation = require(AppChat.Models.Conversation)
local GenericDialogType = require(AppChat.Components.ChatDetails.Dialogs.GenericDialogType)
local AppChatNetworking = require(Parent.AppChatNetworking)
local mapDispatchToProps = require(script.Parent.mapDispatchToProps)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useEffect = React.useEffect
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useMapDispatch = require(AppChat.Hooks.useMapDispatch)
local useGetUsers = require(AppChat.Hooks.useGetUsers)
local useGetUsersTyping = require(AppChat.Hooks.useGetUsersTyping)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local UserProfiles = require(Parent.UserProfiles)
local DataStatus = require(Parent.DataHydration).DataStatus
local useProfileNames = require(AppChat.Hooks.useProfileNames)
local getCombinedNameFromProfileNames = require(AppChat.Users.getCombinedNameFromProfileNames)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local useRecipientIds = require(AppChat.Hooks.useRecipientIds)
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local useChatTimeoutDetailsFromHydration = require(AppChat.Hooks.useChatTimeoutDetailsFromHydration)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ChatConversationTelemetryState = require(AppChat.Contexts.TelemetryState.ChatConversationTelemetryState)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryEvents = require(script.Parent.ChatConversationTelemetryEvents)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local interventionTreatmentShownSignal = require(Parent.InterventionShared).Signals.interventionTreatmentShownSignal
local useSignal = require(Parent.RoactUtils).Hooks.useSignal
local Constants = require(Parent.InterventionShared).Utils.Constants
local getAllRemainingOlderMessages = require(script.Parent.Messages.Thunks.getAllRemainingOlderMessages)
local getOlderMessages = require(script.Parent.Messages.NetworkRequests.getOlderMessages)
local useCallbackWithDynamicConversationId = require(AppChat.Hooks.useCallbackWithDynamicConversationId)
local useShouldShowConversationOverlay = require(AppChat.Hooks.useShouldShowConversationOverlay)
local useKeybind = require(AppChat.App.Hooks.useKeybind)
local EnumScreens = require(AppChat.EnumScreens)
local EnumMessageTypes = require(script.Parent.EnumMessageTypes)
local EnumCustomEntryTypes = require(script.Parent.EnumCustomEntryTypes)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local GetFFlagEnableAppChatInExperience = require(Parent.SharedFlags).GetFFlagEnableAppChatInExperience
local FFlagTCUpsellModalEnabled_DEV = require(Parent.SharedFlags).FFlagTCUpsellModalEnabled_DEV
local FFlagDebugEnableTCDoubleOptIn_DEV = require(Parent.SharedFlags).FFlagDebugEnableTCDoubleOptIn_DEV
local FFlagAppChatShowOSAOnPageEntry = require(Parent.SharedFlags).FFlagAppChatShowOSAOnPageEntry
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local FIntAppChatGetAllMessagesDepth = require(AppChat.Flags.FIntAppChatGetAllMessagesDepth)
local FFlagAppChatNavigateBackIfOSAUnacknowledged = require(Parent.SharedFlags).FFlagAppChatNavigateBackIfOSAUnacknowledged
local shouldShowOSAForConversation = require(AppChat.Utils.shouldShowOSAForConversation)
local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local useMessageItemList = require(AppChat.Hooks.useMessageItemList).useMessageItemList
local shouldShowU13ChatOptInForConversation = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local navigateWithOsaGate = require(AppChat.Utils).navigateWithOsaGate
local FFlagAppChatConversationLoadingSkeleton = require(AppChat.Flags.FFlagAppChatConversationLoadingSkeleton)
local isSyntheticSystemMessageId = require(script.Parent.Utils.isSyntheticSystemMessageId)
local seedConversationTopModalFromRequest = require(AppChat.Sdui.seedConversationTopModalFromRequest)
local u349 = game:DefineFastFlag("AppChatConversationPageSyntheticSystemMessageIxpEnabled", false)
local u355 = game:DefineFastString("AppChatConversationPageSyntheticSystemMessageIxpLayer", "Party.ConversationPage")

local function isOverlayNavigation(a1) -- Line: 102
    return a1
        and a1.action and a1.action.params and a1.action.params.isOverlay
        or false
end

local u357 = {
    topBarHeight = 0,
    wideMode = false,
    chatInputPlaceholderKey = "Feature.Chat.Label.ChatInputPlaceholder",
    replyChatInputPlaceholderKey = "Feature.Chat.Label.ReplyChatInputPlaceholder",
    replyToYourselfChatInputPlaceholderKey = "Feature.Chat.Label.ReplyToYourselfChatInputPlaceholder",
    messageDefaultNoticeKey = "Feature.Chat.Message.Default",
    messageModeratedNoticeKey = "Feature.Chat.Message.MessageContentModerated",
    newTextKey = "Feature.Chat.Label.New",
    schedulePartyTextKey = "Feature.Squads.Action.ScheduleParty",
    messageHiddenNoticeKey = "Feature.Chat.Label.MessageNotAvailable",
    networkErrorTextKey = "Feature.Toast.NetworkingError.SomethingIsWrong",
    notImplementedMessageTypeKey = "Feature.Chat.Label.NotImplementedMessageType",
    viewProfileOnAvatarPressed = true,
    unknownUserTextKey = "Feature.Chat.Label.UnknownUser",
    severalUsersTyping = "Feature.Chat.Message.SeveralUsersTyping",
    pendingStateBodyKey = "Feature.Chat.Message.ChatIsUnfiltered",
    connectUnavailableWithUserKey = "Feature.Chat.RobloxConnectUnavailableWithUser",
    chatUnavailableWithUserKey = "Feature.Chat.Message.ChatUnavailableWithUser",
    inputBarDisabledKey = "Feature.Chat.Label.ChatDisabled",
    getCanAccessParty = true,
    oneUserTyping = {"Feature.Chat.Message.OneUserTyping", DISPLAY_NAME = ""},
    twoUsersTyping = {"Feature.Chat.Message.TwoUsersTyping", DISPLAY_NAME_1 = "", DISPLAY_NAME_2 = ""},
}

function u357.getReadingMessagesIsEnabled() -- Line: 127
end

function u357.updateConversationTitle(a1) -- Line: 128
end

function u357.navigateToScreen() -- Line: 129
end

function u357.navigateToChatLanding() -- Line: 131
end

function u357.releaseInputBarFocus() -- Line: 132
end

function u357.navigateToSquadLobby() -- Line: 133
end

function u357.navigateToConversationOverlay() -- Line: 134
end

local function isNameSettled(a1, a2) -- Line: 138; upvalues: DataStatus (val), getCombinedNameFromProfileNames (val)
    local v1 = false

    if a1 ~= nil then
        v1 = true

        if a1.status == DataStatus.NotReady then
            v1 = getCombinedNameFromProfileNames(a1, a2) ~= nil
        end
    end

    return v1
end

local function getOsaState(a1, a2, a3, a4)
    -- Line: 144
    -- upvalues: Conversation (val), FFlagAppChatConversationLoadingSkeleton (val), getOtherParticipants (val)
    -- upvalues: FFlagAppChatUseUserProfileHydration (val), DataStatus (val), getCombinedNameFromProfileNames (val)
    -- upvalues: UserProfiles (val)
    local fetchedOldestMessage = a1 and a1.fetchedOldestMessage
    local v1 = not a1 or a1.conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION
    local v2 = a1

    if v2 then
        v2 = v1

        if v2 then
            v2 = true

            if a1.source ~= "friends" then
                v2 = true

                if a1.osaAcknowledgementStatus ~= Conversation.OsaAcknowledgementStatus.Unacknowledged then
                    v2 = a1.osaAcknowledgementStatus
                        == Conversation.OsaAcknowledgementStatus.Acknowledged
                end
            end
        end
    end

    local v3 = a1
        and a1.osaAcknowledgementStatus == Conversation.OsaAcknowledgementStatus.Unacknowledged
    local v4 = a1 and a1.source == "friends"
    local v5 = v2 and v3 and not v4
    local v6 = v2 and (fetchedOldestMessage or v4)
    local v7 = nil

    if FFlagAppChatConversationLoadingSkeleton then
        local v8 = if not v5 and not v6 then nil else getOtherParticipants(a1, a2)[1]
        local v9 = true

        if v8 ~= nil then
            if FFlagAppChatUseUserProfileHydration then
                v9 = false

                if a4 ~= nil then
                    v9 = true

                    if a4.status == DataStatus.NotReady then
                        v9 = getCombinedNameFromProfileNames(a4, v8) ~= nil
                    end
                end

                if not v9 then
                    if a3 == nil then
                        v9 = false

                        if a3 ~= nil then
                            v9 = false

                            if a3.data ~= nil then
                                v9 = UserProfiles.Selectors.getCombinedNameFromId(a3.data, v8)
                                    ~= nil
                            end
                        end
                    else
                        v9 = true

                        if a3.error == nil then
                            v9 = false

                            if a3 ~= nil then
                                v9 = false

                                if a3.data ~= nil then
                                    v9 = UserProfiles.Selectors.getCombinedNameFromId(a3.data, v8)
                                        ~= nil
                                end
                            end
                        end
                    end
                end
            elseif a3 == nil then
                v9 = false

                if a3 ~= nil then
                    v9 = false

                    if a3.data ~= nil then
                        v9 = UserProfiles.Selectors.getCombinedNameFromId(a3.data, v8) ~= nil
                    end
                end
            else
                v9 = true

                if a3.error == nil then
                    v9 = false

                    if a3 ~= nil then
                        v9 = false

                        if a3.data ~= nil then
                            v9 = UserProfiles.Selectors.getCombinedNameFromId(a3.data, v8)
                                ~= nil
                        end
                    end
                end
            end
        end

        v7 = v9
    end

    return {
        shouldShowOsaCardInConversation = v2,
        fetchedOldestMessage = fetchedOldestMessage,
        shouldShowOsaCardOnInitialLoad = v5,
        shouldShowOsaCardNow = v6,
        isFriendsConversation = v4,
        willShowOsaCard = nil,
        isOsaCardReady = v7,
    }
end

function ChatConversationContainer(a1)
    -- Line: 191
    -- upvalues: Cryo (val), u357 (val), useAnalytics (val), React (val), RoactChatAnalytics (val), useMapDispatch (val)
    -- upvalues: mapDispatchToProps (val), useGetConversationFromId (val), useRecipientIds (val), HttpService (val)
    -- upvalues: useLocalUserId (val), useChatIsVisible (val), useIsChatUserMessagesEnabled (val)
    -- upvalues: useIsChatEnabled (val), useDispatch (val), FFlagAppChatPerfTracking (val)
    -- upvalues: FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val), useEffect (val)
    -- upvalues: FFlagAppChatNavigateBackIfOSAUnacknowledged (val), FFlagAppChatShowOSAOnPageEntry (val)
    -- upvalues: RoactNavigation (val), navigateWithOsaGate (val), shouldShowOSAForConversation (val)
    -- upvalues: shouldShowU13ChatOptInForConversation (val), useSignal (val), interventionTreatmentShownSignal (val)
    -- upvalues: Constants (val), FFlagAppChatUseUserProfileHydration (val), useProfileNames (val)
    -- upvalues: getOtherParticipants (val), UserProfiles (val), getConversationTitle (val), useGetUsers (val)
    -- upvalues: useGetUsersTyping (val), SignalsMigrationConfig (val), useMessageItemList (val)
    -- upvalues: selectMessagesPure (val), getOsaState (val), EnumMessageTypes (val), EnumCustomEntryTypes (val)
    -- upvalues: FFlagAppChatConversationLoadingSkeleton (val), useSelector (val), AppChatNetworking (val)
    -- upvalues: RoduxNetworking (val), getCombinedNameFromProfileNames (val), GetFFlagEnableAppChatInExperience (val)
    -- upvalues: useIsInExperience (val), GetReplyingToStore (val), GetConversationMessageViewModelStore (val)
    -- upvalues: useSignalState (val), useLocalization (val), useTelemetry (val), ChatConversationTelemetryLayer (val)
    -- upvalues: ChatConversationTelemetryState (val), useIsUserPending (val)
    -- upvalues: useCallbackWithDynamicConversationId (val), Logger (val), seedConversationTopModalFromRequest (val)
    -- upvalues: FFlagDebugEnableTCDoubleOptIn_DEV (val), useKeybind (val), FFlagTCUpsellModalEnabled_DEV (val)
    -- upvalues: useShouldShowConversationOverlay (val), useChatTimeoutDetailsFromHydration (val)
    -- upvalues: ChatConversationTelemetryEvents (val), u349 (val), isSyntheticSystemMessageId (val), IXPService (val)
    -- upvalues: u355 (val), ConversationChannels (val), useIsExternalNavigationAvailable (val), EnumScreens (val)
    -- upvalues: Conversation (val), GenericDialogType (val), Parent (val)
    -- upvalues: FFlagAppChatReactiveFeatureRestrictions (val), getAllRemainingOlderMessages (val)
    -- upvalues: getOlderMessages (val), FIntAppChatGetAllMessagesDepth (val), PendingStateConversationPage (val)
    -- upvalues: ChatConversation (val)
    local moderationType, userPendingStatus, v1, v2, v3, v4
    local u6 = Cryo.Dictionary.join(u357, a1)
    local u8 = useAnalytics()
    local useCallback = React.useCallback
    local v5 = {u6.openViewProfile, u8}
    local u15 = useCallback(
        function(a1) -- Line: 194; upvalues: u8 (val), RoactChatAnalytics (upval), u6 (val)
            u8:navigate(RoactChatAnalytics.NavigationEvents.ChatConversationProfile)
            u6.openViewProfile(a1)
        end,
        v5
    )
    local v6 = useMapDispatch(mapDispatchToProps)
    local u21 = useGetConversationFromId(u6.conversationId)
    local u25 = useRecipientIds(u21)
    local success, err = pcall(function() -- Line: 202; upvalues: HttpService (upval), u25 (val)
        return HttpService:JSONEncode(u25)
    end)
    local v7 = if not success then "[]" else err
    local v8 = nil
    local v9 = nil
    local u36 = useLocalUserId()
    local v10 = useChatIsVisible()
    local v11 = useIsChatUserMessagesEnabled()
    local u42 = useIsChatEnabled()
    local u44 = useDispatch()

    if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and AppChatPerfTracker.Hooks then
        local v12 = AppChatPerfTracker.getEventName(AppChatPerfTracker.Events.ChatConversationTTI)
            or ""
        AppChatPerfTracker.Hooks.useTTIRenderAndMountedTracking(v12)
    end

    local v13 = {u42, u6.navigateToChatLanding}
    useEffect(
        function() -- Line: 224; upvalues: u42 (val), u6 (val)
            if not u42 then
                u6.navigateToChatLanding()
            end
        end,
        v13
    )

    if FFlagAppChatNavigateBackIfOSAUnacknowledged then
        local v14
        local u79 = if not u6.navigation then
            false
        else
            if not u6.navigation.getParam then
                false
            else
                u6.navigation.getParam("isNavigatedFromGroupOSAJoin", false)

        if not FFlagAppChatShowOSAOnPageEntry then
            v14 = {u21, u6.navigateToChatLanding, u79}
            useEffect(
                function()
                    -- Line: 258
                    -- upvalues: u79 (val), shouldShowOSAForConversation (upval), u21 (ref), u6 (val)
                    if not u79 and shouldShowOSAForConversation(u21) then
                        u6.navigateToChatLanding()
                    end
                end,
                v14
            )
        else
            v14 = {u6.navigation, u6.conversationId, u44}
            useEffect(
                function()
                    -- Line: 237
                    -- upvalues: u6 (val), RoactNavigation (upval), navigateWithOsaGate (upval), u44 (val)
                    if u6.navigation and u6.navigation.addListener then
                        local u12 = u6.navigation.addListener(
                            RoactNavigation.Events.WillFocus,
                            function() -- Line: 241; upvalues: navigateWithOsaGate (upval), u6 (upval), u44 (upval)
                                navigateWithOsaGate({
                                    conversationId = u6.conversationId,
                                    dispatch = u44,
                                    onAccepted = function() -- Line: 245
                                    end,
                                    onDeclined = function() -- Line: 246; upvalues: u6 (upval)
                                        u6.navigateToChatLanding()
                                    end,
                                })
                            end
                        )
                        return function() -- Line: 251; upvalues: u12 (val)
                            if u12 then
                                u12:remove()
                            end
                        end
                    end
                end,
                v14
            )
        end
    end

    if FFlagAppChatShowOSAOnPageEntry then
        v13 = {u21, u6.conversationId, u44}
        useEffect(
            function()
                -- Line: 268
                -- upvalues: u21 (ref), shouldShowOSAForConversation (upval)
                -- upvalues: shouldShowU13ChatOptInForConversation (upval), navigateWithOsaGate (upval), u6 (val)
                -- upvalues: u44 (val)
                if not u21 then
                    return
                end

                local v1 = shouldShowOSAForConversation(u21)
                local v2 = shouldShowU13ChatOptInForConversation(u21)

                if v1 or v2 then
                    navigateWithOsaGate({
                        conversationId = u6.conversationId,
                        dispatch = u44,
                        onAccepted = function() -- Line: 278
                        end,
                        onDeclined = function() -- Line: 279; upvalues: u6 (upval)
                            u6.navigateToChatLanding()
                        end,
                    })
                end
            end,
            v13
        )
    end

    local useCallback_2 = React.useCallback
    local v15 = {u6.releaseInputBarFocus}

    useSignal(
        interventionTreatmentShownSignal,
        useCallback_2(
            function(a1) -- Line: 295; upvalues: Constants (upval), u6 (val)
                if a1 == Constants.TreatmentType.PartyChatNudgeDialog
                    or a1 == Constants.TreatmentType.PartyChatTimeoutDialog then
                    u6.releaseInputBarFocus()
                end
            end,
            v15
        )
    )

    if not FFlagAppChatUseUserProfileHydration then
        v8 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = getOtherParticipants(u21, u36),
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v9 = useProfileNames(getOtherParticipants(u21, u36))
    end

    local u157 = getConversationTitle(u21)
    local u159 = useGetUsers()
    local v16 = useGetUsersTyping(u6.conversationId)
    local u171 = React.useRef({
        itemList = {},
        previousMessagesState = {},
        previousSendingMessagesState = {},
        previousMessagesResult = {},
    })
    local u182 = nil

    if SignalsMigrationConfig.shouldReadMessageListFromSignalsStore then
        u182 = useMessageItemList(u6.conversationId, u159, u36, u21)
    end

    local useMemo = React.useMemo
    local v17 = {u21, u6.conversationId, u159, u36, u182}
    local u198 = useMemo(
        function()
            -- Line: 330
            -- upvalues: SignalsMigrationConfig (upval), u182 (ref), FFlagAppChatPerfTracking (upval)
            -- upvalues: FFlagAppChatMessageTTIMilestones (upval), AppChatPerfTracker (upval), u6 (val), u171 (val)
            -- upvalues: selectMessagesPure (upval), u21 (ref), u159 (val), u36 (val)
            local v1

            if SignalsMigrationConfig.shouldReadMessageListFromSignalsStore then
                return u182
            end

            local v2 = FFlagAppChatPerfTracking
                and FFlagAppChatMessageTTIMilestones
                    and AppChatPerfTracker.isActive(
                        AppChatPerfTracker.Events.ChatConversationTTI,
                        {conversationId = u6.conversationId}
                    )

            if v2 then
                v1 = {conversationId = u6.conversationId}
                AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingStarted.Name, v1)
                AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingStarted.Name, AppChatPerfTracker.Milestone.DataProcessingStarted.Subphase.DataUpdate, v1)
            end

            u171.current = selectMessagesPure(
                {
                    conversation = u21,
                    conversationId = u6.conversationId,
                    Users = u159,
                    localUserId = u36,
                },
                u171.current
            )

            if v2 then
                v1 = {conversationId = u6.conversationId}
                AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingCompleted.Name, v1)
                AppChatPerfTracker.trackSubphase(AppChatPerfTracker.Events.ChatConversationTTI, AppChatPerfTracker.Milestone.DataProcessingCompleted.Name, AppChatPerfTracker.Milestone.DataProcessingCompleted.Subphase.DataUpdate, v1)
            end

            return u171.current.itemList
        end,
        v17
    )
    local u225 = getOsaState(u21, u36, v8, if not FFlagAppChatUseUserProfileHydration then nil else v9)
    local useMemo_2 = React.useMemo
    local v18 = {
        u198,
        u21,
        u225.shouldShowOsaCardOnInitialLoad,
        u225.shouldShowOsaCardInConversation,
        u225.shouldShowOsaCardNow,
        u225.fetchedOldestMessage,
    }
    v17 = useMemo_2(
        function()
            -- Line: 387
            -- upvalues: u225 (val), u198 (val), EnumMessageTypes (upval), EnumCustomEntryTypes (upval)
            if u225.shouldShowOsaCardOnInitialLoad and not u225.fetchedOldestMessage then
                return {}
            end

            local v1 = table.clone(u198)

            if u225.shouldShowOsaCardNow then
                table.insert(
                    v1,
                    {
                        messageType = EnumMessageTypes.Custom,
                        customEntryType = EnumCustomEntryTypes.OsaContextCardOneToOne,
                        stable_key = EnumCustomEntryTypes.OsaContextCardOneToOne,
                    }
                )
            end

            return v1
        end,
        v18
    )
    local v19 = false

    if FFlagAppChatConversationLoadingSkeleton then
        local isOsaCardReady, v20, willShowOsaCard
        v18 = useSelector(function(a1) -- Line: 416; upvalues: AppChatNetworking (upval), u6 (val)
            return AppChatNetworking.rodux.GetOlderMessages.getStatus(a1, u6.conversationId)
        end)

        if u225.isFriendsConversation then
            isOsaCardReady = u225.isOsaCardReady
            willShowOsaCard = u225.willShowOsaCard
        elseif not u225.shouldShowOsaCardOnInitialLoad then
            v20 = true

            if v18 ~= RoduxNetworking.Enum.NetworkStatus.Done then
                v20 = u225.fetchedOldestMessage == true
            end

            isOsaCardReady = v20
            v20 = true

            if v18 ~= RoduxNetworking.Enum.NetworkStatus.NotStarted then
                v20 = v18 == RoduxNetworking.Enum.NetworkStatus.Fetching
            end

            willShowOsaCard = v20
        else
            local isOsaCardReady_2 = false

            if u225.fetchedOldestMessage == true then
                isOsaCardReady_2 = u225.isOsaCardReady
            end

            isOsaCardReady = isOsaCardReady_2
            willShowOsaCard = true
        end

        v20 = React.useRef({hasLoadedFirstPage = false})

        if v20.current.conversationId ~= u6.conversationId then
            v20.current = {hasLoadedFirstPage = false, conversationId = u6.conversationId}
        end

        v20.current.hasLoadedFirstPage = v20.current.hasLoadedFirstPage or isOsaCardReady
        v19 = u21 and not v20.current.hasLoadedFirstPage and willShowOsaCard
    end

    v18 = if not FFlagAppChatUseUserProfileHydration then
        if not v16[1] then
            nil
        else
            if not v8.data then
                nil
            else
                UserProfiles.Selectors.getCombinedNameFromId(v8.data, v16[1].id)
    else
        getCombinedNameFromProfileNames(v9, v16[1] and v16[1].id)
    local v21 = if not FFlagAppChatUseUserProfileHydration then
        if not v16[2] then
            nil
        else
            if not v8.data then
                nil
            else
                UserProfiles.Selectors.getCombinedNameFromId(v8.data, v16[2].id)
    else
        getCombinedNameFromProfileNames(v9, v16[2] and v16[2].id)
    local v22 = true

    if #v16 ~= 1 then
        if #v16 == 2 then
            if not v18 or not v21 then
                v22 = false
            end
        end
    elseif not v18 then
        v22 = false
    elseif #v16 == 2 then
        if not v18 or not v21 then
            v22 = false
        end
    end

    local u409 = GetFFlagEnableAppChatInExperience()

    if u409 then
        u409 = useIsInExperience()
    end

    local v23 = GetReplyingToStore(false)
    local conversationMessageStore = (GetConversationMessageViewModelStore(false)).conversationMessageStore
    local v24 = nil
    local v25 = nil
    local v26 = useSignalState(v23.getMessageId)

    if v26 then
        local v27
        local v28 = conversationMessageStore.messages(false)[v26]
        v25 = (if not v28 or not v28.sender_user_id then
            nil
        else
            tostring(v28.sender_user_id))
            == u36
        v24 = if not FFlagAppChatUseUserProfileHydration then
            if v25 then
                nil
            else
                if not v27 then
                    nil
                else
                    if not v8.data then
                        nil
                    else
                        UserProfiles.Selectors.getCombinedNameFromId(v8.data, v27)
        else
            if not v25 then getCombinedNameFromProfileNames(v9, v27) else nil
    end

    local u550 = useLocalization({
        chatInputPlaceholder = u6.chatInputPlaceholderKey,
        replyChatInputPlaceholder = {u6.replyChatInputPlaceholderKey, DISPLAY_NAME = v24},
        replyToYourselfChatInputPlaceholder = u6.replyToYourselfChatInputPlaceholderKey,
        invalidMessageTypeText = u6.notImplementedMessageTypeKey,
        messageDefaultNoticeText = u6.messageDefaultNoticeKey,
        messageModeratedNoticeText = u6.messageModeratedNoticeKey,
        messageHiddenNoticeText = u6.messageHiddenNoticeKey,
        networkErrorText = u6.networkErrorTextKey,
        newText = u6.newTextKey,
        schedulePartyText = u6.schedulePartyTextKey,
        unknownUserText = u6.unknownUserTextKey,
        oneUserTyping = {"Feature.Chat.Message.OneUserTyping", DISPLAY_NAME = v18},
        twoUsersTyping = {"Feature.Chat.Message.TwoUsersTyping", DISPLAY_NAME_1 = v18, DISPLAY_NAME_2 = v21},
        severalUsersTyping = u6.severalUsersTyping,
        bottomModalText = u6.chatUnavailableWithUserKey,
        inputBarDisabledText = u6.inputBarDisabledKey,
    })
    local u554 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local u557 = ChatConversationTelemetryState.useMergeState()
    local u560 = ChatConversationTelemetryState.useClearState()

    if not u21 then
        moderationType = Cryo.None
    else
        moderationType = u21.moderationType

        if not moderationType then
            moderationType = Cryo.None
        end
    end

    if not u21 then
        userPendingStatus = Cryo.None
    else
        userPendingStatus = u21.userPendingStatus

        if not userPendingStatus then
            userPendingStatus = Cryo.None
        end
    end

    local v29 = {u557, u6.conversationId, moderationType, userPendingStatus}
    useEffect(
        function() -- Line: 523; upvalues: u557 (val), u6 (val), moderationType (val), userPendingStatus (val)
            u557({
                conversationId = u6.conversationId,
                moderationType = moderationType,
                userPendingStatus = userPendingStatus,
            })
        end,
        v29
    )

    local u613 = useIsUserPending(
        u21 or {}
    )
    local source = u21

    if source then
        source = u21.source
    end

    local u625, u626 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, u6.conversationId)
    local v30 = {u6.conversationId, u626, u409, u613, source}

    useEffect(
        function()
            -- Line: 538
            -- upvalues: u626 (val), u613 (val), source (val), u44 (val), AppChatNetworking (upval), u6 (val)
            -- upvalues: u409 (val), Logger (upval), u625 (val), seedConversationTopModalFromRequest (upval)
            if not u626 then
                return
            end

            if u613 and source == "channels" then
                (u44((AppChatNetworking.rodux.GetPendingStateModal.API(u6.conversationId, u409)))):catch(function(a1)
                    -- Line: 544
                    -- upvalues: Logger (upval)
                    Logger:warning((("GetPendingStateModal error in ChatConversationContainer %*"):format((tostring(a1)))))
                end)
            end

            if not u613 then
                local v1 = u44(
                    u625({
                        modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationTopModal,
                        isInExperience = u409,
                    })
                )
                ;(seedConversationTopModalFromRequest(v1, u6.conversationId)):catch(function(a1)
                    -- Line: 557
                    -- upvalues: Logger (upval)
                    Logger:warning((("GetModalSequence for ConversationTopModal error in ChatConversationContainer %*"):format((tostring(a1)))))
                end)
            end
        end,
        v30
    )

    local u688, u689 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, u6.conversationId)
    local v31 = {u689, u6.conversationId, u613, u409, moderationType}

    useEffect(
        function()
            -- Line: 568
            -- upvalues: u613 (val), u689 (val), u44 (val), u688 (val), AppChatNetworking (upval), u409 (val)
            -- upvalues: Logger (upval)
            if not u613 and u689 then
                (u44(
                    (u688({
                        modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationOverlay,
                        isInExperience = u409,
                    }))
                )):catch(function(a1) -- Line: 573; upvalues: Logger (upval)
                    Logger:warning((("GetModalSequence error in ChatConversationContainer %*"):format((tostring(a1)))))
                end)
            end
        end,
        v31
    )

    if FFlagDebugEnableTCDoubleOptIn_DEV then
        v1 = {keyCode = Enum.KeyCode.O, modifierKey = Enum.ModifierKey.Ctrl}
        v2 = {u44, u6.conversationId}

        useKeybind(
            v1,
            function() -- Line: 580; upvalues: Logger (upval), u44 (val), u6 (val), AppChatNetworking (upval)
                Logger:debug("Ctrl + O pressed, showing new TC double opt in banner")

                u44({
                    type = "DEBUG_ShowNewTopModal",
                    conversationId = u6.conversationId,
                    modalVariant = AppChatNetworking.Constants.ConversationTopModal.AddTrustedConnection,
                })
            end,
            v2
        )

        v1 = {keyCode = Enum.KeyCode.P, modifierKey = Enum.ModifierKey.Ctrl}
        v2 = {u44, u6.conversationId}

        useKeybind(
            v1,
            function() -- Line: 589; upvalues: Logger (upval), u44 (val), u6 (val), AppChatNetworking (upval)
                Logger:debug("Ctrl + P pressed, showing new TC double opt in request banner")

                u44({
                    type = "DEBUG_ShowNewTopModal",
                    conversationId = u6.conversationId,
                    modalVariant = AppChatNetworking.Constants.ConversationTopModal.TrustedConnectionRequest,
                })
            end,
            v2
        )
    end

    if FFlagTCUpsellModalEnabled_DEV then
        v1 = {keyCode = Enum.KeyCode.L, modifierKey = Enum.ModifierKey.Ctrl}
        v2 = {u44, u6.conversationId}

        useKeybind(
            v1,
            function() -- Line: 600; upvalues: Logger (upval), u44 (val), u6 (val), AppChatNetworking (upval)
                Logger:debug("Ctrl + L pressed, showing new TC created overlay")

                u44({
                    type = "DEBUG_ShowNewTCOverlay",
                    conversationId = u6.conversationId,
                    modalVariant = AppChatNetworking.Constants.ConversationOverlay.TrustedConnectionCreated,
                })
            end,
            v2
        )
    end

    local u739, u740 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, u6.conversationId)
    local v32 = {u6.conversationId, u740, u409, u44, u739}

    useEffect(
        function()
            -- Line: 614
            -- upvalues: u740 (val), u44 (val), u739 (val), AppChatNetworking (upval), u409 (val), Logger (upval)
            if not u740 then
                return
            end

            ;(u44(
                (u739({
                    modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationBottomModal,
                    isInExperience = u409,
                }))
            )):catch(function(a1) -- Line: 622; upvalues: Logger (upval)
                Logger:warning((("GetModalSequence for ConversationBottomModal error in ChatConversationContainer %*"):format((tostring(a1)))))
            end)
        end,
        v32
    )

    local u755 = useShouldShowConversationOverlay(u6.conversationId)
    local v33 = {u755, u6.conversationId}

    useEffect(
        function() -- Line: 631; upvalues: u755 (val), u6 (val)
            if u755 then
                u6.navigateToConversationOverlay()
            end
        end,
        v33
    )

    v32 = useSignalState(
        (useChatTimeoutDetailsFromHydration({conversationId = u6.conversationId, conversationModerationType = moderationType}))
    )
    local isTimedOut = v32.isTimedOut
    local timeoutEndTimestamp = v32.timeoutEndTimestamp
    local v34 = {u6.conversationId}

    useEffect(
        function() -- Line: 646; upvalues: u554 (val), ChatConversationTelemetryEvents (upval), u198 (val)
            u554.emit(
                ChatConversationTelemetryEvents.ScreenRendered,
                {loadedMessageCount = #u198}
            )
        end,
        v34
    )

    if u349 then
        local v35 = u198[1]
        local id = if not v35 then nil else v35.id
        local v36 = {u6.conversationId, id}

        useEffect(
            function()
                -- Line: 660
                -- upvalues: isSyntheticSystemMessageId (upval), id (val), IXPService (upval), u355 (upval)
                if isSyntheticSystemMessageId(id) then
                    IXPService:LogFlagLinkedUserLayerExposure(u355)
                end
            end,
            v36
        )
    end

    v34 = {u554, u560}
    local v37 = React.useCallback(
        function(a1)
            -- Line: 667
            -- upvalues: u554 (val), ChatConversationTelemetryEvents (upval), u560 (val)
            -- types: a1: string
            u554.emit(
                ChatConversationTelemetryEvents.ScreenExit,
                {conversationExitType = a1}
            )

            u560()
        end,
        v34
    )
    u21 = u21 or {}
    local u904 = false

    if u21.participantPendingStatus ~= ConversationChannels.UserPendingStatus.Pending then
        u904 = v11
    end

    local v38 = not u904 and v11
    local u913 = useIsExternalNavigationAvailable({EnumScreens.ViewUserProfile})
    local u920 = u21.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
    local u925 = useSelector(function(a1) -- Line: 687; upvalues: u920 (val), u21 (ref)
        return u920 and u21.initiator == a1.LocalUserId
    end)

    local function v39(a1)
        -- Line: 692
        -- upvalues: u913 (val), EnumScreens (upval), u15 (val), u6 (val), GenericDialogType (upval), u613 (val)
        -- upvalues: u920 (val), u925 (val)
        if u913[EnumScreens.ViewUserProfile] then
            u15(a1)
            return
        end

        u6.navigateToScreen(
            GenericDialogType.ParticipantDialog,
            {
                conversationId = u6.conversationId,
                participantId = a1,
                showRemoveUserButton = not u613 and u920 and u925,
            },
            true
        )
    end

    local replyToYourselfChatInputPlaceholder = if not v26 then
        u550.chatInputPlaceholder
    else
        if not v25 then u550.replyChatInputPlaceholder else u550.replyToYourselfChatInputPlaceholder
    local v40 = {u157, u6.updateConversationTitle}

    useEffect(
        function() -- Line: 710; upvalues: u6 (val), u157 (ref)
            u6.updateConversationTitle(u157)
        end,
        v40
    )

    local useCallback_4 = React.useCallback
    v40 = {u6.releaseInputBarFocus}
    local v41 = useCallback_4(
        function() -- Line: 714; upvalues: Parent (upval), u6 (val), FFlagAppChatReactiveFeatureRestrictions (upval)
            local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
            local showFeatureRestriction = require(Parent.UniversalFeatureRestrictions.showFeatureRestriction)
            local v1 = {
                onShown = u6.releaseInputBarFocus,
                onAppeal = function() -- Line: 719
                end,
            }

            if FFlagAppChatReactiveFeatureRestrictions then
                local partyChatTimeoutReceivedSignal = require(Parent.InterventionShared).Signals.partyChatTimeoutReceivedSignal

                function v1.onAcknowledgementSuccess() -- Line: 724; upvalues: partyChatTimeoutReceivedSignal (val)
                    partyChatTimeoutReceivedSignal:fire(nil)
                end
            end

            showFeatureRestriction(AbuseVector.PartyChat, v1)
        end,
        v40
    )
    local v42, u1095 = React.useState(u6.navigation and u6.navigation.isFocused and u6.navigation.isFocused())
    local v43 = nil
    local u1112 = nil

    if FFlagAppChatPerfTracking then
        v43 = v42

        if u6.isFocused and not u6.isFocused() then
            v43 = false
        end

        u1112 = v43 and not u613
    end

    local v44 = nil

    if FFlagAppChatPerfTracking then
        local u1118 = React.useRef(false)
        local useEffect_2 = React.useEffect
        v3 = {u6.conversationId, u904}

        useEffect_2(
            function() -- Line: 752; upvalues: u1118 (val), u904 (val)
                u1118.current = not u904
            end,
            v3
        )

        local useCallback_5 = React.useCallback
        v3 = {u6.conversationId, v42, u613, #u198}
        local u1159 = useCallback_5(
            function(a1)
                -- Line: 756
                -- upvalues: AppChatPerfTracker (upval), u6 (val), u1112 (ref), u1118 (val), Logger (upval), u198 (val)
                -- types: a1: string
                if AppChatPerfTracker.isActive(
                        AppChatPerfTracker.Events.ChatConversationTTI,
                        {conversationId = u6.conversationId}
                    )
                    and u1112 then
                    if not u1118.current then
                        Logger:debug("TTI: Messages ready but waiting for input bar (chatInputBarReady={}, reason={})", u1118.current, a1)
                        return
                    end

                    AppChatPerfTracker.finish(
                        AppChatPerfTracker.Events.ChatConversationTTI,
                        {conversationId = u6.conversationId, numElementsRendered = #u198}
                    )
                end
            end,
            v3
        )
        local useEffect_3 = React.useEffect
        local v45 = {u1159, #u198, u6.conversationId}

        useEffect_3(
            function() -- Line: 780; upvalues: u1159 (val)
                u1159("messages_ready")
            end,
            v45
        )

        v45 = {u1159}
        v44 = React.useCallback(
            function() -- Line: 784; upvalues: u1118 (val), u1159 (val)
                u1118.current = true
                u1159("input_bar_ready")
            end,
            v45
        )
    end

    if FFlagAppChatPerfTracking then
        local u1179 = React.useRef(nil)
        local useEffect_4 = React.useEffect
        v3 = {u6.conversationId}

        useEffect_4(
            function()
                -- Line: 798
                -- upvalues: Logger (upval), u6 (val), u1179 (val), FFlagAppChatMessageTTIMilestones (upval)
                -- upvalues: AppChatPerfTracker (upval)
                Logger:debug("Perf: Resetting message perf tracking for conversation {}", u6.conversationId)

                u1179.current = nil
                local v1 = {conversationId = u6.conversationId}

                if FFlagAppChatMessageTTIMilestones then
                    AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendTTI, v1)
                    AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveTTI, v1)

                    return
                end

                AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendToPendingRender, v1)
                AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendResponseToFinalRender, v1)
                AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendToFinalRender, v1)
                AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveToRender, v1)
            end,
            v3
        )

        local useEffect_5 = React.useEffect
        v3 = {u198, u36, u6.conversationId}

        useEffect_5(
            function()
                -- Line: 816
                -- upvalues: u198 (val), u6 (val), u36 (val), u1179 (val), FFlagAppChatMessageTTIMilestones (upval)
                -- upvalues: AppChatPerfTracker (upval)
                local v1 = u198[1]

                if v1 and v1.id then
                    local v2 = {conversationId = u6.conversationId}
                    local v3 = v1.senderTargetId == u36
                    local v4 = not v1.isSending

                    if v4 then
                        v4 = true

                        if v1.senderType ~= "system" then
                            v4 = not v3
                        end
                    end

                    if not v4 then
                        if not FFlagAppChatMessageTTIMilestones then
                            if AppChatPerfTracker.isActive(AppChatPerfTracker.Events.MessageReceiveToRender, v2) then
                                AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveToRender, v2)
                            end
                        elseif AppChatPerfTracker.isActive(AppChatPerfTracker.Events.MessageReceiveTTI, v2) then
                            AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveTTI, v2)
                        end
                    elseif v1.id ~= u1179.current then
                        u1179.current = v1.id

                        if not FFlagAppChatMessageTTIMilestones then
                            AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageReceiveToRender, v2)
                        else
                            AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageReceiveTTI, v2)
                        end
                    end

                    if not v3 then
                        return
                    end

                    if FFlagAppChatMessageTTIMilestones then
                        if v1.isSending then
                            AppChatPerfTracker.trackMilestone(AppChatPerfTracker.Events.MessageSendTTI, AppChatPerfTracker.Milestone.FunctionallyReady, v2)
                            return
                        end

                        AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendTTI, v2)

                        return
                    end

                    if v1.isSending then
                        AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendToPendingRender, v2)
                        return
                    end

                    AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendResponseToFinalRender, v2)
                    AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendToFinalRender, v2)
                end
            end,
            v3
        )
    end

    local v46 = {u6.navigation, u6.conversationId}
    useEffect(
        function()
            -- Line: 880
            -- upvalues: u6 (val), RoactNavigation (upval), FFlagAppChatPerfTracking (upval), u1095 (val)
            -- upvalues: AppChatPerfTracker (upval)
            local navigation = u6.navigation

            if navigation then
                navigation = u6.navigation.addListener

                if navigation then
                    navigation = u6.navigation.addListener(
                        RoactNavigation.Events.WillBlur,
                        function(a1)
                            -- Line: 883
                            -- upvalues: FFlagAppChatPerfTracking (upval), u1095 (upval), AppChatPerfTracker (upval)
                            -- upvalues: u6 (upval)
                            if FFlagAppChatPerfTracking then
                                local isOverlay = a1
                                    and a1.action
                                        and a1.action.params
                                            and a1.action.params.isOverlay
                                    or false
                                u1095(isOverlay)

                                if isOverlay
                                    or not AppChatPerfTracker.isActive(
                                        AppChatPerfTracker.Events.ChatConversationTTI,
                                        {conversationId = u6.conversationId}
                                    ) then
                                    return
                                end

                                AppChatPerfTracker.cancel(
                                    AppChatPerfTracker.Events.ChatConversationTTI,
                                    {conversationId = u6.conversationId}
                                )

                                return
                            end

                            if a1
                                and a1.action
                                and a1.action.params
                                and a1.action.params.isOverlay then
                                u1095(true)
                                return
                            end

                            u1095(false)
                        end
                    )
                end
            end

            local navigation_2 = u6.navigation

            if navigation_2 then
                navigation_2 = u6.navigation.addListener

                if navigation_2 then
                    navigation_2 = u6.navigation.addListener(
                        RoactNavigation.Events.WillFocus,
                        function(a1) -- Line: 914; upvalues: u1095 (upval)
                            u1095(true)
                        end
                    )
                end
            end

            return function() -- Line: 918; upvalues: navigation (val), navigation_2 (val)
                if navigation then
                    navigation.remove()
                end

                if navigation_2 then
                    navigation_2.remove()
                end
            end
        end,
        v46
    )

    v46 = {u225.shouldShowOsaCardOnInitialLoad}
    useEffect(
        function()
            -- Line: 929
            -- upvalues: u225 (val), u44 (val), getAllRemainingOlderMessages (upval), getOlderMessages (upval), u6 (val)
            -- upvalues: FIntAppChatGetAllMessagesDepth (upval), u550 (val)
            if u225.shouldShowOsaCardOnInitialLoad then
                local v1 = FIntAppChatGetAllMessagesDepth
                ;(u44((getAllRemainingOlderMessages(getOlderMessages, u6.conversationId, v1)))):catch(function()
                    -- Line: 933
                    -- upvalues: u6 (upval), u550 (upval)
                    u6.navigateToToast({toastProps = {toastContent = {toastTitle = u550.networkErrorText}}})
                end)
            end
        end,
        v46
    )

    local getCanAccessParty = u6.getCanAccessParty

    if FFlagAppChatPerfTracking then
        if not v43 then
            return nil
        end

        if u613 then
            return (React.createElement(
                PendingStateConversationPage,
                {
                    conversationId = u6.conversationId,
                    topBarHeight = u6.topBarHeight,
                    networkErrorText = u550.networkErrorText,
                    navigateToToast = u6.navigateToToast,
                    wideMode = u6.wideMode,
                    onConversationUnmount = v37,
                    navigateBack = u6.navigateBack,
                }
            ))
        end

        local createElement_2 = React.createElement
        local join = Cryo.Dictionary.join
        v4 = {
            moreMenuEnabled = getCanAccessParty,
            conversation = u21,
            conversationTitle = u157,
            itemList = v17,
            localUserId = u36,
            openGameDetailsPage = u6.openGameDetailsPage,
            openViewProfile = v39,
            readingMessagesIsEnabled = u6.getReadingMessagesIsEnabled(),
            Users = u159,
            usersTyping = v16,
            displayNamesAvailable = v22,
            onConversationUnmount = v37,
            recipientIdsSerialized = v7,
            chatIsVisible = v10,
            chatInputPlaceholder = replyToYourselfChatInputPlaceholder,
            replyingToMessageId = v26,
            shouldShowChatInputBar = u904,
            shouldShowLegacyBottomModal = v38,
            shouldDisableChatInputBar = isTimedOut,
            onChatInputBarReady = if not FFlagAppChatPerfTracking then nil else v44,
            inputBarDisabledEndTimestampDisplay = timeoutEndTimestamp,
            onDisabledInputBarActivated = v41,
        }
        local shouldShowOsaCardOnInitialLoad = u225.shouldShowOsaCardOnInitialLoad
            and u225.fetchedOldestMessage
        v4.scrollToTopOnInitialOsaLoad = shouldShowOsaCardOnInitialLoad
        v4.openMessageListAtStart = u225.shouldShowOsaCardOnInitialLoad
        v4.navigateToSquadLobby = if not getCanAccessParty then nil else u6.navigateToSquadLobby
        v4.shouldHideMoreMenuButton = if not getCanAccessParty then nil else not u904
        v4.isInitialMessageLoading = if not FFlagAppChatConversationLoadingSkeleton then nil else v19

        return (createElement_2(ChatConversation, (join(u6, v6, u550, v4))))
    end

    if not v42 then
        return nil
    end

    if u6.isFocused and not u6.isFocused() then
        return nil
    end

    if u613 then
        return (React.createElement(
            PendingStateConversationPage,
            {
                conversationId = u6.conversationId,
                topBarHeight = u6.topBarHeight,
                networkErrorText = u550.networkErrorText,
                navigateToToast = u6.navigateToToast,
                wideMode = u6.wideMode,
                onConversationUnmount = v37,
                navigateBack = u6.navigateBack,
                style = u6.style,
            }
        ))
    end

    local createElement_4 = React.createElement
    local join_2 = Cryo.Dictionary.join
    v4 = {
        moreMenuEnabled = getCanAccessParty,
        conversation = u21,
        conversationTitle = u157,
        itemList = v17,
        localUserId = u36,
        openGameDetailsPage = u6.openGameDetailsPage,
        openViewProfile = v39,
        readingMessagesIsEnabled = u6.getReadingMessagesIsEnabled(),
        Users = u159,
        usersTyping = v16,
        displayNamesAvailable = v22,
        onConversationUnmount = v37,
        recipientIdsSerialized = v7,
        chatIsVisible = v10,
        chatInputPlaceholder = replyToYourselfChatInputPlaceholder,
        replyingToMessageId = v26,
        shouldShowChatInputBar = u904,
        shouldShowLegacyBottomModal = v38,
        shouldDisableChatInputBar = isTimedOut,
        onChatInputBarReady = if not FFlagAppChatPerfTracking then nil else v44,
        inputBarDisabledEndTimestampDisplay = timeoutEndTimestamp,
        onDisabledInputBarActivated = v41,
    }
    local shouldShowOsaCardOnInitialLoad_2 = u225.shouldShowOsaCardOnInitialLoad
        and u225.fetchedOldestMessage
    v4.scrollToTopOnInitialOsaLoad = shouldShowOsaCardOnInitialLoad_2
    v4.openMessageListAtStart = u225.shouldShowOsaCardOnInitialLoad
    v4.navigateToSquadLobby = if not getCanAccessParty then nil else u6.navigateToSquadLobby
    v4.shouldHideMoreMenuButton = if not getCanAccessParty then nil else not u904
    v4.isInitialMessageLoading = if not FFlagAppChatConversationLoadingSkeleton then nil else v19

    return (createElement_4(ChatConversation, (join_2(u6, v6, u550, v4))))
end

return UniversalAppPolicy_3.connect(function(a1) -- Line: 1052
    return {
        viewProfileOnAvatarPressed = a1.getChatTapConversationThumbnail(),
        getCanAccessParty = a1.getCanAccessParty(),
    }
end)(ChatConversationContainer)