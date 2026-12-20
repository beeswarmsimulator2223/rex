-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationListWithTopBar
-- Decompile time: 21.27 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactPaginator = require(AppChat.SocialLibraries).RoactPaginator
local searchFilterPredicate = require(AppChat.SocialLibraries).Utils.searchFilterPredicate
local memoize = require(Parent.AppCommonLib).memoize
local withAnalytics = require(AppChat.LegacyAnalytics.withAnalytics)
local withTelemetry = require(AppChat.Telemetry.withTelemetry)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local ChatLanding = script:FindFirstAncestor("ChatLanding")
local ChatLandingTelemetryEvents = require(ChatLanding.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local Display = require(Parent.Display)
local useSignalState = require(Parent.SignalsReact).useSignalState
local Responsive = require(Parent.Responsive)
local useAnimateScrollViewToSelection = require(Parent.AppBlox).useAnimateScrollViewToSelection
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableStickyShortcutBarOnAllPlatforms = SharedFlags.FFlagEnableStickyShortcutBarOnAllPlatforms
local GetShortcutBarStatusStore = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
    nil
else
    require(Parent.AppShortcutBar).GetShortcutBarStatusStore
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatKeepConversationListScrollOnVR = require(AppChat.Flags.FFlagAppChatKeepConversationListScrollOnVR)
local FFlagAppChatUseViewRecyclerConversationList = require(AppChat.Flags.FFlagAppChatUseViewRecyclerConversationList)
local u109 = Roact.PureComponent:extend("ConversationListWithTopBar")
local ConversationList = require(script.Parent.ConversationList)
local SearchLoading = require(script.Parent.SearchLoading)
local SearchNoResults = require(script.Parent.SearchNoResults)
local u125 = false
local u126 = nil

local function getConversationListViewRecycler() -- Line: 50; upvalues: u125 (ref), u126 (ref)
    if u125 then
        return u126
    end

    u125 = true
    local success, err = pcall(function() -- Line: 56
        return require(script.Parent.ConversationListViewRecycler)
    end)

    if success then
        u126 = err
    end

    return u126
end

u109.defaultProps = {
    isDebugEnabled = false,
    topBarHeight = 0,
    entryHeight = 64,
    canAccessParty = false,
    isPartyQuickStartEnabled = false,
    isSearchActive = false,
    itemList = {},
    navigateToSquadLobby = function() -- Line: 70
    end,
    canvasTopPadding = if not FFlagAppIaScrollAway then nil else 0,
}

function u109.getDerivedStateFromProps(a1) -- Line: 79; upvalues: Cryo (val), searchFilterPredicate (val)
    local filterText = a1.filterText
    local itemList = a1.itemList

    if a1.isSearchActive then
        return {filteredItemList = itemList}
    end

    return {
        filteredItemList = Cryo.List.filterMap(
            itemList,
            function(a1) -- Line: 92; upvalues: searchFilterPredicate (upval), filterText (val)
                local title = a1.title

                if searchFilterPredicate(filterText, title) then
                    return a1
                end

                return nil
            end
        ),
    }
end

function u109.init(a1)
    -- Line: 104
    -- upvalues: memoize (val), RoactPaginator (val), FFlagAppChatPerfTracking (val), AppChatPerfTracker (val)
    -- upvalues: Cryo (val), HttpService (val), ChatLandingTelemetryEvents (val)
    function a1.showErrorToast(a1_2) -- Line: 105; upvalues: a1 (val)
        a1.props.navigateToToast({toastProps = {toastContent = {toastTitle = a1_2}}})
    end

    function a1.reportAnalytics(a1_2) -- Line: 115; upvalues: a1 (val)
        if not a1.props.conversationsIsFetching and not a1.props.oldestConversationIsFetched then
            a1_2:userFetchedOlderConversations(a1.props.localUserId)
        end
    end

    a1.loadNext = memoize(function(a1_2)
        -- Line: 122
        -- upvalues: a1 (val), RoactPaginator (upval), FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval)
        return function(a1_3)
            -- Line: 123
            -- upvalues: a1 (upval), RoactPaginator (upval), a1_2 (val), FFlagAppChatPerfTracking (upval)
            -- upvalues: AppChatPerfTracker (upval)
            if a1.props[RoactPaginator.loadNext] then
                a1.reportAnalytics(a1_2)

                if FFlagAppChatPerfTracking then
                    AppChatPerfTracker.start(AppChatPerfTracker.Events.PaginationConversationList)
                end

                a1.props[RoactPaginator.loadNext](a1_3)
            end
        end
    end)
    local filterText = a1.props.filterText and a1.props.filterText:match("%S")
    a1.isFiltered = filterText
    a1.indexOfList = memoize(function(a1, a2) -- Line: 136; upvalues: Cryo (upval)
        local v1 = table.find(
            Cryo.List.map(
                a1,
                function(a1) -- Line: 138
                    return a1.id
                end
            ),
            a2
        )

        if v1 then
            return v1
        end

        return 0
    end)

    function a1.formatParticipantIds(a1) -- Line: 149; upvalues: Cryo (upval), HttpService (upval)
        local v1 = a1 or {}
        local u9 = Cryo.List.filterMap(
            v1,
            function(a1) -- Line: 150
                if not a1.id then
                    return nil
                end

                return (tonumber(a1.id))
            end
        )
        local success, err = pcall(function() -- Line: 157; upvalues: HttpService (upval), u9 (val)
            return HttpService:JSONEncode(u9)
        end)

        if success then
            return err
        end

        return "[]"
    end

    function a1.fireClickEvent(a1_2, a2, a3) -- Line: 163; upvalues: ChatLandingTelemetryEvents (upval), a1 (val)
        local id = a1_2.id
        a2.emit(
            ChatLandingTelemetryEvents.ConversationClicked,
            {
                isFiltered = a1.isFiltered ~= nil,
                conversationListCount = #a1.state.filteredItemList,
                selectedConversationId = id,
                selectedIndex = a1.indexOfList(a1.state.filteredItemList, id),
                hasUnreadMessages = a1_2.hasUnreadMessages,
                selectedConversationModerationType = if not a1_2 then nil else a1_2.moderationType,
                selectedConversationUserPendingStatus = if not a1_2 then nil else a1_2.userPendingStatus,
                participantUserIds = a1.formatParticipantIds(a1_2.participants),
                osaAcknowledgementStatus = a1_2.osaAcknowledgementStatus,
                osaImpressionId = a3,
            }
        )

        a2.emit(
            ChatLandingTelemetryEvents.ConversationClickedIndexStat,
            {statValue = a1.indexOfList(a1.state.filteredItemList, id) or 0}
        )
    end

    a1.fireConversationImpressionEvent = memoize(function(a1_2)
        -- Line: 182
        -- upvalues: ChatLandingTelemetryEvents (upval), a1 (val)
        return function(a1_3) -- Line: 183; upvalues: a1_2 (val), ChatLandingTelemetryEvents (upval), a1 (upval)
            local id = a1_3.id
            a1_2.emit(
                ChatLandingTelemetryEvents.ConversationCellRendered,
                {
                    isFiltered = a1.isFiltered ~= nil,
                    conversationListCount = #a1.state.filteredItemList,
                    selectedConversationId = id,
                    selectedIndex = a1.indexOfList(a1.state.filteredItemList, id),
                    hasUnreadMessages = a1_3.hasUnreadMessages,
                    selectedConversationModerationType = a1_3.moderationType,
                    selectedConversationUserPendingStatus = a1_3.userPendingStatus,
                    participantUserIds = a1.formatParticipantIds(a1_3.participants),
                    osaAcknowledgementStatus = a1_3.osaAcknowledgementStatus,
                }
            )

            a1_2.emit(
                ChatLandingTelemetryEvents.ConversationCellRenderedIndexStat,
                {
                    statValue = a1.indexOfList(a1.state.filteredItemList, id) or 0,
                }
            )
        end
    end)

    function a1.onActivated(a1_2)
        -- Line: 203
        -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval), a1 (val)
        if FFlagAppChatPerfTracking then
            AppChatPerfTracker.start(
                AppChatPerfTracker.Events.ChatConversationTTI,
                {conversationId = tostring(a1_2.id)}
            )
        end

        a1.props.navigateToConversation(a1_2.id)
    end
