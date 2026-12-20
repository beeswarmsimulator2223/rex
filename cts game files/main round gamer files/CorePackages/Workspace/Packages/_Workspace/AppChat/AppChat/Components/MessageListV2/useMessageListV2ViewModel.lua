-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.useMessageListV2ViewModel
-- Decompile time: 56.84 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local isScrolledAwayFromLatest = require(AppChat.Components.ChatConversation.ScrollToLatest.isScrolledAwayFromLatest)
local GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
local ListItems = require(script.Parent.ListItems)

require(script.Parent.MessageListContext)

local MessageRowTypes = require(script.Parent.MessageRowTypes)
local useDelayedScrollToStart = require(script.Parent.useDelayedScrollToStart)
local useInitialScrollAlignment = require(script.Parent.useInitialScrollAlignment)
local useMessageListLayout = require(script.Parent.useMessageListLayout)
local useViewportResizeCompensation = require(script.Parent.useViewportResizeCompensation)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local createScrollIntervalTracker = require(AppChat.Telemetry.createScrollIntervalTracker)
local FFlagAppChatConversationLoadingSkeleton = require(AppChat.Flags.FFlagAppChatConversationLoadingSkeleton)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatScrollToLatest = require(AppChat.Flags.FFlagAppChatScrollToLatest)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local FIntAppChatInitialMessageFetchLimit = require(AppChat.Flags.FIntAppChatInitialMessageFetchLimit)
local FFlagAppChatMessageListV2ScrollToStartOnOpen = require(AppChat.Flags.FFlagAppChatMessageListV2ScrollToStartOnOpen)
local FFlagAppChatMessageListV2StableRowCallbacks = require(AppChat.Flags.FFlagAppChatMessageListV2StableRowCallbacks)
local FFlagAppChatMessageListV2ScrollParity = require(AppChat.Flags.FFlagAppChatMessageListV2ScrollParity)
local FFlagAppChatMessageListV2FollowIncoming = require(AppChat.Flags.FFlagAppChatMessageListV2FollowIncoming)
local FFlagAppChatMessageListV2ShowBeforeMeasured = require(AppChat.Flags.FFlagAppChatMessageListV2ShowBeforeMeasured)
local FIntAppChatMessageListV2OverscanRows = require(AppChat.Flags.FIntAppChatMessageListV2OverscanRows)
local FIntAppChatMessageListV2StartReachedViewports = require(AppChat.Flags.FIntAppChatMessageListV2StartReachedViewports)
local FIntAppChatMessageInitialFetchMinMessages = require(AppChat.Flags.FIntAppChatMessageInitialFetchMinMessages)
local u128 = {}
u128.viewportFraction = math.max(0, FIntAppChatMessageListV2StartReachedViewports)

local function noop() -- Line: 45
end

local function isIncomingChatMessage(a1) -- Line: 47; upvalues: EnumMessageTypes (val)
    local v1 = false

    if a1.isIncoming == true then
        v1 = true

        if a1.messageType ~= EnumMessageTypes.PlainText then
            v1 = a1.messageType == EnumMessageTypes.Link
        end
    end

    return v1
end

local function findNewestIncomingChatMessageId(a1) -- Line: 52; upvalues: EnumMessageTypes (val); types: a1: table
    local v1, v2
    local v3 = a1

    for i = #a1, 1, -1 do
        v2 = v3[i]
        v1 = false

        if v2.isIncoming == true then
            v1 = true

            if v2.messageType ~= EnumMessageTypes.PlainText then
                v1 = v2.messageType == EnumMessageTypes.Link
            end
        end

        if v1 then
            return v3[i].messageId
        end
    end

    return nil
end

local function useStableRowCallbacks(a1, a2) -- Line: 111; upvalues: React (val); types: a1: table, a2: boolean
    local v1 = React.useMemo(
        function() -- Line: 112; upvalues: a1 (val)
            local function forward(a1_2) -- Line: 113; upvalues: a1 (upval); types: a1_2: string
                return function(...) -- Line: 114; upvalues: a1 (upval), a1_2 (val)
                    local v1 = a1.current[a1_2]

                    if v1 ~= nil then
                        return v1(...)
                    end

                    return nil
                end
            end

            local v1 = {}
            local u2 = "closeKeyboard"

            function v1.closeKeyboard(...) -- Line: 114; upvalues: a1 (upval), u2 (val)
                local v1 = a1.current[u2]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end

            local u4 = "onDetailsOpened"

            function v1.onDetailsOpened(...) -- Line: 114; upvalues: a1 (upval), u4 (val)
                local v1 = a1.current[u4]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end

            local u6 = "openGameDetailsPage"

            function v1.openGameDetailsPage(...) -- Line: 114; upvalues: a1 (upval), u6 (val)
                local v1 = a1.current[u6]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end

            local u8 = "openMomentsDeepLink"

            function v1.openMomentsDeepLink(...) -- Line: 114; upvalues: a1 (upval), u8 (val)
                local v1 = a1.current[u8]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end

            local u10 = "openViewProfile"

            function v1.openViewProfile(...) -- Line: 114; upvalues: a1 (upval), u10 (val)
                local v1 = a1.current[u10]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end

            return v1
        end,
        {}
    )
    return {
        closeKeyboard = v1.closeKeyboard,
        onDetailsOpened = v1.onDetailsOpened,
        openGameDetailsPage = v1.openGameDetailsPage,
        openMomentsDeepLink = if not a2 then nil else v1.openMomentsDeepLink,
        openViewProfile = v1.openViewProfile,
    }
end

