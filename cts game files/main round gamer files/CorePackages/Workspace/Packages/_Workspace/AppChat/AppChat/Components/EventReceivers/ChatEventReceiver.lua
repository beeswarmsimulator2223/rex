-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.ChatEventReceiver
-- Decompile time: 50.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

if require(Parent.SharedFlags).FFlagAppChatMigrateChatEventReceiver then
    return (require(script.Parent.ChatEventReceiver2))
end

local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local RoactUtils = require(Parent.RoactUtils)
local Cryo = require(Parent.Cryo)
local AppChatNetworking = require(Parent.AppChatNetworking)
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useLocalization = Localization.Hooks.useLocalization
local useMemo = React.useMemo
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local u56 = require(AppChat.Logger):new("AppChat.Realtime")
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local ChangedParticipants = require(AppChat.Conversations.Actions.ChangedParticipants)
local ReceivedUserTyping = require(AppChat.Conversations.Actions.ReceivedUserTyping)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local RenamedGroupConversation = require(AppChat.Conversations.Actions.RenamedGroupConversation)
local SetConnectionState = require(AppChat.Actions.SetConnectionState)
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
require(script.Parent.ChatMigrationTypes)

local useChatTrustedConnectionsEvents = require(AppChat.Components.EventReceivers.useChatTrustedConnectionsEvents)
local getFFlagDebugUnfilteredThreads = require(Parent.SharedFlags).getFFlagDebugUnfilteredThreads
local FFlagRemoveUnusedConnectionStateRoduxSlice = require(Parent.SharedFlags).FFlagRemoveUnusedConnectionStateRoduxSlice
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local GetAppLoadedStore = require(AppChat.Stores.GetAppLoadedStore)
local useSignalState = (require(Parent.SignalsReact)).useSignalState

local function chunkAndLogString(a1) -- Line: 69; upvalues: u56 (val)
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3, 800 do
        v1 = i + 800 - 1
        table.insert(v2, (a1:sub(i, v1)))
    end

    for j, k in v2 do
        u56:debug(k)
    end
end

local u212 = {handlesAppShellNotifications = true}