end

function u109.render(a1)
    -- Line: 213
    -- upvalues: withAnalytics (val), withTelemetry (val), ChatLandingTelemetryLayer (val)
    -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatforms (val), PartyPageCarouselExperimentation (val)
    -- upvalues: FFlagAppChatConsoleFocusFixes (val), FFlagAppIaScrollAway (val)
    -- upvalues: FFlagAppChatUseViewRecyclerConversationList (val), ConversationList (val), u125 (ref), u126 (ref)
    -- upvalues: Roact (val), SearchLoading (val), SearchNoResults (val)
    return withAnalytics(function(a1_2)
        -- Line: 214
        -- upvalues: withTelemetry (upval), ChatLandingTelemetryLayer (upval), a1 (val)
        -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatforms (upval), PartyPageCarouselExperimentation (upval)
        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), FFlagAppIaScrollAway (upval)
        -- upvalues: FFlagAppChatUseViewRecyclerConversationList (upval), ConversationList (upval), u125 (upval)
        -- upvalues: u126 (upval), Roact (upval), SearchLoading (upval), SearchNoResults (upval)
        return withTelemetry(ChatLandingTelemetryLayer.Context)(function(a1_3)
            -- Line: 215
            -- upvalues: a1 (upval), FFlagEnableStickyShortcutBarOnAllPlatforms (upval), a1_2 (val)
            -- upvalues: PartyPageCarouselExperimentation (upval), FFlagAppChatConsoleFocusFixes (upval)
            -- upvalues: FFlagAppIaScrollAway (upval), FFlagAppChatUseViewRecyclerConversationList (upval)
            -- upvalues: ConversationList (upval), u125 (upval), u126 (upval), Roact (upval), SearchLoading (upval)
            -- upvalues: SearchNoResults (upval)
            local filterText = a1.props.filterText and a1.props.filterText:match("%S")
            local isShortcutBarVisible = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
                false
            else
                a1.props.isShortcutBarVisible
            local v1 = {Size = UDim2.fromScale(1, 1)}
            local filteredItemList = filterText and a1.state.filteredItemList
                or a1.props.itemList
            v1.itemList = filteredItemList
            v1.loadNext = a1.loadNext(a1_2)
            v1.isDebugEnabled = a1.props.isDebugEnabled
            v1.isWideMode = a1.props.isWideMode
            v1.filterText = a1.props.filterText
            v1.onActivated = a1.onActivated
            v1.entryHeight = a1.props.entryHeight
            v1.navigateToSquadLobby = a1.props.navigateToSquadLobby
            v1.isInExperience = a1.props.isInExperience
            v1.localUserId = a1.props.localUserId
            v1.navigateToConversationFromUserId = if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                nil
            else
                a1.props.navigateToConversationFromUserId
            v1.navigateToQuickStartSquadInviteFriends = if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
                nil
            else
                a1.props.navigateToQuickStartSquadInviteFriends
            v1.shouldShowPhoneVerificationUpsell = a1.props.shouldShowPhoneVerificationUpsell
            v1.shouldShowUnfilteredAccessFtux = a1.props.shouldShowUnfilteredAccessFtux
            v1.shouldShowPartyUpsellFtux = a1.props.shouldShowPartyUpsellFtux
            v1.dismissUnfilteredThreadsFtux = a1.props.dismissUnfilteredThreadsFtux
            v1.showGroupsLink = a1.props.showGroupsLink
            v1.listRef = if not FFlagAppChatConsoleFocusFixes then nil else a1.props.listRef
            v1.canvasTopPadding = if not FFlagAppIaScrollAway then nil else a1.props.canvasTopPadding
            v1.pageBackgroundTransparency = a1.props.pageBackgroundTransparency
            v1.canvasBottomPadding = if not FFlagAppChatConsoleFocusFixes
                or a1.props.isInExperience then
                nil
            else
                if not (if not FFlagEnableStickyShortcutBarOnAllPlatforms then
                    true
                else
                    not isShortcutBarVisible) then
                    nil
                else
                    a1.props.deviceSafePadding.bottom
            v1.scrollEnabled = if not FFlagAppChatConsoleFocusFixes then
                nil
            else
                a1.props.scrollEnabled
            v1.fireConversationImpressionEvent = a1.fireConversationImpressionEvent(a1_3)
            v1.isPartyQuickStartEnabled = a1.props.isPartyQuickStartEnabled
            v1.fireConversationClickedEvent = a1.fireClickEvent
            v1.canAccessParty = a1.props.canAccessParty

            if FFlagAppChatUseViewRecyclerConversationList then
                v1.isLoadingNext = a1.props.conversationsIsFetching
                v1.isLoadingPrevious = a1.props.conversationsIsFetching
                v1.oldestConversationIsFetched = a1.props.oldestConversationIsFetched
            end

            local v2 = ConversationList

            if FFlagAppChatUseViewRecyclerConversationList then
                if not u125 then
                    u125 = true
                    local success, err = pcall(function() -- Line: 56
                        return require(script.Parent.ConversationListViewRecycler)
                    end)

                    if success then
                        u126 = err
                    end
                end

                v2 = u126 or ConversationList
            end

            local v3 = Roact.createElement(v2, v1)

            if not a1.props.isSearchActive or not a1.props.isSearchAwaitingResults then
                if a1.props.isSearchActive
                    and not a1.props.isSearchAwaitingResults
                    and #a1.props.itemList == 0
                    and a1.props.oldestConversationIsFetched then
                    v3 = Roact.createElement(
                        SearchNoResults,
                        {topPadding = a1.props.canvasTopPadding}
                    )
                end
            elseif #a1.props.itemList == 0 then
                v3 = Roact.createElement(
                    SearchLoading,
                    {
                        entryHeight = a1.props.entryHeight,
                        topPadding = a1.props.canvasTopPadding,
                    }
                )
            elseif a1.props.isSearchActive
                and not a1.props.isSearchAwaitingResults
                and #a1.props.itemList == 0
                and a1.props.oldestConversationIsFetched then
                v3 = Roact.createElement(
                    SearchNoResults,
                    {topPadding = a1.props.canvasTopPadding}
                )
            end

            local createElement_3 = Roact.createElement
            local v4 = {BackgroundTransparency = 1}
            local v5 = if not FFlagAppChatConsoleFocusFixes or a1.props.isInExperience then
                UDim2.new(1, 0, 1, 0)
            else
                if not (if not FFlagEnableStickyShortcutBarOnAllPlatforms then
                    true
                else
                    not isShortcutBarVisible) then
                    UDim2.new(1, 0, 1, 0)
                else
                    UDim2.new(1, 0, 1, a1.props.deviceSafePadding.bottom)
            v4.Size = v5

            return createElement_3(
                "Frame",
                v4,
                {conversationList = v3}
            )
        end)
    end)