return function(a1)
    -- Line: 139
    -- upvalues: React (val), ListItems (val), EnumMessageTypes (val), FFlagAppChatPerfTracking (val)
    -- upvalues: AppChatPerfTracker (val), Signals (val), GetConversationMessageViewModelStore (val), SignalsReact (val)
    -- upvalues: FFlagAppChatRefreshHistoryOnPush (val), FIntAppChatMessageInitialFetchMinMessages (val)
    -- upvalues: FIntAppChatInitialMessageFetchLimit (val), FFlagAppChatMessageListV2ScrollParity (val)
    -- upvalues: useViewportResizeCompensation (val), createScrollIntervalTracker (val), isScrolledAwayFromLatest (val)
    -- upvalues: FFlagAppChatScrollToLatest (val), ViewRecycler (val), FFlagAppChatMessageListV2FollowIncoming (val)
    -- upvalues: FFlagAppChatMessageListV2ScrollToStartOnOpen (val), useInitialScrollAlignment (val)
    -- upvalues: useDelayedScrollToStart (val), useMessageListLayout (val)
    -- upvalues: FFlagAppChatMessageListV2ShowBeforeMeasured (val), u128 (val), MessageRowTypes (val)
    -- upvalues: FIntAppChatMessageListV2OverscanRows (val), FFlagAppChatMessageListV2StableRowCallbacks (val)
    -- upvalues: useStableRowCallbacks (val), noop (val), FFlagAppChatConversationLoadingSkeleton (val)
    -- types: a1: table
    local Start, current, current_2, current_3, current_4, readingMessagesIsEnabled, scrollToLatestRef, u116, u127,
        u145, u154, u167, u171, u176, u180, u184, u188, u193, u226, u230, u234, u235, u242, u256, u265, u291, u296,
        u302, u307, u317, u318, u324, u331, u342, u378, u382, u386, u455, u467, u655, u69, u85, u94, u99, useMemo_5,
        v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22
    local u108 = React.useRef(a1)
    u108.current = a1
    local conversationId = a1.conversationId
    local u141 = React.useRef(nil)
    local useMemo = React.useMemo
    local v23 = {a1.itemList}
    local u410 = useMemo(
        function() -- Line: 145; upvalues: ListItems (upval), a1 (val), u141 (val)
            return ListItems.build(a1.itemList, u141.current)
        end,
        v23
    )
    u141.current = u410
    local items = u410.items
    local u66 = #items
    local v24 = React.useRef(nil)

    if v24.current == nil then
        local messageId, v25

        for i = #items, 1, -1 do
            v25 = items[i]
            v2 = false

            if v25.isIncoming == true then
                v2 = true

                if v25.messageType ~= EnumMessageTypes.PlainText then
                    v2 = v25.messageType == EnumMessageTypes.Link
                end
            end

            if v2 then
                messageId = items[i].messageId
                v24.current = messageId
                current = v24.current
                u69 = React.useRef(u66)
                v2 = {u66, conversationId}

                React.useEffect(
                    function()
                        -- Line: 160
                        -- upvalues: FFlagAppChatPerfTracking (upval), u66 (val), u69 (val), AppChatPerfTracker (upval)
                        -- upvalues: conversationId (val)
                        if FFlagAppChatPerfTracking and u69.current < u66 then
                            AppChatPerfTracker.finish(
                                AppChatPerfTracker.Events.PaginationMessageList,
                                {conversationId = conversationId}
                            )
                        end

                        u69.current = u66
                    end,
                    v2
                )

                u85 = React.useRef(0)
                v1 = items[u66]
                u94 = if v1 == nil then nil else ListItems.getKey(v1)
                u99 = React.useRef(u94)
                v3 = {u94}

                React.useEffect(
                    function() -- Line: 175; upvalues: u99 (val), u94 (val), u85 (val), u108 (val)
                        local current = u99.current
                        u99.current = u94

                        if current ~= nil
                            and u94 ~= nil
                            and u94 ~= current
                            and u85.current < 64 then
                            u108.current.markAsRead()
                        end
                    end,
                    v3
                )

                u116 = React.useRef(nil)
                v4 = {conversationId}
                u127 = SignalsReact.useSignalState(
                    (React.useMemo(
                        function()
                            -- Line: 190
                            -- upvalues: Signals (upval), GetConversationMessageViewModelStore (upval)
                            -- upvalues: conversationId (val)
                            return Signals.createComputed(function(a1)
                                -- Line: 191
                                -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (upval)
                                local v1 = GetConversationMessageViewModelStore(false).conversationMessageListStore.getMetadata(conversationId, a1)
                                local v2 = false

                                if v1 ~= nil then
                                    v2 = v1.isLoading == true
                                end

                                return v2
                            end)
                        end,
                        v4
                    ))
                )
                v5 = {u127}

                React.useEffect(
                    function() -- Line: 198; upvalues: u127 (val), u116 (val)
                        if not u127 then
                            u116.current = nil
                        end
                    end,
                    v5
                )

                v5 = {conversationId}
                u145 = React.useCallback(
                    function(a1)
                        -- Line: 203
                        -- upvalues: u108 (val), FFlagAppChatRefreshHistoryOnPush (upval)
                        -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (val), u141 (val)
                        -- upvalues: ListItems (upval), u116 (val), FFlagAppChatPerfTracking (upval)
                        -- upvalues: AppChatPerfTracker (upval)
                        -- types: a1: boolean?
                        local loadNext = u108.current.loadNext

                        if loadNext == nil then
                            return
                        end

                        if FFlagAppChatRefreshHistoryOnPush
                            and a1 ~= true
                            and GetConversationMessageViewModelStore(false).conversationMessageListStore.resumePushHistory(conversationId) then
                            return
                        end

                        local items = u141.current.items
                        local v1 = items[1]
                        local v2 = ("%*:%*"):format(#items, if v1 == nil then "" else ListItems.getKey(v1))

                        if u116.current == v2 then
                            return
                        end

                        u116.current = v2

                        if FFlagAppChatPerfTracking then
                            AppChatPerfTracker.start(
                                AppChatPerfTracker.Events.PaginationMessageList,
                                {conversationId = conversationId}
                            )
                        end

                        loadNext()
                    end,
                    v5
                )
                u154 = a1.openAtStart == true
                v6 = {conversationId, u154}
                u167 = SignalsReact.useSignalState(
                    (React.useMemo(
                        function()
                            -- Line: 234
                            -- upvalues: Signals (upval), GetConversationMessageViewModelStore (upval)
                            -- upvalues: conversationId (val), u154 (val)
                            -- upvalues: FIntAppChatMessageInitialFetchMinMessages (upval)
                            return Signals.createComputed(function(a1)
                                -- Line: 235
                                -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (upval)
                                -- upvalues: u154 (upval), FIntAppChatMessageInitialFetchMinMessages (upval)
                                local conversationMessageListStore = GetConversationMessageViewModelStore(false).conversationMessageListStore
                                local v1 = conversationMessageListStore.getMetadata(conversationId, a1)

                                if v1 ~= nil and v1.fetchedOldest == true then
                                    return nil
                                end

                                local v2 = #conversationMessageListStore.getOrderedIds(conversationId, a1)

                                if not u154 and FIntAppChatMessageInitialFetchMinMessages <= v2 then
                                    return nil
                                end

                                return v2
                            end)
                        end,
                        v6
                    ))
                )
                u171 = a1.loadNext ~= nil
                u176 = u171

                if u176 then
                    u176 = u167 ~= nil
                end

                u180 = React.useRef(0)
                u184 = React.useRef(nil)
                u188 = React.useRef(false)
                v7, u193 = React.useState(false)
                v8 = {conversationId, u167, u176, u154, u145}

                React.useEffect(
                    function()
                        -- Line: 258
                        -- upvalues: u176 (val), u154 (val), u180 (val), FIntAppChatInitialMessageFetchLimit (upval)
                        -- upvalues: u184 (val), u167 (val), u188 (val), u145 (val)
                        -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval)
                        -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (val), u193 (val)
                        if u176 and not u154 and u180.current < FIntAppChatInitialMessageFetchLimit then
                            u180.current = u180.current + 1
                            u184.current = u167
                            u188.current = false

                            u145(if not FFlagAppChatRefreshHistoryOnPush then nil else true)

                            local v1 = GetConversationMessageViewModelStore(false).conversationMessageListStore.getMetadata(conversationId)

                            if v1 == nil or v1.isLoading ~= true then
                                u193(true)
                            end
                        end
                    end,
                    v8
                )

                v8 = {u127, u167}
                React.useEffect(
                    function()
                        -- Line: 277
                        -- upvalues: u127 (val), u188 (val), u167 (val), u184 (val), u180 (val)
                        -- upvalues: FIntAppChatInitialMessageFetchLimit (upval), u193 (val)
                        if u127 then
                            u188.current = true
                            return
                        end

                        if u188.current then
                            if u167 == u184.current then
                                u193(true)
                            else
                                local current = u180.current

                                if FIntAppChatInitialMessageFetchLimit <= current then
                                    u193(true)
                                end
                            end
                        end
                    end,
                    v8
                )

                u226 = React.useRef(nil)
                u230 = React.useRef(nil)
                u234, u235 = React.useState(nil)
                u242 = nil

                if FFlagAppChatMessageListV2ScrollParity then
                    u242 = useViewportResizeCompensation(u226, u234)
                end

                v9 = {u234, conversationId}
                React.useEffect(
                    function()
                        -- Line: 301
                        -- upvalues: FFlagAppChatPerfTracking (upval), u234 (val), createScrollIntervalTracker (upval)
                        -- upvalues: AppChatPerfTracker (upval), conversationId (val), u230 (val)
                        if FFlagAppChatPerfTracking and u234 ~= nil then
                            local u9 = createScrollIntervalTracker(
                                AppChatPerfTracker.Events.ScrollMessageList,
                                u234,
                                {conversationId = conversationId}
                            )
                            u230.current = u9

                            return function() -- Line: 311; upvalues: u9 (val), u230 (upval)
                                u9.cleanup()

                                u230.current = nil
                            end
                        end

                        return nil
                    end,
                    v9
                )

                u256 = React.useRef(false)
                u265 = React.useCallback(
                    function(a1) -- Line: 318; upvalues: u108 (val), isScrolledAwayFromLatest (upval), u256 (val)
                        local onScrolledAwayFromLatestChanged = u108.current.onScrolledAwayFromLatestChanged

                        if onScrolledAwayFromLatestChanged == nil then
                            return
                        end

                        local v1 = isScrolledAwayFromLatest(a1.distanceFromEnd, a1.viewportLength)

                        if v1 ~= u256.current then
                            u256.current = v1
                            onScrolledAwayFromLatestChanged(v1)
                        end
                    end,
                    {}
                )
                scrollToLatestRef = a1.scrollToLatestRef
                v10 = {scrollToLatestRef}

                React.useEffect(
                    function()
                        -- Line: 331
                        -- upvalues: FFlagAppChatScrollToLatest (upval), scrollToLatestRef (val), u226 (val)
                        if FFlagAppChatScrollToLatest and scrollToLatestRef ~= nil then
                            local function scrollToLatest() -- Line: 335; upvalues: u226 (upval)
                                local current = u226.current

                                if current ~= nil then
                                    current.scrollToEnd()
                                end
                            end

                            scrollToLatestRef.current = scrollToLatest

                            return function() -- Line: 342; upvalues: scrollToLatestRef (upval), scrollToLatest (val)
                                if scrollToLatestRef.current == scrollToLatest then
                                    scrollToLatestRef.current = nil
                                end
                            end
                        end

                        return nil
                    end,
                    v10
                )

                v10 = {u242}
                u291 = React.useCallback(
                    function()
                        -- Line: 349
                        -- upvalues: u230 (val), u226 (val), u85 (val), u242 (ref), u141 (val), u108 (val)
                        -- upvalues: FFlagAppChatScrollToLatest (upval), u265 (val)
                        if u230.current ~= nil then
                            u230.current.onScrollTick()
                        end

                        local current = u226.current

                        if current == nil then
                            return
                        end

                        local v1 = current.getScrollState()
                        local distanceFromEnd = v1.distanceFromEnd
                        u85.current = distanceFromEnd

                        if u242 ~= nil then
                            u242.onScrolled(distanceFromEnd)
                        end

                        if distanceFromEnd < 64 and #u141.current.items > 0 then
                            u108.current.markAsRead()
                        end

                        if FFlagAppChatScrollToLatest then
                            u265(v1)
                        end
                    end,
                    v10
                )
                u296 = React.useCallback(
                    function() -- Line: 373; upvalues: u226 (val), u265 (val)
                        local current = u226.current

                        if current ~= nil then
                            u265(current.getScrollState())
                        end
                    end,
                    {}
                )
                v11 = {u242}
                u302 = React.useCallback(
                    function() -- Line: 379; upvalues: u242 (ref), u296 (val)
                        if u242 ~= nil then
                            u242.onContentLengthChanged()
                        end

                        u296()
                    end,
                    v11
                )
                readingMessagesIsEnabled = a1.readingMessagesIsEnabled
                u307 = React.useRef(readingMessagesIsEnabled)
                v12 = {readingMessagesIsEnabled}

                React.useEffect(
                    function()
                        -- Line: 388
                        -- upvalues: u307 (val), readingMessagesIsEnabled (val), u85 (val), u108 (val)
                        local current = u307.current
                        u307.current = readingMessagesIsEnabled

                        if readingMessagesIsEnabled and not current and u85.current < 64 then
                            u108.current.markAsRead()
                        end
                    end,
                    v12
                )

                u317, u318 = React.useState(0)
                v13 = {u242}
                u324 = React.useCallback(
                    function(a1)
                        -- Line: 397
                        -- upvalues: u318 (val), u242 (ref), FFlagAppChatScrollToLatest (upval), u296 (val)
                        -- types: a1: userdata
                        u318(a1.X)

                        if u242 ~= nil then
                            u242.onViewportChanged(a1.Y)
                        end

                        if FFlagAppChatScrollToLatest then
                            u296()
                        end
                    end,
                    v13
                )
                v14 = {u242}
                u331 = React.useCallback(
                    function(a1) -- Line: 407; upvalues: u242 (ref), u235 (val); types: a1: userdata?
                        if a1 ~= nil then
                            a1.Selectable = false
                        end

                        if u242 ~= nil then
                            u242.onScrollingFrameChanged(a1)
                        end

                        u235(a1)
                    end,
                    v14
                )
                v13 = u176 and (u154 or not v7)
                u342 = true

                if a1.isInitialMessageLoading ~= true then
                    u342 = v13
                end

                v15 = React.useRef(nil)

                if v15.current == nil and not u342 then
                    Start = if not u154 then
                        ViewRecycler.ScrollAlignment.End
                    else
                        ViewRecycler.ScrollAlignment.Start
                    v15.current = Start
                end

                current_2 = v15.current
                u378 = React.useRef(u410.byKey)
                u382 = React.useRef(false)
                u386 = React.useRef(nil)
                v16 = React.useRef(nil)

                if FFlagAppChatMessageListV2FollowIncoming and v16.current ~= u410 then
                    v16.current = u410
                    current_4 = u226.current
                    u386.current = if current_4 == nil then
                        nil
                    else
                        current_4.getScrollState().distanceFromEnd
                end

                v18 = {u410, u342}
                React.useEffect(
                    function()
                        -- Line: 445
                        -- upvalues: u378 (val), u410 (val), u382 (val), u342 (val), u226 (val), ListItems (upval)
                        -- upvalues: u386 (val), FFlagAppChatMessageListV2FollowIncoming (upval)
                        local current = u378.current
                        u378.current = u410.byKey
                        local current_2 = u382.current
                        u382.current = not u342
                        local v1 = u410.items[#u410.items]
                        local current_3 = u226.current

                        if current_2
                            and current_3 ~= nil
                            and v1 ~= nil
                            and current[ListItems.getKey(v1)] == nil then
                            local current_4 = u386.current

                            if v1.isIncoming ~= true then
                                current_3.scrollToEnd()
                                return
                            end

                            if FFlagAppChatMessageListV2FollowIncoming
                                and current_4 ~= nil
                                and current_4 < 33 then
                                current_3.scrollToEnd()
                            end
                        end
                    end,
                    v18
                )

                if FFlagAppChatMessageListV2ScrollToStartOnOpen then
                    current_2 = useInitialScrollAlignment(u154, u342, u226, u234)
                end

                if FFlagAppChatMessageListV2ScrollParity then
                    useDelayedScrollToStart(u154, u342, u226)
                end

                v17, u455 = React.useState(false)
                v18 = React.useCallback(
                    function() -- Line: 478; upvalues: u455 (val)
                        u455(true)
                    end,
                    {}
                )
                u467 = useMessageListLayout(if not FFlagAppChatMessageListV2ShowBeforeMeasured then v18 else nil)
                v19 = React.useRef(false)
                current_3 = FFlagAppChatMessageListV2ShowBeforeMeasured

                if not current_3 then
                    current_3 = v19.current

                    if not current_3 then
                        current_3 = v17

                        if not current_3 then
                            current_3 = u66 == 0
                        end
                    end
                end

                if not u342 then
                    v19.current = current_3
                end

                v21 = {
                    u331,
                    u171,
                    current_2,
                    current_3,
                    items,
                    u467,
                    u302,
                    u291,
                    u324,
                    u145,
                    u242,
                }
                v20 = React.useMemo(
                    function()
                        -- Line: 492
                        -- upvalues: ViewRecycler (upval), u128 (upval), current_2 (ref), items (val), ListItems (upval)
                        -- upvalues: u467 (val), MessageRowTypes (upval), u226 (val)
                        -- upvalues: FIntAppChatMessageListV2OverscanRows (upval), u171 (val), u145 (val), u291 (val)
                        -- upvalues: u242 (ref), FFlagAppChatScrollToLatest (upval), u302 (val), u324 (val), u331 (val)
                        -- upvalues: current_3 (val)
                        local v1 = table.clone(
                            ViewRecycler.ChatPreset.create({startReachedThreshold = u128})
                        )
                        v1.initialScrollAlignment = current_2 or v1.initialScrollAlignment
                        v1.data = {items = items, getItemKey = ListItems.getKey}
                        v1.layout = u467
                        v1.axis = ViewRecycler.Axis.Y
                        v1.itemType = MessageRowTypes.MessageRowType
                        v1.pinnedEndItem = MessageRowTypes.EndSpacerItem
                        v1.listRef = u226
                        v1.overscan = FIntAppChatMessageListV2OverscanRows
                        v1.onStartReached = if not u171 then nil else u145
                        v1.onScrollOffsetChanged = u291

                        if u242 ~= nil then
                            v1.onContentLengthChanged = u242.onContentLengthChanged
                        end

                        if FFlagAppChatScrollToLatest then
                            v1.onContentLengthChanged = u302
                        end

                        v1.onViewportChanged = u324
                        v1.scrollingFrameRef = u331
                        v1.scrollingFrameProps = {
                            Name = "MessageList",
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ScrollBarThickness = 0,
                            Visible = current_3,
                        }

                        return v1
                    end,
                    v21
                )
                u655 = a1

                if FFlagAppChatMessageListV2StableRowCallbacks then
                    u655 = useStableRowCallbacks(u108, a1.openMomentsDeepLink ~= nil)
                end

                useMemo_5 = React.useMemo
                v22 = {
                    conversationId,
                    u317,
                    current,
                    a1.wideMode,
                    a1.isDebugEnabled,
                    a1.viewProfileOnAvatarPressed,
                    a1.inputBoxRef,
                    u655.closeKeyboard,
                    u655.onDetailsOpened,
                    u655.openGameDetailsPage,
                    u655.openMomentsDeepLink,
                    u655.openViewProfile,
                    a1.invalidMessageTypeText,
                    a1.messageDefaultNoticeText,
                    a1.messageModeratedNoticeText,
                    a1.messageHiddenNoticeText,
                    a1.unknownUserText,
                }

                return {
                    contextValue = useMemo_5(
                        function()
                            -- Line: 548
                            -- upvalues: conversationId (val), u317 (val), a1 (val), current (val), u655 (ref)
                            -- upvalues: noop (upval)
                            local v1 = {
                                conversationId = conversationId,
                                width = u317,
                                wideMode = a1.wideMode == true,
                                isDebugEnabled = a1.isDebugEnabled == true,
                                lastIncomingChatMessageId = current,
                                viewProfileOnAvatarPressed = a1.viewProfileOnAvatarPressed ~= false,
                                inputBoxRef = a1.inputBoxRef,
                            }
                            local closeKeyboard = u655.closeKeyboard or noop
                            v1.closeKeyboard = closeKeyboard
                            local onDetailsOpened = u655.onDetailsOpened or noop
                            v1.onDetailsOpened = onDetailsOpened
                            local openGameDetailsPage = u655.openGameDetailsPage or noop
                            v1.openGameDetailsPage = openGameDetailsPage
                            v1.openMomentsDeepLink = u655.openMomentsDeepLink
                            local openViewProfile = u655.openViewProfile or noop
                            v1.openViewProfile = openViewProfile
                            v1.invalidMessageTypeText = a1.invalidMessageTypeText
                            v1.messageDefaultNoticeText = a1.messageDefaultNoticeText
                            v1.messageModeratedNoticeText = a1.messageModeratedNoticeText
                            v1.messageHiddenNoticeText = a1.messageHiddenNoticeText
                            v1.unknownUserText = a1.unknownUserText

                            return v1
                        end,
                        v22
                    ),
                    listProps = v20,
                    isLoading = u342,
                    isListVisible = current_3,
                    showLoadingSkeleton = FFlagAppChatConversationLoadingSkeleton,
                }
            end
        end

        v24.current = nil
    end

    current = v24.current
    u69 = React.useRef(u66)
    v2 = {u66, conversationId}

    React.useEffect(
        function()
            -- Line: 160
            -- upvalues: FFlagAppChatPerfTracking (upval), u66 (val), u69 (val), AppChatPerfTracker (upval)
            -- upvalues: conversationId (val)
            if FFlagAppChatPerfTracking and u69.current < u66 then
                AppChatPerfTracker.finish(
                    AppChatPerfTracker.Events.PaginationMessageList,
                    {conversationId = conversationId}
                )
            end

            u69.current = u66
        end,
        v2
    )

    u85 = React.useRef(0)
    v1 = items[u66]
    u94 = if v1 == nil then nil else ListItems.getKey(v1)
    u99 = React.useRef(u94)
    v3 = {u94}

    React.useEffect(
        function() -- Line: 175; upvalues: u99 (val), u94 (val), u85 (val), u108 (val)
            local current = u99.current
            u99.current = u94

            if current ~= nil and u94 ~= nil and u94 ~= current and u85.current < 64 then
                u108.current.markAsRead()
            end
        end,
        v3
    )

    u116 = React.useRef(nil)
    v4 = {conversationId}
    u127 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 190
                -- upvalues: Signals (upval), GetConversationMessageViewModelStore (upval), conversationId (val)
                return Signals.createComputed(function(a1)
                    -- Line: 191
                    -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (upval)
                    local v1 = GetConversationMessageViewModelStore(false).conversationMessageListStore.getMetadata(conversationId, a1)
                    local v2 = false

                    if v1 ~= nil then
                        v2 = v1.isLoading == true
                    end

                    return v2
                end)
            end,
            v4
        ))
    )
    v5 = {u127}

    React.useEffect(
        function() -- Line: 198; upvalues: u127 (val), u116 (val)
            if not u127 then
                u116.current = nil
            end
        end,
        v5
    )

    v5 = {conversationId}
    u145 = React.useCallback(
        function(a1)
            -- Line: 203
            -- upvalues: u108 (val), FFlagAppChatRefreshHistoryOnPush (upval)
            -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (val), u141 (val)
            -- upvalues: ListItems (upval), u116 (val), FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
            -- types: a1: boolean?
            local loadNext = u108.current.loadNext

            if loadNext == nil then
                return
            end

            if FFlagAppChatRefreshHistoryOnPush
                and a1 ~= true
                and GetConversationMessageViewModelStore(false).conversationMessageListStore.resumePushHistory(conversationId) then
                return
            end

            local items = u141.current.items
            local v1 = items[1]
            local v2 = ("%*:%*"):format(#items, if v1 == nil then "" else ListItems.getKey(v1))

            if u116.current == v2 then
                return
            end

            u116.current = v2

            if FFlagAppChatPerfTracking then
                AppChatPerfTracker.start(
                    AppChatPerfTracker.Events.PaginationMessageList,
                    {conversationId = conversationId}
                )
            end

            loadNext()
        end,
        v5
    )
    u154 = a1.openAtStart == true
    v6 = {conversationId, u154}
    u167 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 234
                -- upvalues: Signals (upval), GetConversationMessageViewModelStore (upval), conversationId (val)
                -- upvalues: u154 (val), FIntAppChatMessageInitialFetchMinMessages (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 235
                    -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (upval), u154 (upval)
                    -- upvalues: FIntAppChatMessageInitialFetchMinMessages (upval)
                    local conversationMessageListStore = GetConversationMessageViewModelStore(false).conversationMessageListStore
                    local v1 = conversationMessageListStore.getMetadata(conversationId, a1)

                    if v1 ~= nil and v1.fetchedOldest == true then
                        return nil
                    end

                    local v2 = #conversationMessageListStore.getOrderedIds(conversationId, a1)

                    if not u154 and FIntAppChatMessageInitialFetchMinMessages <= v2 then
                        return nil
                    end

                    return v2
                end)
            end,
            v6
        ))
    )
    u171 = a1.loadNext ~= nil
    u176 = u171

    if u176 then
        u176 = u167 ~= nil
    end

    u180 = React.useRef(0)
    u184 = React.useRef(nil)
    u188 = React.useRef(false)
    v7, u193 = React.useState(false)
    v8 = {conversationId, u167, u176, u154, u145}

    React.useEffect(
        function()
            -- Line: 258
            -- upvalues: u176 (val), u154 (val), u180 (val), FIntAppChatInitialMessageFetchLimit (upval), u184 (val)
            -- upvalues: u167 (val), u188 (val), u145 (val), FFlagAppChatRefreshHistoryOnPush (upval)
            -- upvalues: GetConversationMessageViewModelStore (upval), conversationId (val), u193 (val)
            if u176 and not u154 and u180.current < FIntAppChatInitialMessageFetchLimit then
                u180.current = u180.current + 1
                u184.current = u167
                u188.current = false

                u145(if not FFlagAppChatRefreshHistoryOnPush then nil else true)

                local v1 = GetConversationMessageViewModelStore(false).conversationMessageListStore.getMetadata(conversationId)

                if v1 == nil or v1.isLoading ~= true then
                    u193(true)
                end
            end
        end,
        v8
    )

    v8 = {u127, u167}
    React.useEffect(
        function()
            -- Line: 277
            -- upvalues: u127 (val), u188 (val), u167 (val), u184 (val), u180 (val)
            -- upvalues: FIntAppChatInitialMessageFetchLimit (upval), u193 (val)
            if u127 then
                u188.current = true
                return
            end

            if u188.current then
                if u167 == u184.current then
                    u193(true)
                else
                    local current = u180.current

                    if FIntAppChatInitialMessageFetchLimit <= current then
                        u193(true)
                    end
                end
            end
        end,
        v8
    )

    u226 = React.useRef(nil)
    u230 = React.useRef(nil)
    u234, u235 = React.useState(nil)
    u242 = nil

    if FFlagAppChatMessageListV2ScrollParity then
        u242 = useViewportResizeCompensation(u226, u234)
    end

    v9 = {u234, conversationId}
    React.useEffect(
        function()
            -- Line: 301
            -- upvalues: FFlagAppChatPerfTracking (upval), u234 (val), createScrollIntervalTracker (upval)
            -- upvalues: AppChatPerfTracker (upval), conversationId (val), u230 (val)
            if FFlagAppChatPerfTracking and u234 ~= nil then
                local u9 = createScrollIntervalTracker(
                    AppChatPerfTracker.Events.ScrollMessageList,
                    u234,
                    {conversationId = conversationId}
                )
                u230.current = u9

                return function() -- Line: 311; upvalues: u9 (val), u230 (upval)
                    u9.cleanup()

                    u230.current = nil
                end
            end

            return nil
        end,
        v9
    )

    u256 = React.useRef(false)
    u265 = React.useCallback(
        function(a1) -- Line: 318; upvalues: u108 (val), isScrolledAwayFromLatest (upval), u256 (val)
            local onScrolledAwayFromLatestChanged = u108.current.onScrolledAwayFromLatestChanged

            if onScrolledAwayFromLatestChanged == nil then
                return
            end

            local v1 = isScrolledAwayFromLatest(a1.distanceFromEnd, a1.viewportLength)

            if v1 ~= u256.current then
                u256.current = v1
                onScrolledAwayFromLatestChanged(v1)
            end
        end,
        {}
    )
    scrollToLatestRef = a1.scrollToLatestRef
    v10 = {scrollToLatestRef}

    React.useEffect(
        function() -- Line: 331; upvalues: FFlagAppChatScrollToLatest (upval), scrollToLatestRef (val), u226 (val)
            if FFlagAppChatScrollToLatest and scrollToLatestRef ~= nil then
                local function scrollToLatest() -- Line: 335; upvalues: u226 (upval)
                    local current = u226.current

                    if current ~= nil then
                        current.scrollToEnd()
                    end
                end

                scrollToLatestRef.current = scrollToLatest

                return function() -- Line: 342; upvalues: scrollToLatestRef (upval), scrollToLatest (val)
                    if scrollToLatestRef.current == scrollToLatest then
                        scrollToLatestRef.current = nil
                    end
                end
            end

            return nil
        end,
        v10
    )

    v10 = {u242}
    u291 = React.useCallback(
        function()
            -- Line: 349
            -- upvalues: u230 (val), u226 (val), u85 (val), u242 (ref), u141 (val), u108 (val)
            -- upvalues: FFlagAppChatScrollToLatest (upval), u265 (val)
            if u230.current ~= nil then
                u230.current.onScrollTick()
            end

            local current = u226.current

            if current == nil then
                return
            end

            local v1 = current.getScrollState()
            local distanceFromEnd = v1.distanceFromEnd
            u85.current = distanceFromEnd

            if u242 ~= nil then
                u242.onScrolled(distanceFromEnd)
            end

            if distanceFromEnd < 64 and #u141.current.items > 0 then
                u108.current.markAsRead()
            end

            if FFlagAppChatScrollToLatest then
                u265(v1)
            end
        end,
        v10
    )
    u296 = React.useCallback(
        function() -- Line: 373; upvalues: u226 (val), u265 (val)
            local current = u226.current

            if current ~= nil then
                u265(current.getScrollState())
            end
        end,
        {}
    )
    v11 = {u242}
    u302 = React.useCallback(
        function() -- Line: 379; upvalues: u242 (ref), u296 (val)
            if u242 ~= nil then
                u242.onContentLengthChanged()
            end

            u296()
        end,
        v11
    )
    readingMessagesIsEnabled = a1.readingMessagesIsEnabled
    u307 = React.useRef(readingMessagesIsEnabled)
    v12 = {readingMessagesIsEnabled}

    React.useEffect(
        function() -- Line: 388; upvalues: u307 (val), readingMessagesIsEnabled (val), u85 (val), u108 (val)
            local current = u307.current
            u307.current = readingMessagesIsEnabled

            if readingMessagesIsEnabled and not current and u85.current < 64 then
                u108.current.markAsRead()
            end
        end,
        v12
    )

    u317, u318 = React.useState(0)
    v13 = {u242}
    u324 = React.useCallback(
        function(a1)
            -- Line: 397
            -- upvalues: u318 (val), u242 (ref), FFlagAppChatScrollToLatest (upval), u296 (val)
            -- types: a1: userdata
            u318(a1.X)

            if u242 ~= nil then
                u242.onViewportChanged(a1.Y)
            end

            if FFlagAppChatScrollToLatest then
                u296()
            end
        end,
        v13
    )
    v14 = {u242}
    u331 = React.useCallback(
        function(a1) -- Line: 407; upvalues: u242 (ref), u235 (val); types: a1: userdata?
            if a1 ~= nil then
                a1.Selectable = false
            end

            if u242 ~= nil then
                u242.onScrollingFrameChanged(a1)
            end

            u235(a1)
        end,
        v14
    )
    v13 = u176 and (u154 or not v7)
    u342 = true

    if a1.isInitialMessageLoading ~= true then
        u342 = v13
    end

    v15 = React.useRef(nil)

    if v15.current == nil and not u342 then
        Start = if not u154 then
            ViewRecycler.ScrollAlignment.End
        else
            ViewRecycler.ScrollAlignment.Start
        v15.current = Start
    end

    current_2 = v15.current
    u378 = React.useRef(u410.byKey)
    u382 = React.useRef(false)
    u386 = React.useRef(nil)
    v16 = React.useRef(nil)

    if FFlagAppChatMessageListV2FollowIncoming and v16.current ~= u410 then
        v16.current = u410
        current_4 = u226.current
        u386.current = if current_4 == nil then nil else current_4.getScrollState().distanceFromEnd
    end

    v18 = {u410, u342}
    React.useEffect(
        function()
            -- Line: 445
            -- upvalues: u378 (val), u410 (val), u382 (val), u342 (val), u226 (val), ListItems (upval), u386 (val)
            -- upvalues: FFlagAppChatMessageListV2FollowIncoming (upval)
            local current = u378.current
            u378.current = u410.byKey
            local current_2 = u382.current
            u382.current = not u342
            local v1 = u410.items[#u410.items]
            local current_3 = u226.current

            if current_2
                and current_3 ~= nil
                and v1 ~= nil
                and current[ListItems.getKey(v1)] == nil then
                local current_4 = u386.current

                if v1.isIncoming ~= true then
                    current_3.scrollToEnd()
                    return
                end

                if FFlagAppChatMessageListV2FollowIncoming and current_4 ~= nil and current_4 < 33 then
                    current_3.scrollToEnd()
                end
            end
        end,
        v18
    )

    if FFlagAppChatMessageListV2ScrollToStartOnOpen then
        current_2 = useInitialScrollAlignment(u154, u342, u226, u234)
    end

    if FFlagAppChatMessageListV2ScrollParity then
        useDelayedScrollToStart(u154, u342, u226)
    end

    v17, u455 = React.useState(false)
    v18 = React.useCallback(
        function() -- Line: 478; upvalues: u455 (val)
            u455(true)
        end,
        {}
    )
    u467 = useMessageListLayout(if not FFlagAppChatMessageListV2ShowBeforeMeasured then v18 else nil)
    v19 = React.useRef(false)
    current_3 = FFlagAppChatMessageListV2ShowBeforeMeasured

    if not current_3 then
        current_3 = v19.current

        if not current_3 then
            current_3 = v17

            if not current_3 then
                current_3 = u66 == 0
            end
        end
    end

    if not u342 then
        v19.current = current_3
    end

    v21 = {u331, u171, current_2, current_3, items, u467, u302, u291, u324, u145, u242}
    v20 = React.useMemo(
        function()
            -- Line: 492
            -- upvalues: ViewRecycler (upval), u128 (upval), current_2 (ref), items (val), ListItems (upval), u467 (val)
            -- upvalues: MessageRowTypes (upval), u226 (val), FIntAppChatMessageListV2OverscanRows (upval), u171 (val)
            -- upvalues: u145 (val), u291 (val), u242 (ref), FFlagAppChatScrollToLatest (upval), u302 (val), u324 (val)
            -- upvalues: u331 (val), current_3 (val)
            local v1 = table.clone(
                ViewRecycler.ChatPreset.create({startReachedThreshold = u128})
            )
            v1.initialScrollAlignment = current_2 or v1.initialScrollAlignment
            v1.data = {items = items, getItemKey = ListItems.getKey}
            v1.layout = u467
            v1.axis = ViewRecycler.Axis.Y
            v1.itemType = MessageRowTypes.MessageRowType
            v1.pinnedEndItem = MessageRowTypes.EndSpacerItem
            v1.listRef = u226
            v1.overscan = FIntAppChatMessageListV2OverscanRows
            v1.onStartReached = if not u171 then nil else u145
            v1.onScrollOffsetChanged = u291

            if u242 ~= nil then
                v1.onContentLengthChanged = u242.onContentLengthChanged
            end

            if FFlagAppChatScrollToLatest then
                v1.onContentLengthChanged = u302
            end

            v1.onViewportChanged = u324
            v1.scrollingFrameRef = u331
            v1.scrollingFrameProps = {
                Name = "MessageList",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 0,
                Visible = current_3,
            }

            return v1
        end,
        v21
    )
    u655 = a1

    if FFlagAppChatMessageListV2StableRowCallbacks then
        u655 = useStableRowCallbacks(u108, a1.openMomentsDeepLink ~= nil)
    end

    useMemo_5 = React.useMemo
    v22 = {
        conversationId,
        u317,
        current,
        a1.wideMode,
        a1.isDebugEnabled,
        a1.viewProfileOnAvatarPressed,
        a1.inputBoxRef,
        u655.closeKeyboard,
        u655.onDetailsOpened,
        u655.openGameDetailsPage,
        u655.openMomentsDeepLink,
        u655.openViewProfile,
        a1.invalidMessageTypeText,
        a1.messageDefaultNoticeText,
        a1.messageModeratedNoticeText,
        a1.messageHiddenNoticeText,
        a1.unknownUserText,
    }

    return {
        contextValue = useMemo_5(
            function()
                -- Line: 548
                -- upvalues: conversationId (val), u317 (val), a1 (val), current (val), u655 (ref), noop (upval)
                local v1 = {
                    conversationId = conversationId,
                    width = u317,
                    wideMode = a1.wideMode == true,
                    isDebugEnabled = a1.isDebugEnabled == true,
                    lastIncomingChatMessageId = current,
                    viewProfileOnAvatarPressed = a1.viewProfileOnAvatarPressed ~= false,
                    inputBoxRef = a1.inputBoxRef,
                }
                local closeKeyboard = u655.closeKeyboard or noop
                v1.closeKeyboard = closeKeyboard
                local onDetailsOpened = u655.onDetailsOpened or noop
                v1.onDetailsOpened = onDetailsOpened
                local openGameDetailsPage = u655.openGameDetailsPage or noop
                v1.openGameDetailsPage = openGameDetailsPage
                v1.openMomentsDeepLink = u655.openMomentsDeepLink
                local openViewProfile = u655.openViewProfile or noop
                v1.openViewProfile = openViewProfile
                v1.invalidMessageTypeText = a1.invalidMessageTypeText
                v1.messageDefaultNoticeText = a1.messageDefaultNoticeText
                v1.messageModeratedNoticeText = a1.messageModeratedNoticeText
                v1.messageHiddenNoticeText = a1.messageHiddenNoticeText
                v1.unknownUserText = a1.unknownUserText

                return v1
            end,
            v22
        ),
        listProps = v20,
        isLoading = u342,
        isListVisible = current_3,
        showLoadingSkeleton = FFlagAppChatConversationLoadingSkeleton,
    }
end