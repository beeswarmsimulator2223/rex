-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.ChatEventReceiver2
-- Decompile time: 40.13 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local RoactNavigation = require(Parent.RoactNavigation)
local RoactUtils = require(Parent.RoactUtils)
local Cryo = require(Parent.Cryo)
local AppChatNetworking = require(Parent.AppChatNetworking)
local dependencyArray = RoactUtils.Hooks.dependencyArray
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useLocalization = Localization.Hooks.useLocalization
local useMemo = React.useMemo
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local u52 = require(AppChat.Logger):new("AppChat.Realtime.ChatEventReceiver2")
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local ChangedParticipants = require(AppChat.Conversations.Actions.ChangedParticipants)
local ReceivedUserTyping = require(AppChat.Conversations.Actions.ReceivedUserTyping)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local RenamedGroupConversation = require(AppChat.Conversations.Actions.RenamedGroupConversation)
local FriendConversationCreated = require(AppChat.Conversations.Actions.FriendConversationCreated)
local FriendshipDestroyed = require(AppChat.Actions.FriendshipDestroyed)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local Messages = require(AppChat.Components.ChatConversation.Messages)
local EnumScreens = require(AppChat.EnumScreens)
local getNewMessages = Messages.Thunks.getNewMessages
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local paginateAndRefreshConversations = require(AppChat.Conversations.Thunks.paginateAndRefreshConversations)
local fetchChatMetadata = require(AppChat.Conversations.Thunks.fetchChatMetadata)
local fetchLatestConversationDetails = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local getAllFriendsAsync = require(AppChat.Conversations.Thunks.getAllFriendsAsync)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local multiGetConversationDetails = require(AppChat.Conversations.Thunks.multiGetConversationDetails)
local refreshConversationUnfilteredThreadsDetails = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local CommunicationChannelsTypes = require(script.Parent.CommunicationChannelsTypes)
local handleMessageUpdated = require(script.Parent.handleMessageUpdated)

require(script.Parent.UnfilteredThreadsTypes)

local useChatTrustedConnectionsEvents = require(AppChat.Components.EventReceivers.useChatTrustedConnectionsEvents)
local getFFlagDebugUnfilteredThreads = require(Parent.SharedFlags).getFFlagDebugUnfilteredThreads
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local GetAppLoadedStore = require(AppChat.Stores.GetAppLoadedStore)
local useSignalState = (require(Parent.SignalsReact)).useSignalState

local function chunkAndLogString(a1) -- Line: 61; upvalues: u52 (val)
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3, 800 do
        v1 = i + 800 - 1
        table.insert(v2, (a1:sub(i, v1)))
    end

    for j, k in v2 do
        u52:debug(k)
    end
end

local u195 = {handlesAppShellNotifications = true}