end

function u109.didMount(a1) -- Line: 306
    a1.isMounted = true
end

function u109.didUpdate(a1, a2) -- Line: 310; upvalues: FFlagAppChatPerfTracking (val), AppChatPerfTracker (val)
    if FFlagAppChatPerfTracking then
        local v1 = #a1.props.itemList

        if #a2.itemList < v1 then
            AppChatPerfTracker.finish(AppChatPerfTracker.Events.PaginationConversationList)
        end
    end
end

function u109.willUnmount(a1) -- Line: 316
    a1.isMounted = false
end

if FFlagAppChatConsoleFocusFixes then
    return function(a1)
        -- Line: 320
        -- upvalues: useSignalState (val), Display (val), React (val), Responsive (val)
        -- upvalues: FFlagAppChatKeepConversationListScrollOnVR (val), useAnimateScrollViewToSelection (val)
        -- upvalues: FFlagEnableStickyShortcutBarOnAllPlatforms (val), GetShortcutBarStatusStore (val), u109 (val)
        local v1 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
        local v2, u11 = React.useState(nil)
        local u15 = React.useRef(nil)
        local v3 = Responsive.useLastInput() == Responsive.Input.Directional
        local v4 = if not FFlagAppChatKeepConversationListScrollOnVR then
            false
        else
            Responsive.useIsSpatial()

        React.useLayoutEffect(function() -- Line: 330; upvalues: u15 (val), u11 (val)
            u11(u15.current and u15.current._listRef._scrollRef.getNativeScrollRef() and u15.current._listRef._scrollRef.getNativeScrollRef()._nativeRef)
        end)

        useAnimateScrollViewToSelection(v2, 0.2)

        local v5 = if not FFlagEnableStickyShortcutBarOnAllPlatforms then
            false
        else
            useSignalState(GetShortcutBarStatusStore(false).getShortcutBarVisible)
        local v6 = table.clone(a1)
        v6.deviceSafePadding = v1
        v6.listRef = u15
        local v7 = not v3

        if not v7 then
            v7 = true

            if v2 ~= nil then
                v7 = v2.current == nil
            end
        end

        v6.scrollEnabled = v7

        if v4 then
            v6.scrollEnabled = true
        end

        v6.isShortcutBarVisible = if not FFlagEnableStickyShortcutBarOnAllPlatforms then nil else v5

        return React.createElement(u109, v6)
    end
end

return u109