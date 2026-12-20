-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Realtime.FriendsChatRealtimeSubscriber
-- Decompile time: 16.61 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local ExpChatShared = require(Parent.ExpChatShared)
local ConversationChannels = require(Parent.AppChat.ConversationChannels)
local fetchNewerMessages = require(Parent.AppChat.fetchNewerMessages)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local classifyCommunicationChannelsEvent = require(script.Parent.classifyCommunicationChannelsEvent)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)
local GetFriendsChatNavigationStore = require(script.Parent.Parent.Stores.GetFriendsChatNavigationStore)
local GetFriendsChatRealtimeStore = require(script.Parent.Parent.Stores.GetFriendsChatRealtimeStore)
local FStringDebugFriendsChatConversationId = require(script.Parent.Parent.Flags.FStringDebugFriendsChatConversationId)
local u70 = ExpChatShared.Logger:new(script.Name)
local FriendshipNotifications = require(script.Parent.FriendshipNotifications)

local function fetchNewerMessagesSafe(a1, a2)
    -- Line: 65
    -- upvalues: ExpChatConversationListAdapter (val), GetConversationMessageListStore (val), fetchNewerMessages (val)
    -- upvalues: GetFriendsChatRealtimeStore (val), Players (val), u70 (val)
    -- types: a1: string, a2: function?
    local v1 = ExpChatConversationListAdapter.getConversationStore().getConversation(a1, false)
    local lastUpdated = v1

    if lastUpdated then
        lastUpdated = v1.lastUpdated
    end

    local u11 = {}

    for i, j in GetConversationMessageListStore(false).getOrderedIds(a1, false) do
        u11[j] = true
    end

    ;((fetchNewerMessages(a1)):andThen(function(a1_2)
        -- Line: 79
        -- upvalues: GetFriendsChatRealtimeStore (upval), Players (upval), a1 (val)
        -- upvalues: ExpChatConversationListAdapter (upval), lastUpdated (val), a2 (val), u11 (val)
        local v1
        local response = a1_2 and a1_2.response
        local responseBody = response and response.responseBody
        local messages = responseBody and responseBody.messages or {}
        local ingestedIds = a1_2 and a1_2.ingestedIds
        local v2 = GetFriendsChatRealtimeStore(false)
        local v3 = v2.getActiveConversationId(false)
        local LocalPlayer = Players.LocalPlayer
        local v4 = v3 ~= a1
        _, v1 = ExpChatConversationListAdapter.updateConversationPreviewFromMessages(
            a1,
            messages,
            {
                refreshListOnMissingConversation = true,
                hasUnreadMessages = v4,
                localUserId = if not LocalPlayer then 0 else LocalPlayer.UserId,
                unreadFreshnessLastUpdated = lastUpdated,
            }
        )

        if v1 then
            v2.addLocalUnread(a1)
        end

        if v3 == a1 then
            ExpChatConversationListAdapter.markConversationRead(a1, true)

            if a2 ~= nil then
                local v5 = false

                if ingestedIds ~= nil then
                    for i, j in ingestedIds do
                        if not u11[j] then
                            v5 = true
                            break
                        end
                    end
                end

                if v5 then
                    a2()
                end
            end
        end
    end)):catch(function(a1_2) -- Line: 118; upvalues: u70 (upval), a1 (val)
        u70:warning((("Failed to fetch newer messages for %*: %*"):format(a1, (tostring(a1_2)))))
    end)
end

local function getFirstConversationResponse(a1) -- Line: 125
    local v1 = if a1 == nil then nil else a1.responseBody or a1
    local conversations = v1 and v1.conversations

    if conversations ~= nil then
        return conversations[1]
    end

    return nil
end

local function updateSelectedFriendPlaceholder(a1, a2)
    -- Line: 131
    -- upvalues: ConversationChannels (val), GetFriendsChatNavigationStore (val)
    -- types: a1: string
    local v1 = if a2 == nil then nil else a2.responseBody or a2
    local conversations = v1 and v1.conversations
    local v2 = if conversations == nil then nil else conversations[1]

    if v2 ~= nil
        and v2.source == ConversationChannels.Source.Channels
        and v2.type == ConversationChannels.Type.OneToOne
        and v2.participant_user_ids ~= nil then
        v1 = ConversationChannels.getFriendConversationId(v2.participant_user_ids)
        local v3 = GetFriendsChatNavigationStore(false)

        if v3.getSelectedConversationId(false) == v1 then
            v3.setSelectedConversationId(v2.id or a1)
        end
    end