function ChatEventReceiver(a1)
    -- Line: 92
    -- upvalues: useEffect (val), u56 (val), useSignalState (val), GetAppLoadedStore (val), useSelector (val)
    -- upvalues: useCallback (val), Cryo (val), useLocalUserId (val), useIsChatEnabled (val)
    -- upvalues: useIsGroupChatEnabled (val), useIsInExperience (val), useDispatch (val), ChangedParticipants (val)
    -- upvalues: fetchChatMetadata (val), fetchLatestConversationDetails (val), getAllFriendsAsync (val)
    -- upvalues: getNewMessages (val), FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val)
    -- upvalues: AppChatPerfTracker (val), ReceivedUserTyping (val), paginateAndRefreshConversations (val)
    -- upvalues: RemovedConversation (val), RenamedGroupConversation (val), SetConnectionState (val), u212 (val)
    -- upvalues: useRef (val), useLocalization (val), RoactNavigation (val), EnumScreens (val), FormFactor (val)
    -- upvalues: FriendshipDestroyed (val), Conversation (val), FFlagRemoveUnusedConnectionStateRoduxSlice (val)
    -- upvalues: CommunicationChannelsTypes (val), ConversationChannels (val), FriendConversationCreated (val)
    -- upvalues: FFlagAppChatEnableReactions (val), handleMessageUpdated (val), useMemo (val)
    -- upvalues: getFFlagDebugUnfilteredThreads (val), chunkAndLogString (val), multiGetConversationDetails (val)
    -- upvalues: AppChatNetworking (val), refreshConversationUnfilteredThreadsDetails (val)
    -- upvalues: useChatTrustedConnectionsEvents (val)
    -- types: a1: table
    useEffect(
        function() -- Line: 93; upvalues: u56 (upval)
            u56:info("ChatEventReceiver mounted")
            return function() -- Line: 95; upvalues: u56 (upval)
                u56:info("ChatEventReceiver unmounted")
            end
        end,
        {}
    )

    local u10 = useSignalState(GetAppLoadedStore(false).getAppLoaded)
    local u16 = useSelector(
        useCallback(
            function(a1) -- Line: 102
                return a1.ChatAppReducer.Conversations
            end,
            {}
        )
    )
    local u22 = useSelector(
        useCallback(
            function(a1) -- Line: 105
                return a1.FormFactor
            end,
            {}
        )
    )
    local v1 = useSelector(
        useCallback(
            function(a1) -- Line: 108
                return a1.Users
            end,
            {}
        )
    )
    local u32 = Cryo.isEmpty(u16)
    local u34 = useLocalUserId()
    local u36 = useIsChatEnabled()
    local u38 = useIsGroupChatEnabled()
    local u40 = useIsInExperience()
    local u42 = useDispatch()

    local function v2(a1) -- Line: 126; upvalues: u42 (val), fetchLatestConversationDetails (upval)
        return u42(fetchLatestConversationDetails(a1))
    end

    local function restartMessageReceiveTracking(a1)
        -- Line: 136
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

    local function v3() -- Line: 153; upvalues: u42 (val), paginateAndRefreshConversations (upval)
        u42(paginateAndRefreshConversations())
    end

    local function v4(a1) -- Line: 163; upvalues: u42 (val), SetConnectionState (upval)
        u42(SetConnectionState(a1))
    end

    local u59 = Cryo.Dictionary.join(u212, a1)
    local robloxEventReceiver = u59.robloxEventReceiver
    local u63 = useRef({})
    local u66 = useRef(Enum.ConnectionState.Connected)
    local v5 = useLocalization({
        networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
        removedFromConversationToastTitle = "Feature.Chat.Message.RemovedFromConversation",
    })
    local networkErrorText = v5.networkErrorText
    local removedFromConversationToastTitle = v5.removedFromConversationToastTitle
    local v6 = {u63.current}
    local u76 = useCallback(
        function(a1, a2) -- Line: 180; upvalues: u63 (val); types: a1: string
            assert(u63.current, "table")

            u63.current[a1] = a2
        end,
        v6
    )
    local v7 = {u59.rnBypassActionSignal, networkErrorText}
    local v8 = useCallback(
        function()
            -- Line: 185
            -- upvalues: u59 (val), RoactNavigation (upval), EnumScreens (upval), networkErrorText (val)
            if u59.rnBypassActionSignal then
                u59.rnBypassActionSignal:fire(
                    (RoactNavigation.Actions.navigate({
                        routeName = EnumScreens.RoactChatToast,
                        params = {toastProps = {toastContent = {toastTitle = networkErrorText}}},
                    }))
                )
            end
        end,
        v7
    )
    local v9 = {u42, u76, u59.activeConversationId, u59.rnBypassActionSignal, u32, u22, v1}

    useEffect(
        function()
            -- Line: 200
            -- upvalues: robloxEventReceiver (val), u76 (val), u56 (upval), u42 (val), RemovedConversation (upval)
            -- upvalues: u59 (val), RoactNavigation (upval), u22 (val), FormFactor (upval), EnumScreens (upval)
            -- upvalues: removedFromConversationToastTitle (val), fetchLatestConversationDetails (upval)
            -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u32 (val)
            -- upvalues: FFlagAppChatPerfTracking (upval), restartMessageReceiveTracking (val), getNewMessages (upval)
            -- upvalues: ReceivedUserTyping (upval)
            local u5 = robloxEventReceiver:observeEvent(
                "ChatNotifications",
                function(a1, a2, a3)
                    -- Line: 201
                    -- upvalues: u76 (upval), u56 (upval), u42 (upval), RemovedConversation (upval), u59 (upval)
                    -- upvalues: RoactNavigation (upval), u22 (upval), FormFactor (upval), EnumScreens (upval)
                    -- upvalues: removedFromConversationToastTitle (upval), fetchLatestConversationDetails (upval)
                    -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u32 (upval)
                    -- upvalues: FFlagAppChatPerfTracking (upval), restartMessageReceiveTracking (upval)
                    -- upvalues: getNewMessages (upval), ReceivedUserTyping (upval)
                    local u19
                    u76("ChatNotifications", a1.SequenceNumber)

                    local u8 = a1.Type or a2
                    u56:info("Received chat notification: {}", u8)

                    if not a1.ConversationId then
                        u19 = ""
                    else
                        u19 = tostring(a1.ConversationId)

                        if not u19 then
                            u19 = ""
                        end
                    end

                    if u8 ~= "RemovedFromConversation" and u8 ~= "ConversationRemoved" then
                        if u8 ~= "ConversationTitleChanged"
                            and u8 ~= "ParticipantAdded"
                            and u8 ~= "ParticipantLeft" then
                            if u8 ~= "AddedToConversation" and u8 ~= "NewConversation" then
                                local v1

                                if u8 == "NewMessage" then
                                    if FFlagAppChatPerfTracking
                                        and u59.activeConversationId
                                        and tostring(u59.activeConversationId) == u19 then
                                        restartMessageReceiveTracking(u19)
                                    end

                                    v1 = tick()
                                    u42(getNewMessages(u19, false, v1))

                                    return
                                end

                                if u8 == "NewMessageBySelf" then
                                    v1 = tick()
                                    u42(getNewMessages(u19, true, v1))

                                    return
                                end

                                if u8 == "ParticipantTyping" then
                                    v1 = tostring(a1.UserId)
                                    u42(ReceivedUserTyping(u19, v1))
                                end

                                return
                            end

                            if u32 then
                                u56:debug((("Received %* event while loading conversation data"):format(u8)))
                                return
                            end

                            task.spawn(function()
                                -- Line: 269
                                -- upvalues: u19 (val), u42 (upval), fetchLatestConversationDetails (upval), u56 (upval)
                                -- upvalues: u8 (val)
                                (u42(fetchLatestConversationDetails(u19))):catch(function(a1)
                                    -- Line: 270
                                    -- upvalues: u56 (upval), u8 (upval)
                                    u56:warning((("NetworkingChat failure in RobloxEventReceiver->%*, Status: %*"):format(u8, (tostring(a1)))))
                                end)
                            end)

                            return
                        end

                        task.spawn(function()
                            -- Line: 239
                            -- upvalues: u19 (val), u42 (upval), fetchLatestConversationDetails (upval), u8 (val)
                            -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u56 (upval)
                            ((u42(fetchLatestConversationDetails(u19))):andThen(function(a1)
                                -- Line: 241
                                -- upvalues: u8 (upval), u19 (upval), u42 (upval), RenamedGroupConversation (upval)
                                -- upvalues: ChangedParticipants (upval)
                                local v1
                                local title = a1.title
                                local lastUpdated = a1.lastUpdated

                                if u8 == "ConversationTitleChanged" then
                                    v1 = u19
                                    local isDefaultTitle = a1.isDefaultTitle

                                    u42(RenamedGroupConversation(v1, title, isDefaultTitle, lastUpdated))

                                    return
                                end

                                v1 = u19
                                local participants = a1.participants

                                u42(ChangedParticipants(v1, participants, title, lastUpdated))
                            end)):catch(function(a1) -- Line: 257; upvalues: u56 (upval), u8 (upval)
                                u56:warning((("NetworkingChat failure in RobloxEventReceiver->%*, Status: %*"):format(u8, (tostring(a1)))))
                            end)
                        end)

                        return
                    end

                    u42(RemovedConversation(u19))

                    local activeConversationId_2 = u59.activeConversationId

                    if activeConversationId_2 ~= nil
                        and tostring(activeConversationId_2) == u19
                        and u59.rnBypassActionSignal then
                        local rnBypassActionSignal = u59.rnBypassActionSignal
                        local navigate = RoactNavigation.Actions.navigate
                        local v2 = {}
                        local EmptyConversation = not (u22 ~= FormFactor.WIDE)
                            and EnumScreens.EmptyConversation
                            or EnumScreens.ChatLanding
                        v2.routeName = EmptyConversation

                        rnBypassActionSignal:fire((navigate(v2)))
                    end

                    if u8 ~= "RemovedFromConversation" then
                        return
                    end

                    u59.rnBypassActionSignal:fire(
                        (RoactNavigation.Actions.navigate({
                            routeName = EnumScreens.RoactChatToast,
                            params = {
                                toastProps = {toastContent = {toastTitle = removedFromConversationToastTitle}},
                            },
                        }))
                    )
                end
            )
            return function() -- Line: 294; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v9
    )

    v9 = {u36}
    useEffect(
        function()
            -- Line: 309
            -- upvalues: u36 (val), u59 (val), u56 (upval), RoactNavigation (upval), u22 (val), FormFactor (upval)
            -- upvalues: EnumScreens (upval)
            if not u36 and u59.activeConversationId and u59.rnBypassActionSignal then
                u56:debug("Chat is disabled for our user, navigating away from active conversation")

                local rnBypassActionSignal = u59.rnBypassActionSignal
                local navigate = RoactNavigation.Actions.navigate
                local v1 = {}
                local EmptyConversation = not (u22 ~= FormFactor.WIDE)
                    and EnumScreens.EmptyConversation
                    or EnumScreens.ChatLanding
                v1.routeName = EmptyConversation

                rnBypassActionSignal:fire((navigate(v1)))
            end
        end,
        v9
    )

    local u102 = if not u59.activeConversationId then nil else u16[u59.activeConversationId]
    local v10 = {u38, u102}

    useEffect(
        function()
            -- Line: 322
            -- upvalues: u38 (val), u102 (val), u59 (val), u56 (upval), RoactNavigation (upval), u22 (val)
            -- upvalues: FormFactor (upval), EnumScreens (upval)
            if not u38 and u102 and u59.rnBypassActionSignal and u102.type == "group" then
                u56:debug("Group chats are disabled and we are navigated to a group chat. Navigating to ChatLanding")

                local rnBypassActionSignal = u59.rnBypassActionSignal
                local navigate = RoactNavigation.Actions.navigate
                local v1 = {}
                local EmptyConversation = not (u22 ~= FormFactor.WIDE)
                    and EnumScreens.EmptyConversation
                    or EnumScreens.ChatLanding
                v1.routeName = EmptyConversation

                rnBypassActionSignal:fire((navigate(v1)))
            end
        end,
        v10
    )

    v10 = {u42, v3, u34, u22, u102, u59.rnBypassActionSignal}
    useEffect(
        function()
            -- Line: 338
            -- upvalues: robloxEventReceiver (val), u56 (upval), u42 (val), paginateAndRefreshConversations (upval)
            -- upvalues: u34 (val), FriendshipDestroyed (upval), u102 (val), Conversation (upval), Cryo (upval)
            -- upvalues: u22 (val), FormFactor (upval), EnumScreens (upval), u59 (val), RoactNavigation (upval)
            local u5 = robloxEventReceiver:observeEvent(
                "FriendshipNotifications",
                function(a1, a2)
                    -- Line: 339
                    -- upvalues: u56 (upval), u42 (upval), paginateAndRefreshConversations (upval), u34 (upval)
                    -- upvalues: FriendshipDestroyed (upval), u102 (upval), Conversation (upval), Cryo (upval)
                    -- upvalues: u22 (upval), FormFactor (upval), EnumScreens (upval), u59 (upval)
                    -- upvalues: RoactNavigation (upval)
                    local Type = a1.Type
                    u56:info("Received friendship notification: {}", Type)

                    if Type == "FriendshipCreated" then
                        u42(paginateAndRefreshConversations())
                        return
                    end

                    if Type == "FriendshipDestroyed" then
                        local u25 = nil

                        if a1.EventArgs then
                            local v1 = tostring(a1.EventArgs.UserId1)
                            local v2 = tostring(a1.EventArgs.UserId2)

                            if v1 == u34 then
                                v1 = "localUserId"
                                u25 = v2
                            end

                            if v2 == u34 then
                                v2 = "localUserId"
                                u25 = v1
                            end

                            u42(
                                FriendshipDestroyed({userId1 = v1, userId2 = v2})
                            )
                        end

                        if u102
                            and u102.source == "friends"
                            and u102.conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION
                            and Cryo.List.findWhere(
                                u102.participants,
                                function(a1) -- Line: 371; upvalues: u25 (ref)
                                    local v1

                                    if a1 == u25 then
                                        v1 = true
                                    else
                                        v1 = false
                                    end

                                    return v1
                                end
                            ) then
                            local EmptyConversation = if u22 ~= FormFactor.WIDE then
                                EnumScreens.ChatLanding
                            else
                                EnumScreens.EmptyConversation
                            u59.rnBypassActionSignal:fire(
                                (RoactNavigation.Actions.navigate({routeName = EmptyConversation}))
                            )
                        end
                    end
                end
            )
            return function() -- Line: 385; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v10
    )

    v10 = {u42, u59.activeConversationId, u59.rnBypassActionSignal, v2}
    useEffect(
        function()
            -- Line: 399
            -- upvalues: robloxEventReceiver (val), u56 (upval), u42 (val), RemovedConversation (upval)
            -- upvalues: fetchLatestConversationDetails (upval), u59 (val), RoactNavigation (upval), EnumScreens (upval)
            local u5 = robloxEventReceiver:observeEvent(
                "ChatMigration",
                function(a1, a2)
                    -- Line: 402
                    -- upvalues: u56 (upval), u42 (upval), RemovedConversation (upval)
                    -- upvalues: fetchLatestConversationDetails (upval), u59 (upval), RoactNavigation (upval)
                    -- upvalues: EnumScreens (upval)
                    local ChannelId, ConversationId
                    local Type = a1.Type

                    u56:info("Received chat migration notification: {}", Type)

                    if Type == "ConversationBackfilled" then
                        ConversationId = a1.ConversationId
                        ChannelId = a1.ChannelId

                        u42(RemovedConversation(ConversationId))

                        ;(u42(fetchLatestConversationDetails(ChannelId))):catch(function(a1)
                            -- Line: 420
                            -- upvalues: u56 (upval), Type (val)
                            u56:warning((("NetworkingChat failure in RobloxEventReceiver->%*, Status: %*"):format(Type, (tostring(a1)))))
                        end)

                        if u59.activeConversationId
                            and ConversationId
                            and tostring(u59.activeConversationId) == ConversationId
                            and u59.rnBypassActionSignal then
                            u59.rnBypassActionSignal:fire(
                                (RoactNavigation.Actions.navigate({
                                    routeName = EnumScreens.ChatConversation,
                                    params = {conversationId = ChannelId},
                                }))
                            )
                        end

                        return
                    end

                    if Type ~= "ConversationReset" then
                        u56:warning((("ChatEventReceiver: unknown notification %*"):format(Type)))
                        return
                    end

                    ConversationId = a1.ChannelId
                    ChannelId = a1.ConversationId

                    u42(RemovedConversation(ConversationId))

                    ;(u42(fetchLatestConversationDetails(ChannelId))):catch(function(a1)
                        -- Line: 420
                        -- upvalues: u56 (upval), Type (val)
                        u56:warning((("NetworkingChat failure in RobloxEventReceiver->%*, Status: %*"):format(Type, (tostring(a1)))))
                    end)

                    if u59.activeConversationId
                        and ConversationId
                        and tostring(u59.activeConversationId) == ConversationId
                        and u59.rnBypassActionSignal then
                        u59.rnBypassActionSignal:fire(
                            (RoactNavigation.Actions.navigate({
                                routeName = EnumScreens.ChatConversation,
                                params = {conversationId = ChannelId},
                            }))
                        )
                    end
                end
            )
            return function() -- Line: 442; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v10
    )

    v10 = {
        u10,
        v3,
        function() -- Line: 129; upvalues: u42 (val), getAllFriendsAsync (upval)
            u42(getAllFriendsAsync())
        end,
        function() -- Line: 122; upvalues: u42 (val), fetchChatMetadata (upval)
            return u42(fetchChatMetadata())
        end,
    }
    local u146 = useCallback(
        function()
            -- Line: 454
            -- upvalues: u10 (val), u42 (val), fetchChatMetadata (upval), u56 (upval)
            -- upvalues: paginateAndRefreshConversations (upval), getAllFriendsAsync (upval)
            if u10 then
                (u42((fetchChatMetadata()))):andThen(function(a1)
                    -- Line: 456
                    -- upvalues: u56 (upval), u42 (upval), paginateAndRefreshConversations (upval)
                    -- upvalues: getAllFriendsAsync (upval)
                    -- types: a1: boolean
                    if not a1 then
                        u56:trace("Chat is disabled for our user, no need to refresh conversations")
                        return
                    end

                    u56:trace("Chat is enabled for our user, refreshing conversations")
                    u42(paginateAndRefreshConversations())

                    task.spawn(function() -- Line: 461; upvalues: u42 (upval), getAllFriendsAsync (upval)
                        u42(getAllFriendsAsync())
                    end)
                end)
            end
        end,
        v10
    )
    local v11 = {u42, u66, u63, v8, u10}

    useEffect(
        function()
            -- Line: 471
            -- upvalues: robloxEventReceiver (val), u56 (upval), FFlagRemoveUnusedConnectionStateRoduxSlice (upval)
            -- upvalues: u42 (val), SetConnectionState (upval), u66 (val), u63 (val), u10 (val), u146 (val)
            local u5 = robloxEventReceiver:observeEvent(
                "signalR",
                function(a1, a2, a3)
                    -- Line: 474
                    -- upvalues: u56 (upval), FFlagRemoveUnusedConnectionStateRoduxSlice (upval), u42 (upval)
                    -- upvalues: SetConnectionState (upval), u66 (upval), u63 (upval), u10 (upval), u146 (upval)
                    u56:info("SignalR connection state transitioned to {}", (tostring(a1)))

                    if not FFlagRemoveUnusedConnectionStateRoduxSlice then
                        u42(SetConnectionState(a1))
                    end

                    u66.current = a1

                    if a1 == Enum.ConnectionState.Connected and a3 then
                        if u63.current == nil
                            or u63.current.ChatNotifications ~= a3.ChatNotifications
                            or u63.current.CommunicationChannels ~= a3.CommunicationChannels then
                            u56:trace("We missed some messages while we were disconnected. The chat app was previously {}", if not u10 then "unloaded" else "loaded")
                            u146()
                        end
                    end
                end
            )
            return function() -- Line: 499; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v11
    )

    v11 = {
        u34,
        robloxEventReceiver,
        u76,
        function(a1) -- Line: 157; upvalues: u42 (val), RemovedConversation (upval)
            u42(RemovedConversation(a1))
        end,
        u59.activeConversationId,
        u59.rnBypassActionSignal,
        removedFromConversationToastTitle,
        v2,
        function(a1, a2, a3, a4) -- Line: 160; upvalues: u42 (val), RenamedGroupConversation (upval)
            u42(RenamedGroupConversation(a1, a2, a3, a4))
        end,
        function(a1, a2, a3, a4) -- Line: 119; upvalues: u42 (val), ChangedParticipants (upval)
            u42(ChangedParticipants(a1, a2, a3, a4))
        end,
        u32,
        function(a1, a2, a3) -- Line: 132; upvalues: u42 (val), getNewMessages (upval)
            return u42(getNewMessages(a1, a2, a3))
        end,
        function(a1, a2) -- Line: 149; upvalues: u42 (val), ReceivedUserTyping (upval)
            u42(ReceivedUserTyping(a1, a2))
        end,
        u146,
        u40,
    }
    useEffect(
        function()
            -- Line: 506
            -- upvalues: robloxEventReceiver (val), CommunicationChannelsTypes (upval), u56 (upval), u76 (val)
            -- upvalues: u42 (val), RemovedConversation (upval), u59 (val), u22 (val), FormFactor (upval)
            -- upvalues: EnumScreens (upval), RoactNavigation (upval), u34 (val)
            -- upvalues: removedFromConversationToastTitle (val), fetchLatestConversationDetails (upval)
            -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u32 (val)
            -- upvalues: ConversationChannels (upval), FriendConversationCreated (upval)
            -- upvalues: FFlagAppChatPerfTracking (upval), restartMessageReceiveTracking (val), getNewMessages (upval)
            -- upvalues: FFlagAppChatEnableReactions (upval), u40 (val), handleMessageUpdated (upval)
            -- upvalues: ReceivedUserTyping (upval)
            local u5 = robloxEventReceiver:observeEvent(
                "CommunicationChannels",
                function(a1, a2)
                    -- Line: 509
                    -- upvalues: CommunicationChannelsTypes (upval), u56 (upval), u76 (upval), u42 (upval)
                    -- upvalues: RemovedConversation (upval), u59 (upval), u22 (upval), FormFactor (upval)
                    -- upvalues: EnumScreens (upval), RoactNavigation (upval), u34 (upval)
                    -- upvalues: removedFromConversationToastTitle (upval), fetchLatestConversationDetails (upval)
                    -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u32 (upval)
                    -- upvalues: ConversationChannels (upval), FriendConversationCreated (upval)
                    -- upvalues: FFlagAppChatPerfTracking (upval), restartMessageReceiveTracking (upval)
                    -- upvalues: getNewMessages (upval), FFlagAppChatEnableReactions (upval), u40 (upval)
                    -- upvalues: handleMessageUpdated (upval), ReceivedUserTyping (upval)
                    if a1.ChannelVertical ~= "PlatformChat"
                        or not table.find(CommunicationChannelsTypes.ChannelTypeAllowlist, a1.ChannelType) then
                        return
                    end

                    u56:info("Received channels notification: {}", a1.Type)
                    u76("CommunicationChannels", a1.SequenceNumber)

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
                                    if u32 then
                                        u56:debug("Received {} event while loading conversation data", a1.Type)
                                        return
                                    end

                                    task.spawn(function()
                                        -- Line: 593
                                        -- upvalues: ChannelId (val), u42 (upval)
                                        -- upvalues: fetchLatestConversationDetails (upval), a1 (val)
                                        -- upvalues: ConversationChannels (upval), FriendConversationCreated (upval)
                                        -- upvalues: u59 (upval), RoactNavigation (upval), EnumScreens (upval)
                                        -- upvalues: u56 (upval)
                                        ((u42(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                                            -- Line: 595
                                            -- upvalues: a1 (upval), ConversationChannels (upval), u42 (upval)
                                            -- upvalues: FriendConversationCreated (upval), u59 (upval)
                                            -- upvalues: RoactNavigation (upval), EnumScreens (upval)
                                            local v1

                                            if a1.Type == "ChannelCreated" then
                                                if a1_2.type == "one_to_one" then
                                                    v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                                    if v1 then
                                                        u42(
                                                            FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                                        )

                                                        if u59.activeConversationId == v1 then
                                                            u59.rnBypassActionSignal:fire(
                                                                (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                            )
                                                        end
                                                    end
                                                end
                                            elseif a1.Type == "ChannelUnarchived"
                                                and a1_2.type == "one_to_one" then
                                                v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                                if v1 then
                                                    u42(
                                                        FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                                    )

                                                    if u59.activeConversationId == v1 then
                                                        u59.rnBypassActionSignal:fire(
                                                            (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                        )
                                                    end
                                                end
                                            end
                                        end)):catch(function(a1_2) -- Line: 619; upvalues: u56 (upval), a1 (upval)
                                            u56:warning("Failure in RobloxEventReceiver->{}, Status: {}", a1.Type, (tostring(a1_2)))
                                        end)
                                    end)

                                    return
                                end

                                if a1.Type ~= "ChannelUnarchived" then
                                    local v1, v2

                                    if a1.Type ~= "MessageCreated"
                                        and a1.Type ~= "SystemMessageCreated" then
                                        if FFlagAppChatEnableReactions
                                            and not u40
                                            and a1.Type == "MessageUpdated" then
                                            handleMessageUpdated(a1)
                                            return
                                        end

                                        if a1.Type == "ParticipantTyping" and a1.IsTyping then
                                            local Id = a1.Actor.Id
                                            u42(ReceivedUserTyping(ChannelId, Id))
                                        end

                                        return
                                    end

                                    if not FFlagAppChatPerfTracking then
                                        v1 = a1.Actor.Id == tostring(u34)
                                        v2 = tick()

                                        u42(getNewMessages(ChannelId, v1, v2))

                                        return
                                    end

                                    if not (a1.Actor.Id == tostring(u34))
                                        and u59.activeConversationId
                                        and tostring(u59.activeConversationId) == ChannelId then
                                        restartMessageReceiveTracking(ChannelId)
                                    end

                                    v2 = tick()
                                    u42(getNewMessages(ChannelId, v1, v2))

                                    return
                                end
                            end

                            if u32 then
                                u56:debug("Received {} event while loading conversation data", a1.Type)
                                return
                            end

                            task.spawn(function()
                                -- Line: 593
                                -- upvalues: ChannelId (val), u42 (upval), fetchLatestConversationDetails (upval)
                                -- upvalues: a1 (val), ConversationChannels (upval), FriendConversationCreated (upval)
                                -- upvalues: u59 (upval), RoactNavigation (upval), EnumScreens (upval), u56 (upval)
                                ((u42(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                                    -- Line: 595
                                    -- upvalues: a1 (upval), ConversationChannels (upval), u42 (upval)
                                    -- upvalues: FriendConversationCreated (upval), u59 (upval), RoactNavigation (upval)
                                    -- upvalues: EnumScreens (upval)
                                    local v1

                                    if a1.Type == "ChannelCreated" then
                                        if a1_2.type == "one_to_one" then
                                            v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                            if v1 then
                                                u42(
                                                    FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                                )

                                                if u59.activeConversationId == v1 then
                                                    u59.rnBypassActionSignal:fire(
                                                        (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                    )
                                                end
                                            end
                                        end
                                    elseif a1.Type == "ChannelUnarchived" and a1_2.type == "one_to_one" then
                                        v1 = ConversationChannels.getFriendConversationId(a1_2.participants)

                                        if v1 then
                                            u42(
                                                FriendConversationCreated({newConversationId = a1_2.id, oldFriendConversationId = v1})
                                            )

                                            if u59.activeConversationId == v1 then
                                                u59.rnBypassActionSignal:fire(
                                                    (RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2.id}}))
                                                )
                                            end
                                        end
                                    end
                                end)):catch(function(a1_2) -- Line: 619; upvalues: u56 (upval), a1 (upval)
                                    u56:warning("Failure in RobloxEventReceiver->{}, Status: {}", a1.Type, (tostring(a1_2)))
                                end)
                            end)

                            return
                        end

                        task.spawn(function()
                            -- Line: 562
                            -- upvalues: ChannelId (val), u42 (upval), fetchLatestConversationDetails (upval), a1 (val)
                            -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval), u56 (upval)
                            ((u42(fetchLatestConversationDetails(ChannelId))):andThen(function(a1_2)
                                -- Line: 564
                                -- upvalues: a1 (upval), ChannelId (upval), u42 (upval)
                                -- upvalues: RenamedGroupConversation (upval), ChangedParticipants (upval)
                                local v1
                                local title = a1_2.title
                                local lastUpdated = a1_2.lastUpdated

                                if a1.Type == "ChannelUpdated" then
                                    v1 = ChannelId
                                    local isDefaultTitle = a1_2.isDefaultTitle

                                    u42(RenamedGroupConversation(v1, title, isDefaultTitle, lastUpdated))

                                    return
                                end

                                v1 = ChannelId
                                local participants = a1_2.participants

                                u42(ChangedParticipants(v1, participants, title, lastUpdated))
                            end)):catch(function(a1_2) -- Line: 575; upvalues: u56 (upval), a1 (upval)
                                u56:warning((("Failure in RobloxEventReceiver->%*, Status: %*"):format(a1.Type, (tostring(a1_2)))))
                            end)
                        end)

                        return
                    end

                    u42(RemovedConversation(ChannelId))

                    local activeConversationId_2 = u59.activeConversationId

                    if activeConversationId_2 ~= nil
                        and (tostring(activeConversationId_2)) == a1.ChannelId
                        and u59.rnBypassActionSignal then
                        local EmptyConversation = if u22 ~= FormFactor.WIDE then
                            EnumScreens.ChatLanding
                        else
                            EnumScreens.EmptyConversation
                        u59.rnBypassActionSignal:fire(
                            (RoactNavigation.Actions.navigate({routeName = EmptyConversation}))
                        )
                    end

                    if a1.Actor.Id == tostring(u34) then
                        return
                    end

                    u59.rnBypassActionSignal:fire(
                        (RoactNavigation.Actions.navigate({
                            routeName = EnumScreens.RoactChatToast,
                            params = {
                                toastProps = {toastContent = {toastTitle = removedFromConversationToastTitle}},
                            },
                        }))
                    )
                end
            )
            return function() -- Line: 650; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v11
    )

    v11 = {u16}
    local u193 = useMemo(
        function() -- Line: 673; upvalues: u16 (val), Cryo (upval)
            if not u16 then
                return {}
            end

            return (Cryo.List.filterMap(
                Cryo.Dictionary.values(u16),
                function(a1) -- Line: 678
                    if a1 and a1.id and a1.source ~= "friends" then
                        return a1.id
                    end

                    return nil
                end
            ))
        end,
        v11
    )
    local v12 = {u42, u59.activeConversationId, u193}

    useEffect(
        function()
            -- Line: 688
            -- upvalues: robloxEventReceiver (val), u56 (upval), getFFlagDebugUnfilteredThreads (upval)
            -- upvalues: chunkAndLogString (upval), Cryo (upval), u193 (val), u42 (val)
            -- upvalues: multiGetConversationDetails (upval), u59 (val), AppChatNetworking (upval)
            -- upvalues: refreshConversationUnfilteredThreadsDetails (upval), u40 (val)
            local u5 = robloxEventReceiver:observeEvent(
                "ChatModerationTypeEligibility",
                function(a1, a2)
                    -- Line: 691
                    -- upvalues: u56 (upval), getFFlagDebugUnfilteredThreads (upval), chunkAndLogString (upval)
                    -- upvalues: Cryo (upval), u193 (upval), u42 (upval), multiGetConversationDetails (upval)
                    -- upvalues: u59 (upval), AppChatNetworking (upval)
                    -- upvalues: refreshConversationUnfilteredThreadsDetails (upval), u40 (upval)
                    u56:debug("Received ChatModerationTypeEligibility notification")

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
                            function(a1) -- Line: 705; upvalues: u193 (upval)
                                return table.find(u193, a1)
                            end
                        )

                        if #v1 == 0 then
                            u56:debug("No filtered existing conversation IDs found in ChatModerationTypeEligibility notification")
                            return
                        end

                        if getFFlagDebugUnfilteredThreads() then
                            local v2 = ""

                            for k, n in v1 do
                                v2 = ("%*, %*"):format(v2, n)
                            end

                            chunkAndLogString((("RTN FILTERED CONVERSATIONS%*"):format(v2)))
                        end

                        ;(u42((multiGetConversationDetails(v1)))):catch(function(a1)
                            -- Line: 721
                            -- upvalues: u56 (upval)
                            u56:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->MultiGetConversationDetails, Status: " .. (tostring(a1)))
                        end)

                        if not u59.activeConversationId then
                            return
                        end

                        if table.find(channels_inspected, u59.activeConversationId) then
                            (u42(
                                (AppChatNetworking.rodux.GetConversationsParticipantsMetadata.API({u59.activeConversationId}))
                            )):catch(function(a1) -- Line: 735; upvalues: u56 (upval)
                                u56:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->GetConversationsParticipantsMetadata, Status: " .. (tostring(a1)))
                            end)

                            u42(refreshConversationUnfilteredThreadsDetails(u59.activeConversationId, u40))
                        end
                    end
                end
            )
            return function() -- Line: 747; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v12
    )

    v12 = {u42}
    useEffect(
        function()
            -- Line: 754
            -- upvalues: robloxEventReceiver (val), u56 (upval), u42 (val), AppChatNetworking (upval), u40 (val)
            local u5 = robloxEventReceiver:observeEvent(
                "EligibilityStatusChanged",
                function(a1, a2)
                    -- Line: 757
                    -- upvalues: u56 (upval), u42 (upval), AppChatNetworking (upval), u40 (upval)
                    u56:info("Received EligibilityStatusChanged notification")

                    local v1 = u40
                    ;(u42((AppChatNetworking.rodux.GetChatLandingModal.API(v1)))):catch(function(a1)
                        -- Line: 760
                        -- upvalues: u56 (upval)
                        u56:warning("Error in GetChatLandingModal request. Error: {}", (tostring(a1)))
                    end)
                end
            )
            return function() -- Line: 766; upvalues: u5 (val)
                if u5 and u5.disconnect then
                    u5:disconnect()
                end
            end
        end,
        v12
    )

    useChatTrustedConnectionsEvents({activeConversationId = u59.activeConversationId})

    return {}
end

return ChatEventReceiver