function ChatEventReceiver2(a1)
    -- Line: 82
    -- upvalues: useEffect (val), u52 (val), useSignalState (val), GetAppLoadedStore (val), useSelector (val)
    -- upvalues: Cryo (val), useLocalUserId (val), useIsChatEnabled (val), useIsGroupChatEnabled (val)
    -- upvalues: useIsInExperience (val), useDispatch (val), ChangedParticipants (val), fetchChatMetadata (val)
    -- upvalues: fetchLatestConversationDetails (val), getAllFriendsAsync (val), getNewMessages (val)
    -- upvalues: FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val)
    -- upvalues: ReceivedUserTyping (val), paginateAndRefreshConversations (val), RemovedConversation (val)
    -- upvalues: RenamedGroupConversation (val), u195 (val), useRef (val), useLocalization (val), useCallback (val)
    -- upvalues: RoactNavigation (val), EnumScreens (val), FormFactor (val), RealtimeDelivery (val)
    -- upvalues: FriendshipDestroyed (val), Conversation (val), dependencyArray (val), CommunicationChannelsTypes (val)
    -- upvalues: ConversationChannels (val), FriendConversationCreated (val), FFlagAppChatEnableReactions (val)
    -- upvalues: handleMessageUpdated (val), useMemo (val), getFFlagDebugUnfilteredThreads (val)
    -- upvalues: chunkAndLogString (val), multiGetConversationDetails (val), AppChatNetworking (val)
    -- upvalues: refreshConversationUnfilteredThreadsDetails (val), useChatTrustedConnectionsEvents (val)
    -- types: a1: table
    useEffect(
        function() -- Line: 83; upvalues: u52 (upval)
            u52:info("ChatEventReceiver2 mounted")
            return function() -- Line: 85; upvalues: u52 (upval)
                u52:info("ChatEventReceiver2 unmounted")
            end
        end,
        {}
    )

    local u10 = useSignalState(GetAppLoadedStore(false).getAppLoaded)
    local u13 = useSelector(function(a1) -- Line: 92
        return a1.ChatAppReducer.Conversations
    end)
    local u16 = useSelector(function(a1) -- Line: 95
        return a1.FormFactor
    end)
    local u20 = Cryo.isEmpty(u13)
    local u22 = useLocalUserId()
    local u24 = useIsChatEnabled()
    local u26 = useIsGroupChatEnabled()
    local u28 = useIsInExperience()
    local u30 = useDispatch()

    local function restartMessageReceiveTracking(a1)
        -- Line: 123
        -- upvalues: FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval)
        -- upvalues: AppChatPerfTracker (upval)
        -- types: a1: string
        if not FFlagAppChatPerfTracking then
            return
        end

        local v1 = {conversationId = tostring(a1)}

        if FFlagAppChatMessageTTIMilestones then
            AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveTTI, v1)
            AppChatPerfTracker.start(AppChatPerfTracker.Events.MessageReceiveTTI, v1)

            return
        end

        AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveToRender, v1)
        AppChatPerfTracker.start(AppChatPerfTracker.Events.MessageReceiveToRender, v1)
    end

    local function v1() -- Line: 140; upvalues: u30 (val), paginateAndRefreshConversations (upval)
        u30(paginateAndRefreshConversations())
    end

    local u46 = Cryo.Dictionary.join(u195, a1)
    local u49 = useRef({})
    local v2 = useLocalization({
        networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
        removedFromConversationToastTitle = "Feature.Chat.Message.RemovedFromConversation",
    })
    local networkErrorText = v2.networkErrorText
    local removedFromConversationToastTitle = v2.removedFromConversationToastTitle
    local v3 = {u49.current}
    local u59 = useCallback(
        function(a1, a2) -- Line: 161; upvalues: u49 (val); types: a1: string
            assert(u49.current, "table")

            u49.current[a1] = a2
        end,
        v3
    )
    local v4 = {u46.rnBypassActionSignal, networkErrorText}
    local u65 = useCallback(
        function()
            -- Line: 166
            -- upvalues: u46 (val), RoactNavigation (upval), EnumScreens (upval), networkErrorText (val)
            if u46.rnBypassActionSignal then
                u46.rnBypassActionSignal:fire(
                    (RoactNavigation.Actions.navigate({
                        routeName = EnumScreens.RoactChatToast,
                        params = {toastProps = {toastContent = {toastTitle = networkErrorText}}},
                    }))
                )
            end
        end,
        v4
    )
    local v5 = {u24, u16, u46.activeConversationId, u46.rnBypassActionSignal}

    useEffect(
        function()
            -- Line: 181
            -- upvalues: u24 (val), u46 (val), u52 (upval), RoactNavigation (upval), u16 (val), FormFactor (upval)
            -- upvalues: EnumScreens (upval)
            if not u24 and u46.activeConversationId and u46.rnBypassActionSignal then
                u52:debug("Chat is disabled for our user, navigating away from active conversation")

                local rnBypassActionSignal = u46.rnBypassActionSignal
                local navigate = RoactNavigation.Actions.navigate
                local v1 = {}
                local EmptyConversation = not (u16 ~= FormFactor.WIDE)
                    and EnumScreens.EmptyConversation
                    or EnumScreens.ChatLanding
                v1.routeName = EmptyConversation

                rnBypassActionSignal:fire((navigate(v1)))
            end
        end,
        v5
    )

    local u77 = if not u46.activeConversationId then nil else u13[u46.activeConversationId]
    local v6 = {u26, u77, u16, u46.rnBypassActionSignal}

    useEffect(
        function()
            -- Line: 194
            -- upvalues: u26 (val), u77 (val), u46 (val), u52 (upval), RoactNavigation (upval), u16 (val)
            -- upvalues: FormFactor (upval), EnumScreens (upval)
            if not u26 and u77 and u46.rnBypassActionSignal and u77.type == "group" then
                u52:debug("Group chats are disabled and we are navigated to a group chat. Navigating to ChatLanding")

                local rnBypassActionSignal = u46.rnBypassActionSignal
                local navigate = RoactNavigation.Actions.navigate
                local v1 = {}
                local EmptyConversation = not (u16 ~= FormFactor.WIDE)
                    and EnumScreens.EmptyConversation
                    or EnumScreens.ChatLanding
                v1.routeName = EmptyConversation

                rnBypassActionSignal:fire((navigate(v1)))
            end
        end,
        v6
    )

    RealtimeDelivery.useRealtimeNamespace(
        "FriendshipNotifications",
        function(a1)
            -- Line: 212
            -- upvalues: u52 (upval), u30 (val), paginateAndRefreshConversations (upval), u22 (val)
            -- upvalues: FriendshipDestroyed (upval), u77 (val), Conversation (upval), Cryo (upval), u16 (val)
            -- upvalues: FormFactor (upval), EnumScreens (upval), u46 (val), RoactNavigation (upval)
            local Type = a1.Type
            u52:info("Received FriendshipNotifications notification: {}", Type)

            if Type == "FriendshipCreated" then
                u30(paginateAndRefreshConversations())
                return
            end

            if Type == "FriendshipDestroyed" then
                local u24 = nil

                if a1.EventArgs then
                    local v1 = tostring(a1.EventArgs.UserId1)
                    local v2 = tostring(a1.EventArgs.UserId2)

                    if v1 == u22 then
                        v1 = "localUserId"
                        u24 = v2
                    end

                    if v2 == u22 then
                        v2 = "localUserId"
                        u24 = v1
                    end

                    u30(
                        FriendshipDestroyed({userId1 = v1, userId2 = v2})
                    )
                end

                if u77
                    and u77.source == "friends"
                    and u77.conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION
                    and Cryo.List.findWhere(
                        u77.participants,
                        function(a1) -- Line: 244; upvalues: u24 (ref)
                            local v1

                            if a1 == u24 then
                                v1 = true
                            else
                                v1 = false
                            end

                            return v1
                        end
                    ) then
                    local EmptyConversation = if u16 ~= FormFactor.WIDE then
                        EnumScreens.ChatLanding
                    else
                        EnumScreens.EmptyConversation
                    u46.rnBypassActionSignal:fire(
                        (RoactNavigation.Actions.navigate({routeName = EmptyConversation}))
                    )
                end
            end
        end,
        dependencyArray(u30, v1, u22, u16, u77, u46.rnBypassActionSignal)
    )

    v6 = {
        u10,
        v1,
        function() -- Line: 116; upvalues: u30 (val), getAllFriendsAsync (upval)
            u30(getAllFriendsAsync())
        end,
        function() -- Line: 109; upvalues: u30 (val), fetchChatMetadata (upval)
            return u30(fetchChatMetadata())
        end,
    }
    local u116 = useCallback(
        function()
            -- Line: 267
            -- upvalues: u10 (val), u30 (val), fetchChatMetadata (upval), u52 (upval)
            -- upvalues: paginateAndRefreshConversations (upval), getAllFriendsAsync (upval)
            if u10 then
                (u30((fetchChatMetadata()))):andThen(function(a1)
                    -- Line: 269
                    -- upvalues: u52 (upval), u30 (upval), paginateAndRefreshConversations (upval)
                    -- upvalues: getAllFriendsAsync (upval)
                    -- types: a1: boolean
                    if not a1 then
                        u52:trace("Chat is disabled for our user, no need to refresh conversations")
                        return
                    end

                    u52:trace("Chat is enabled for our user, refreshing conversations")
                    u30(paginateAndRefreshConversations())

                    task.spawn(function() -- Line: 274; upvalues: u30 (upval), getAllFriendsAsync (upval)
                        u30(getAllFriendsAsync())
                    end)
                end)
            end
        end,
        v6
    )

    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "CommunicationChannels",
        function(a1, a2) -- Line: 284; upvalues: u52 (upval), u65 (val), u10 (val), u116 (val)
            u52:info("CommunicationChannels connection state transitioned to {}", (tostring(a1)))

            if a1 == Enum.ConnectionState.Disconnected then
                u52:info("CommunicationChannels disconnected, show network error toast.")
                u65()

                return
            end

            if a1 == Enum.ConnectionState.Connected and a2 then
                u52:trace("We missed some messages while we were disconnected. The chat app was previously {}", if not u10 then "unloaded" else "loaded")
                u116()
            end
        end,
        dependencyArray(u116, u10, u65)
    )

    RealtimeDelivery.useRealtimeNamespace(
        "CommunicationChannels",
        function(a1)
            -- Line: 301
            -- upvalues: CommunicationChannelsTypes (upval), u52 (upval), u59 (val), u30 (val)
            -- upvalues: RemovedConversation (upval), u46 (val), u16 (val), FormFactor (upval), EnumScreens (upval)
            -- upvalues: RoactNavigation (upval), u22 (val), removedFromConversationToastTitle (val)
            -- upvalues: fetchLatestConversationDetails (upval), RenamedGroupConversation (upval)
            -- upvalues: ChangedParticipants (upval), u20 (val), ConversationChannels (upval)
            -- upvalues: FriendConversationCreated (upval), FFlagAppChatPerfTracking (upval)
            -- upvalues: restartMessageReceiveTracking (val), getNewMessages (upval)
            -- upvalues: FFlagAppChatEnableReactions (upval), u28 (val), handleMessageUpdated (upval)
            -- upvalues: ReceivedUserTyping (upval)
            if a1.ChannelVertical ~= "PlatformChat"
                or not table.find(CommunicationChannelsTypes.ChannelTypeAllowlist, a1.ChannelType) then
                return
            end

            u52:info("Received CommunicationChannels notification: {}", a1.Type)
            u59("CommunicationChannels", a1.SequenceNumber)

            local ChannelId = a1.ChannelId

            if a1.Type ~= "ChannelDeleted"
                and a1.Type ~= "RemovedFromChannel"
                and a1.Type ~= "ChannelArchived" then
                if a1.Type ~= "ChannelUpdated"
                    and a1.Type ~= "ParticipantsAdded"
                    and a1.Type ~= "ParticipantsRemoved" then
                    if a1.Type ~= "AddedToChannel"
                        and a1.Type ~= "ChannelCreated"
                        and a1.Type ~= "ChannelMarkedRead" then
                        if a1.Type == "ChannelMetadataUpdated" and ChannelId ~= nil then
                            if u20 then
                                u52:debug("Received {} event while loading conversation data", a1.Type)
                                return
                            end

                            task.spawn(function()
                                -- Line: 383
                                -- upvalues: ChannelId (val), u30 (upval), fetchLatestConversationDetails (upval)
                                -- upvalues: a1 (val), ConversationChannels (upval), FriendConversationCreated (upval)
                                -- upvalues: u46 (upval), RoactNavigation (upval), EnumScreens (upval), u52 (upval)
                                ((u30(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                                    -- Line: 385
                                    -- upvalues: a1 (upval), ConversationChannels (upval), u30 (upval)
                                    -- upvalues: FriendConversationCreated (upval), u46 (upval), RoactNavigation (upval)
                                    -- upvalues: EnumScreens (upval)
                                    local v1

                                    if a1.Type == "ChannelCreated" then
                                        if a1_2.type == "one_to_one" then
                                            v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                            if v1 then
                                                u30(
                                                    FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                                )

                                                if u46.activeConversationId == v1 then
                                                    u46.rnBypassActionSignal:fire(
                                                        (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                    )
                                                end
                                            end
                                        end
                                    elseif a1.Type == "ChannelUnarchived" and a1_2.type == "one_to_one" then
                                        v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                        if v1 then
                                            u30(
                                                FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                            )

                                            if u46.activeConversationId == v1 then
                                                u46.rnBypassActionSignal:fire(
                                                    (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                )
                                            end
                                        end
                                    end
                                end)):catch(function(a1_2) -- Line: 409; upvalues: u52 (upval), a1 (upval)
                                    u52:warning("Failure in RobloxEventReceiver->{}, Status: {}", a1.Type, (tostring(a1_2)))
                                end)
                            end)

                            return
                        end

                        if a1.Type ~= "ChannelUnarchived" then
                            local v1, v2

                            if a1.Type ~= "MessageCreated" and a1.Type ~= "SystemMessageCreated" then
                                if FFlagAppChatEnableReactions
                                    and not u28
                                    and a1.Type == "MessageUpdated" then
                                    handleMessageUpdated(a1)
                                    return
                                end

                                if a1.Type == "ParticipantTyping" and a1.IsTyping then
                                    local Id = a1.Actor.Id
                                    u30(ReceivedUserTyping(ChannelId, Id))
                                end

                                return
                            end

                            if not FFlagAppChatPerfTracking then
                                v1 = a1.Actor.Id == tostring(u22)
                                v2 = tick()

                                u30(getNewMessages(ChannelId, v1, v2))

                                return
                            end

                            if not (a1.Actor.Id == tostring(u22))
                                and u46.activeConversationId
                                and tostring(u46.activeConversationId) == ChannelId then
                                restartMessageReceiveTracking(ChannelId)
                            end

                            v2 = tick()
                            u30(getNewMessages(ChannelId, v1, v2))

                            return
                        end
                    end

                    if u20 then
                        u52:debug("Received {} event while loading conversation data", a1.Type)
                        return
                    end

                    task.spawn(function()
                        -- Line: 383
                        -- upvalues: ChannelId (val), u30 (upval), fetchLatestConversationDetails (upval), a1 (val)
                        -- upvalues: ConversationChannels (upval), FriendConversationCreated (upval), u46 (upval)
                        -- upvalues: RoactNavigation (upval), EnumScreens (upval), u52 (upval)
                        ((u30(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                            -- Line: 385
                            -- upvalues: a1 (upval), ConversationChannels (upval), u30 (upval)
                            -- upvalues: FriendConversationCreated (upval), u46 (upval), RoactNavigation (upval)
                            -- upvalues: EnumScreens (upval)
                            local v1

                            if a1.Type == "ChannelCreated" then
                                if a1_2.type == "one_to_one" then
                                    v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                    if v1 then
                                        u30(
                                            FriendConversationCreated({
                                                newConversationId = a1_2.id,
                                                oldFriendConversationId = v1,
                                            })
                                        )

                                        if u46.activeConversationId == v1 then
                                            u46.rnBypassActionSignal:fire(
                                                (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                            )
                                        end
                                    end
                                end
                            elseif a1.Type == "ChannelUnarchived" and a1_2.type == "one_to_one" then
                                v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                if v1 then
                                    u30(
                                        FriendConversationCreated({
                                            newConversationId = a1_2.id,
                                            oldFriendConversationId = v1,
                                        })
                                    )

                                    if u46.activeConversationId == v1 then
                                        u46.rnBypassActionSignal:fire(
                                            (RoactNavigation.Actions.navigate({
                                                routeName = EnumScreens.ChatConversation,
                                                params = {conversationId = a1_2.id},
                                            }))
                                        )
                                    end
                                end
                            end
                        end)):catch(function(a1_2) -- Line: 409; upvalues: u52 (upval), a1 (upval)
                            u52:warning("Failure in RobloxEventReceiver->{}, Status: {}", a1.Type, (tostring(a1_2)))
                        end)
                    end)

                    return
                end

                task.spawn(function()
                    -- Line: 354
                    -- upvalues: ChannelId (val), u30 (upval), fetchLatestConversationDetails (upval), a1 (val)
                    -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u52 (upval)
                    ((u30(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                        -- Line: 356
                        -- upvalues: a1 (upval), ChannelId (upval), u30 (upval), RenamedGroupConversation (upval)
                        -- upvalues: ChangedParticipants (upval)
                        local v1
                        local title = a1_2.title
                        local lastUpdated = a1_2.lastUpdated

                        if a1.Type == "ChannelUpdated" then
                            v1 = ChannelId
                            local isDefaultTitle = a1_2.isDefaultTitle

                            u30(RenamedGroupConversation(v1, title, isDefaultTitle, lastUpdated))

                            return
                        end

                        v1 = ChannelId
                        local participants = a1_2.participants

                        u30(ChangedParticipants(v1, participants, title, lastUpdated))
                    end)):catch(function(a1_2) -- Line: 367; upvalues: u52 (upval), a1 (upval)
                        u52:warning((("Failure in RobloxEventReceiver->%*, Status: %*"):format(a1.Type, (tostring(a1_2)))))
                    end)
                end)

                return
            end

            u30(RemovedConversation(ChannelId))

            local activeConversationId_2 = u46.activeConversationId

            if activeConversationId_2 ~= nil
                and (tostring(activeConversationId_2)) == a1.ChannelId
                and u46.rnBypassActionSignal then
                local EmptyConversation = if u16 ~= FormFactor.WIDE then
                    EnumScreens.ChatLanding
                else
                    EnumScreens.EmptyConversation
                u46.rnBypassActionSignal:fire(
                    (RoactNavigation.Actions.navigate({routeName = EmptyConversation}))
                )
            end

            if a1.Actor.Id == tostring(u22) then
                return
            end

            u46.rnBypassActionSignal:fire(
                (RoactNavigation.Actions.navigate({
                    routeName = EnumScreens.RoactChatToast,
                    params = {toastProps = {toastContent = {toastTitle = removedFromConversationToastTitle}}},
                }))
            )
        end,
        dependencyArray(
            u22,
            u59,
            function(a1) -- Line: 144; upvalues: u30 (val), RemovedConversation (upval)
                u30(RemovedConversation(a1))
            end,
            u46.activeConversationId,
            u46.rnBypassActionSignal,
            removedFromConversationToastTitle,
            function(a1) -- Line: 113; upvalues: u30 (val), fetchLatestConversationDetails (upval)
                return u30(fetchLatestConversationDetails(a1))
            end,
            function(a1, a2, a3, a4) -- Line: 147; upvalues: u30 (val), RenamedGroupConversation (upval)
                u30(RenamedGroupConversation(a1, a2, a3, a4))
            end,
            function(a1, a2, a3, a4) -- Line: 106; upvalues: u30 (val), ChangedParticipants (upval)
                u30(ChangedParticipants(a1, a2, a3, a4))
            end,
            u20,
            function(a1, a2, a3) -- Line: 119; upvalues: u30 (val), getNewMessages (upval)
                return u30(getNewMessages(a1, a2, a3))
            end,
            function(a1, a2) -- Line: 136; upvalues: u30 (val), ReceivedUserTyping (upval)
                u30(ReceivedUserTyping(a1, a2))
            end,
            u28
        )
    )

    local v7 = {u13}
    local u164 = useMemo(
        function() -- Line: 451; upvalues: u13 (val), Cryo (upval)
            if not u13 then
                return {}
            end

            return (Cryo.List.filterMap(
                Cryo.Dictionary.values(u13),
                function(a1) -- Line: 456
                    if a1 and a1.id and a1.source ~= "friends" then
                        return a1.id
                    end

                    return nil
                end
            ))
        end,
        v7
    )

    RealtimeDelivery.useRealtimeNamespace(
        "ChatModerationTypeEligibility",
        function(a1)
            -- Line: 468
            -- upvalues: u52 (upval), getFFlagDebugUnfilteredThreads (upval), chunkAndLogString (upval), Cryo (upval)
            -- upvalues: u164 (val), u30 (val), multiGetConversationDetails (upval), u46 (val)
            -- upvalues: AppChatNetworking (upval), refreshConversationUnfilteredThreadsDetails (upval), u28 (val)
            u52:debug("Received ChatModerationTypeEligibility notification")

            local channels_inspected = a1.channels_inspected

            if channels_inspected and #channels_inspected ~= 0 then
                local v1

                if getFFlagDebugUnfilteredThreads() then
                    v1 = ""

                    for i, j in channels_inspected do
                        v1 = ("%*, %*"):format(v1, j)
                    end

                    chunkAndLogString((("RTN CONVERSATIONS INSPECTED%*"):format(v1)))
                end

                v1 = Cryo.List.filter(
                    channels_inspected,
                    function(a1) -- Line: 482; upvalues: u164 (upval)
                        return table.find(u164, a1)
                    end
                )

                if #v1 == 0 then
                    u52:debug("No filtered existing conversation IDs found in ChatModerationTypeEligibility notification")
                    return
                end

                if getFFlagDebugUnfilteredThreads() then
                    local v2 = ""

                    for k, n in v1 do
                        v2 = ("%*, %*"):format(v2, n)
                    end

                    chunkAndLogString((("RTN FILTERED CONVERSATIONS%*"):format(v2)))
                end

                ;(u30((multiGetConversationDetails(v1)))):catch(function(a1) -- Line: 498; upvalues: u52 (upval)
                    u52:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->MultiGetConversationDetails, Status: " .. (tostring(a1)))
                end)

                if not u46.activeConversationId then
                    return
                end

                if table.find(channels_inspected, u46.activeConversationId) then
                    (u30(
                        (AppChatNetworking.rodux.GetConversationsParticipantsMetadata.API({u46.activeConversationId}))
                    )):catch(function(a1) -- Line: 512; upvalues: u52 (upval)
                        u52:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->GetConversationsParticipantsMetadata, Status: " .. (tostring(a1)))
                    end)

                    u30(refreshConversationUnfilteredThreadsDetails(u46.activeConversationId, u28))
                end
            end
        end,
        dependencyArray(u30, u46.activeConversationId, u164)
    )

    RealtimeDelivery.useRealtimeNamespace(
        "EligibilityStatusChanged",
        function(a1) -- Line: 527; upvalues: u52 (upval), u30 (val), AppChatNetworking (upval), u28 (val)
            u52:info("Received EligibilityStatusChanged notification")

            ;(u30((AppChatNetworking.rodux.GetChatLandingModal.API(u28)))):catch(function(a1)
                -- Line: 530
                -- upvalues: u52 (upval)
                u52:warning("NetworkingChat failure in ChatEventReceiver->EligibilityStatusChanged->GetChatLandingModal request. Status: {}", (tostring(a1)))
            end)
        end,
        dependencyArray(u30, u28)
    )

    useChatTrustedConnectionsEvents({activeConversationId = u46.activeConversationId})

    return {}
end

return ChatEventReceiver2