end

local function fetchConversationDetailsSafe(a1, a2, a3)
    -- Line: 150
    -- upvalues: ExpChatConversationListAdapter (val), updateSelectedFriendPlaceholder (val), u70 (val)
    -- types: a1: string, a2: boolean, a3: function
    ((ExpChatConversationListAdapter.fetchConversationDetailsToSignals(a1)):andThen(function(a1_2)
        -- Line: 156
        -- upvalues: a2 (val), a3 (val), a1 (val), updateSelectedFriendPlaceholder (upval)
        if a2 then
            local v1 = if a1_2 == nil then nil else a1_2.responseBody or a1_2
            local conversations = v1 and v1.conversations

            if (if conversations == nil then nil else conversations[1]) == nil then
                a3((("new conversation %*"):format(a1)))
                return
            end
        end

        updateSelectedFriendPlaceholder(a1, a1_2)
    end)):catch(function(a1_2) -- Line: 166; upvalues: u70 (upval), a1 (val)
        u70:warning((("Failed to fetch conversation details for %*: %*"):format(a1, (tostring(a1_2)))))
    end)
end

local function handleRemove(a1)
    -- Line: 172
    -- upvalues: ExpChatConversationListAdapter (val), GetFriendsChatNavigationStore (val)
    -- types: a1: string
    ExpChatConversationListAdapter.removeConversation(a1)

    local v1 = GetFriendsChatNavigationStore(false)

    if v1.getSelectedConversationId(false) == a1 then
        v1.setSelectedConversationId(nil)
    end
end

