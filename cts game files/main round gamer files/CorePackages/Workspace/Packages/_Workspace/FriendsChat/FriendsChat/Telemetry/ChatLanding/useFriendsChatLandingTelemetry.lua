-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.useFriendsChatLandingTelemetry
-- Decompile time: 10.19 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local ChatLandingTelemetryEvents = require(Parent.AppChat.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(Parent.AppChat.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(Parent.AppChat.ChatLandingTelemetryState)

require(Parent.AppChat.GetConversationListStore)

local GetFriendsChatSettingsStore = require(Parent.AppChat.GetFriendsChatSettingsStore)
local useTelemetry = require(Parent.AppChat.useTelemetry)
local FFlagFriendsChatLandingTelemetryFields = require(FriendsChat.Flags.FFlagFriendsChatLandingTelemetryFields)
local getChatLandingConversationInfo = require(script.Parent.getChatLandingConversationInfo)
local getChatLandingSharedCounts = require(script.Parent.getChatLandingSharedCounts)

local function getIsChatEnabled() -- Line: 26; upvalues: GetFriendsChatSettingsStore (val)
    return GetFriendsChatSettingsStore(false).getChatEnabled(false)
end

return function(a1)
    -- Line: 48
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), ChatLandingTelemetryState (val), React (val)
    -- upvalues: getChatLandingSharedCounts (val), ChatLandingTelemetryEvents (val), GetFriendsChatSettingsStore (val)
    -- upvalues: FFlagFriendsChatLandingTelemetryFields (val), getChatLandingConversationInfo (val)
    -- types: a1: table
    local emit = useTelemetry(ChatLandingTelemetryLayer.Context).emit
    local u8 = ChatLandingTelemetryState.useSetState()
    local u12 = React.useRef(a1.displayedConversations)
    u12.current = a1.displayedConversations
    local u17 = React.useRef(a1.isFiltered)
    u17.current = a1.isFiltered
    local u22 = React.useRef(emit)
    u22.current = emit
    local useMemo = React.useMemo
    local v1 = {a1.conversations}
    local u28 = useMemo(
        function() -- Line: 62; upvalues: getChatLandingSharedCounts (upval), a1 (val)
            return getChatLandingSharedCounts(a1.conversations)
        end,
        v1
    )
    local v2 = {u28, u8}

    React.useEffect(
        function() -- Line: 66; upvalues: u8 (val), u28 (val)
            u8(function(a1) -- Line: 67; upvalues: u28 (upval)
                local v1 = table.clone(a1)
                v1.chatLandingListCount = u28.chatLandingListCount
                v1.pendingConversationCount = u28.pendingConversationCount
                v1.unfilteredConversationCount = u28.unfilteredConversationCount

                return v1
            end)
        end,
        v2
    )

    React.useEffect(
        function()
            -- Line: 80
            -- upvalues: u22 (val), ChatLandingTelemetryEvents (upval), GetFriendsChatSettingsStore (upval)
            u22.current(
                ChatLandingTelemetryEvents.ScreenRendered,
                {isChatEnabled = GetFriendsChatSettingsStore(false).getChatEnabled(false)}
            )
        end,
        {}
    )

    local emptyStateType = a1.emptyStateType
    local v3 = {emptyStateType}

    React.useEffect(
        function()
            -- Line: 90
            -- upvalues: FFlagFriendsChatLandingTelemetryFields (upval), emptyStateType (val), u22 (val)
            -- upvalues: ChatLandingTelemetryEvents (upval)
            if FFlagFriendsChatLandingTelemetryFields and emptyStateType ~= nil then
                u22.current(
                    ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered,
                    {emptyStateType = emptyStateType}
                )
            end
        end,
        v3
    )

    return {
        fireSearchActivatedEvent = React.useCallback(
            function() -- Line: 98; upvalues: u22 (val), ChatLandingTelemetryEvents (upval)
                u22.current(
                    ChatLandingTelemetryEvents.ChatLandingSearchBtnClicked,
                    {}
                )
            end,
            {}
        ),
        fireConversationClickedEvent = React.useCallback(
            function(a1, a2, a3)
                -- Line: 103
                -- upvalues: getChatLandingConversationInfo (upval), u12 (val), u17 (val), u22 (val)
                -- upvalues: ChatLandingTelemetryEvents (upval)
                -- types: a3: string?
                if a1 ~= nil and a1.id ~= nil then
                    local v1 = getChatLandingConversationInfo(
                        a1,
                        u12.current or {},
                        u17.current == true
                    )
                    local v2 = table.clone(v1)
                    v2.osaImpressionId = a3

                    u22.current(ChatLandingTelemetryEvents.ConversationClicked, v2)

                    u22.current(
                        ChatLandingTelemetryEvents.ConversationClickedIndexStat,
                        {statValue = v1.selectedIndex}
                    )
                end
            end,
            {}
        ),
        fireConversationImpressionEvent = React.useCallback(
            function(a1)
                -- Line: 122
                -- upvalues: getChatLandingConversationInfo (upval), u12 (val), u17 (val), u22 (val)
                -- upvalues: ChatLandingTelemetryEvents (upval)
                if a1 ~= nil and a1.id ~= nil then
                    local v1 = getChatLandingConversationInfo(
                        a1,
                        u12.current or {},
                        u17.current == true
                    )
                    u22.current(ChatLandingTelemetryEvents.ConversationCellRendered, v1)

                    u22.current(
                        ChatLandingTelemetryEvents.ConversationCellRenderedIndexStat,
                        {statValue = v1.selectedIndex}
                    )
                end
            end,
            {}
        ),
    }
end