return function(a1)
    -- Line: 183
    -- upvalues: React (val), ExpChatConversationListAdapter (val), u70 (val), RealtimeDelivery (val)
    -- upvalues: classifyCommunicationChannelsEvent (val), fetchNewerMessagesSafe (val)
    -- upvalues: GetFriendsChatNavigationStore (val), fetchConversationDetailsSafe (val)
    -- upvalues: GetFriendsChatRealtimeStore (val), FStringDebugFriendsChatConversationId (val)
    -- upvalues: FriendshipNotifications (val)
    -- types: a1: table
    local onActiveConversationMessageReceived = a1.onActiveConversationMessageReceived
    local u5 = React.useRef(false)
    local u9 = React.useRef(0)

    local function requestConversationListRefresh(a1)
        -- Line: 193
        -- upvalues: u5 (val), u9 (val), ExpChatConversationListAdapter (upval), u70 (upval)
        -- types: a1: string
        local attempt
        u5.current = true
        local v1 = u9
        v1.current = v1.current + 1
        local current = u9.current

        function attempt(a1_2)
            -- Line: 198
            -- upvalues: u9 (upval), current (val), ExpChatConversationListAdapter (upval), u5 (upval), u70 (upval)
            -- upvalues: a1 (val), attempt (val)
            -- types: a1_2: number
            if u9.current ~= current then
                return
            end

            if ExpChatConversationListAdapter.getConversationStore().getListStatus(false).isFetchingConversations
                ~= true then
                if not u5.current then
                    return
                end

                u5.current = false
                ;(ExpChatConversationListAdapter.fetchConversationListPageToSignals()):catch(function(a1_2)
                    -- Line: 221
                    -- upvalues: u70 (upval), a1 (upval)
                    u70:warning((("Failed to refresh conversation list after %*: %*"):format(a1, (tostring(a1_2)))))
                end)

                return
            end

            if not (a1_2 <= 0) then
                task.delay(
                    1,
                    function() -- Line: 210; upvalues: attempt (upval), a1_2 (val)
                        attempt(a1_2 - 1)
                    end
                )
                return
            end

            u5.current = false
            u70:warning((("Gave up refreshing conversation list after %*: fetch still in flight"):format(a1)))
        end

        attempt(3)
    end

    RealtimeDelivery.useRealtimeNamespace(
        "CommunicationChannels",
        function(a1)
            -- Line: 229
            -- upvalues: classifyCommunicationChannelsEvent (upval), fetchNewerMessagesSafe (upval)
            -- upvalues: onActiveConversationMessageReceived (val), ExpChatConversationListAdapter (upval)
            -- upvalues: GetFriendsChatNavigationStore (upval), fetchConversationDetailsSafe (upval)
            -- upvalues: requestConversationListRefresh (val)
            local v1
            local v2 = classifyCommunicationChannelsEvent(a1)
            local channelId = v2.channelId

            if channelId == nil then
                return
            end

            if v2.kind == "fetchMessage" then
                fetchNewerMessagesSafe(channelId, onActiveConversationMessageReceived)
                return
            end

            if v2.kind == "removeConversation" then
                ExpChatConversationListAdapter.removeConversation(channelId)

                v1 = GetFriendsChatNavigationStore(false)

                if v1.getSelectedConversationId(false) ~= channelId then
                    return
                end

                v1.setSelectedConversationId(nil)

                return
            end

            if v2.kind == "fetchConversationDetails" then
                v1 = fetchConversationDetailsSafe
                local v3 = true

                if a1.Type ~= "AddedToChannel" then
                    v3 = a1.Type == "ChannelCreated"
                end

                v1(channelId, v3, requestConversationListRefresh)
            end
        end,
        {}
    )

    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "CommunicationChannels",
        function(a1, a2)
            -- Line: 252
            -- upvalues: GetFriendsChatRealtimeStore (upval), FStringDebugFriendsChatConversationId (upval)
            -- upvalues: fetchNewerMessagesSafe (upval), onActiveConversationMessageReceived (val)
            -- types: a2: boolean
            if a1 == Enum.ConnectionState.Connected and a2 then
                local v1 = GetFriendsChatRealtimeStore(false).getActiveConversationId(false)
                    or FStringDebugFriendsChatConversationId

                if v1 ~= "" then
                    fetchNewerMessagesSafe(v1, onActiveConversationMessageReceived)
                end
            end
        end,
        {}
    )

    RealtimeDelivery.useRealtimeNamespace(
        FriendshipNotifications.Namespace,
        function(a1)
            -- Line: 266
            -- upvalues: FriendshipNotifications (upval), u70 (upval), u5 (val), u9 (val)
            -- upvalues: ExpChatConversationListAdapter (upval)
            if a1 ~= nil and a1.Type == FriendshipNotifications.EventType.Created then
                local attempt
                u70:info((("Received friendship notification: %*"):format(a1.Type)))

                u5.current = true
                local v1 = u9
                v1.current = v1.current + 1
                local current = u9.current
                local u21 = "friendship update"

                function attempt(a1)
                    -- Line: 198
                    -- upvalues: u9 (upval), current (val), ExpChatConversationListAdapter (upval), u5 (upval)
                    -- upvalues: u70 (upval), u21 (val), attempt (val)
                    -- types: a1: number
                    if u9.current ~= current then
                        return
                    end

                    if ExpChatConversationListAdapter.getConversationStore().getListStatus(false).isFetchingConversations
                        ~= true then
                        if not u5.current then
                            return
                        end

                        u5.current = false
                        ;(ExpChatConversationListAdapter.fetchConversationListPageToSignals()):catch(function(a1)
                            -- Line: 221
                            -- upvalues: u70 (upval), u21 (upval)
                            u70:warning((("Failed to refresh conversation list after %*: %*"):format(u21, (tostring(a1)))))
                        end)

                        return
                    end

                    if not (a1 <= 0) then
                        task.delay(
                            1,
                            function() -- Line: 210; upvalues: attempt (upval), a1 (val)
                                attempt(a1 - 1)
                            end
                        )
                        return
                    end

                    u5.current = false
                    u70:warning((("Gave up refreshing conversation list after %*: fetch still in flight"):format(u21)))
                end

                attempt(3)
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 274; upvalues: u9 (val)
            return function() -- Line: 275; upvalues: u9 (upval)
                local v1 = u9
                v1.current = v1.current + 1
            end
        end,
        {}
    )

    return nil
end