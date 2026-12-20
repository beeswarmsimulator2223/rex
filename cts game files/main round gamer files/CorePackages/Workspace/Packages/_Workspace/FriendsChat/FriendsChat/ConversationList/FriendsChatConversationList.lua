-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.FriendsChatConversationList
-- Decompile time: 112.60 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Promise = require(Parent.Promise)
local useLocalization = Localization.Hooks.useLocalization
local AppChat = require(Parent.AppChat)
local useConversationSearch = require(Parent.AppChat.useConversationSearch)
local ChatPlacementContext = require(Parent.AppChat.ChatPlacementContext)
local ConversationListTrailingItems = require(Parent.AppChat.ConversationListTrailingItems)
local searchIntroducedConversationIds = require(Parent.AppChat.searchIntroducedConversationIds)
local FFlagFriendsChatServerSideConversationSearch = require(FriendsChat.Flags.FFlagFriendsChatServerSideConversationSearch)
local FFlagFriendsChatUseViewRecyclerConversationList = require(FriendsChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local FFlagFriendsChatConversationListFocusNav = require(Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav
local FFlagExpChatTabShortcutNav = require(Parent.SharedFlags).FFlagExpChatTabShortcutNav
local BidirectionalFlatList = (require(Parent.VirtualizedList)).BidirectionalFlatList
local useChatPlatform = require(Parent.ExpChatIntegration.useChatPlatform)
local useChatInputBarSettings = require(Parent.ExpChatIntegration.useChatInputBarSettings)
local useInterpolatedClientSettings = require(Parent.ExpChatIntegration.useInterpolatedClientSettings)
local useChatWindowSettings = require(Parent.ExpChatIntegration.useChatWindowSettings)
local ExpChatConversationListAdapter = require(script.Parent.ExpChatConversationListAdapter)
local useFocusConversationList = require(script.Parent.useFocusConversationList)
local getConversationRowHeight = require(script.Parent.getConversationRowHeight)
local resolveListState = require(script.Parent.resolveListState)
local useConversationListPagination = require(script.Parent.useConversationListPagination)
local useChatWindowReport = require(script.Parent.Parent.Utils.useChatWindowReport)
local LayoutConstants = require(FriendsChat.LayoutConstants)
local useChatSearchSession = require(Parent.AppChat.useChatSearchSession)
local useChatSearchResultsTelemetry = require(Parent.AppChat.useChatSearchResultsTelemetry)
local FFlagAppChatSearchSessionTelemetry = require(Parent.AppChat.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatSearchSendPlacement = require(Parent.AppChat.FFlagAppChatSearchSendPlacement)
local useFriendsChatLandingTelemetry = require(script.Parent.Parent.Telemetry.ChatLanding.useFriendsChatLandingTelemetry)
local getLandingEmptyStateType = require(script.Parent.Parent.Telemetry.ChatLanding.getLandingEmptyStateType)
local useSuggestedUsersImpressionTelemetry = require(script.Parent.Parent.Telemetry.ChatLanding.useSuggestedUsersImpressionTelemetry)
local useSuggestedUserItems = require(script.Parent.SuggestedUsers.useSuggestedUserItems)
local renderSuggestedUser = require(script.Parent.SuggestedUsers.renderSuggestedUser)
local shouldHideSearchBar = require(script.Parent.shouldHideSearchBar)
local useIsUnderFriendCountThreshold = require(script.Parent.SuggestedUsers.useIsUnderFriendCountThreshold)
local FFlagFriendsChatSuggestedUsers = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsers)
local FFlagFriendsChatSuggestedUsersImpressionTelemetry = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersImpressionTelemetry)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local useTokens = Foundation.Hooks.useTokens
local ConversationListViewRecycler = AppChat.Components.ChatLanding.ConversationListViewRecycler
local ConversationRow = AppChat.Components.ChatLanding.ConversationRow
local getConversationTitle = ExpChatConversationListAdapter.getConversationTitle
local useConversationList = AppChat.Hooks.useConversationList
local u219 = game:DefineFastInt("FriendsChatConversationListAutoscrollToTopThreshold", 33)
local u225 = game:DefineFastInt("FriendsChatConversationListInitialNumToRender", 8)
local u231 = game:DefineFastInt("FriendsChatConversationListPaginationThresholdRows", 10)
local v1 = game:DefineFastInt("FriendsChatConversationListScrollbarIdleHideMs", 1500)
local u243 = game:DefineFastInt("FriendsChatConversationListScrollbarThickness", 8)
local u249 = game:DefineFastInt("FriendsChatConversationListWindowSize", 2)
local FFlagFriendsChatScaleConversationRowHeight = require(FriendsChat.Flags.FFlagFriendsChatScaleConversationRowHeight)
local FFlagFriendsChatLandingTelemetryFields = require(FriendsChat.Flags.FFlagFriendsChatLandingTelemetryFields)
local u258 = not FFlagFriendsChatUseViewRecyclerConversationList
local u259 = v1 / 1000
local u260 = {dampingRatio = 1, frequency = 2, restingVelocityLimit = 0.1, restingPositionLimit = 0.1}
local u261 = {
    NoFriends = "Feature.Chat.Text.NoFriends",
    SearchPlaceholder = "CommonUI.Controls.Action.Search",
    Loading = "Feature.Chat.Label.Loading",
    NoChatFound = "Feature.Chat.Label.NoChatFound",
    SomethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
}

local function getColorStyle(a1, a2) -- Line: 126
    return {Color3 = a1, Transparency = a2}
end

local function getTransparencyOrBindingValue(a1, a2) -- Line: 133; upvalues: ReactIs (val); types: a1: number
    if ReactIs.isBinding(a2) then
        return a2:map(function(a1_2) -- Line: 135; upvalues: a1 (val); types: a1_2: number
            return a1 + a1_2 * (1 - a1)
        end)
    end

    return a2
end

local function getTextTransparency(a1, a2) -- Line: 143; upvalues: ReactIs (val); types: a2: number
    if ReactIs.isBinding(a1) then
        return a1:map(function(a1) -- Line: 145; upvalues: a2 (val); types: a1: number
            return a2 + a1 * (1 - a2)
        end)
    end

    return a2
end

local function mergeTransparency(a1, a2)
    -- Line: 153
    -- upvalues: ReactIs (val), React (val)
    -- types: a1: number, a2: table
    local v1 = {}
    local u36 = a1

    for i, j in a2 do
        if not ReactIs.isBinding(j) then
            u36 = u36 + (j or 0) * (1 - u36)
        else
            table.insert(v1, j)
        end
    end

    if #v1 == 0 then
        return u36
    end

    return ((React.joinBindings(v1)):map(function(a1) -- Line: 169; upvalues: u36 (ref)
        local v1 = u36

        for i, j in a1 do
            v1 = v1 + j * (1 - v1)
        end

        return v1
    end))
end

local function normalizeSearchText(a1) -- Line: 178; types: a1: string?
    return string.lower(a1 or "")
end

local function containsSearchText(a1, a2) -- Line: 182; types: a1: string?, a2: string
    if a2 == "" then
        return true
    end

    return string.find(string.lower(a1 or ""), a2, 1, true) ~= nil
end

return React.memo(function(a1)
    -- Line: 189
    -- upvalues: useTokens (val), FFlagFriendsChatScaleConversationRowHeight (val), useTextSizeOffset (val)
    -- upvalues: useChatPlatform (val), useChatWindowSettings (val), React (val), useLocalization (val), u261 (val)
    -- upvalues: useInterpolatedClientSettings (val), ReactIs (val), mergeTransparency (val)
    -- upvalues: getConversationRowHeight (val), useChatInputBarSettings (val), LayoutConstants (val)
    -- upvalues: FFlagExpChatTabShortcutNav (val), Foundation (val), useConversationList (val)
    -- upvalues: useConversationListPagination (val), FFlagFriendsChatServerSideConversationSearch (val)
    -- upvalues: getConversationTitle (val), useConversationSearch (val), FFlagAppChatSearchSendPlacement (val)
    -- upvalues: ChatPlacementContext (val), FFlagAppChatSearchSessionTelemetry (val)
    -- upvalues: useChatSearchResultsTelemetry (val), resolveListState (val)
    -- upvalues: FFlagFriendsChatLandingTelemetryFields (val), getLandingEmptyStateType (val)
    -- upvalues: useChatSearchSession (val), useFriendsChatLandingTelemetry (val), FFlagFriendsChatSuggestedUsers (val)
    -- upvalues: useSuggestedUserItems (val), ConversationListTrailingItems (val)
    -- upvalues: FFlagFriendsChatSuggestedUsersImpressionTelemetry (val), useSuggestedUsersImpressionTelemetry (val)
    -- upvalues: useIsUnderFriendCountThreshold (val), shouldHideSearchBar (val), searchIntroducedConversationIds (val)
    -- upvalues: renderSuggestedUser (val), useChatWindowReport (val), u258 (val), ReactOtter (val), u259 (val)
    -- upvalues: u260 (val), FFlagFriendsChatConversationListFocusNav (val), useFocusConversationList (val)
    -- upvalues: ConversationRow (val), Promise (val), FFlagFriendsChatUseViewRecyclerConversationList (val)
    -- upvalues: ConversationListViewRecycler (val), u243 (val), BidirectionalFlatList (val), u249 (val), u225 (val)
    -- upvalues: u231 (val), u219 (val), View (val), Icon (val), IconName (val), IconSize (val), normalizeFontFace (val)
    -- upvalues: Text (val), IconButton (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local u636, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = useTokens()
    local v10 = nil

    if FFlagFriendsChatScaleConversationRowHeight then
        v10 = useTextSizeOffset()
    end

    local getTransparencyStore = useChatPlatform().getTransparencyStore
    local u12 = useChatWindowSettings()
    local v11 = {u12}
    local v12 = React.useMemo(
        function() -- Line: 197; upvalues: u12 (val)
            return {
                BackgroundColor3 = u12.ChatWindowBackgroundColor3,
                BackgroundTransparency = u12.ChatWindowBackgroundTransparency,
            }
        end,
        v11
    )
    local v13 = a1.chatWindowSettings or v12
    v11 = useLocalization(u261)
    local v14 = useInterpolatedClientSettings(v13)
    local BackgroundTransparency = v14.BackgroundTransparency
    local BackgroundColor3 = v14.BackgroundColor3 or v13.BackgroundColor3
    local transparencyValue = a1.transparencyValue or u12.ChatWindowBackgroundTransparency

    if a1.transparencyValue == nil then
        v1 = 0
    elseif not ReactIs.isBinding(transparencyValue) then
        v1 = transparencyValue
    else
        local u43 = 0
        v1 = transparencyValue:map(function(a1) -- Line: 135; upvalues: u43 (val); types: a1: number
            return u43 + a1 * (1 - u43)
        end)
    end

    local textTransparency = a1.textTransparency or React.createBinding(0)
    local v15 = mergeTransparency(
        v9.Color.Content.Default.Transparency,
        {textTransparency, v1}
    )
    local v16 = mergeTransparency(
        v9.Color.Content.Emphasis.Transparency,
        {textTransparency, v1}
    )
    local v17 = mergeTransparency(
        v9.Color.Stroke.Default.Transparency,
        {v1}
    )
    local Size_1200 = v9.Size.Size_1200
    local u101 = getConversationRowHeight(v9.Size.Size_1400, v10 or 0, FFlagFriendsChatScaleConversationRowHeight)
    local v18 = useChatInputBarSettings()
    local SpatialPanelTextSize = if not a1.isSpatialUIEnabled then
        if not v18 then v9.Typography.CaptionMedium.FontSize else v18.TextSize
    else
        if not v18 then
            if not v18 then v9.Typography.CaptionMedium.FontSize else v18.TextSize
        else
            if not v18.SpatialPanelTextSize then
                if not v18 then v9.Typography.CaptionMedium.FontSize else v18.TextSize
            else
                v18.SpatialPanelTextSize
    local FontSize = SpatialPanelTextSize or v9.Typography.CaptionMedium.FontSize
    local v19 = LayoutConstants.InputBarTopPadding + LayoutConstants.InputBarBottomPadding
        + LayoutConstants.InputBarTextVerticalPadding
        + FontSize
    local u133, u134 = React.useState("")
    local v20 = nil

    if FFlagExpChatTabShortcutNav then
        v20 = Foundation.Hooks.useCursor(Foundation.Enums.CursorType.RoundedRect)
    end

    local u149 = React.useRef(nil)
    local v21 = useConversationList(a1.visible ~= false)
    local v22 = useConversationListPagination(v2, v21.listStatus)
    local listStatus = v21.listStatus
    local items = v21.items
    local v23 = {items, u133}
    local v24 = React.useMemo(
        function()
            -- Line: 248
            -- upvalues: FFlagFriendsChatServerSideConversationSearch (upval), items (val), u133 (val)
            -- upvalues: getConversationTitle (upval)
            local previewContent, title

            if FFlagFriendsChatServerSideConversationSearch then
                return items
            end

            local v1 = string.lower(u133 or "")
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in items, v3, v4 do
                title = getConversationTitle(j) or j.title or j.titleForViewer
                previewContent = j.previewContent

                if if v1 ~= "" then
                    string.find(string.lower(title or ""), v1, 1, true) ~= nil
                else
                    true then
                    table.insert(v2, j)
                elseif if v1 ~= "" then
                    string.find(string.lower(previewContent or ""), v1, 1, true) ~= nil
                else
                    true then
                    table.insert(v2, j)
                end
            end

            return v2
        end,
        v23
    )
    local v25 = nil

    if FFlagFriendsChatServerSideConversationSearch then
        v23 = useConversationSearch(u133, v2, if not FFlagAppChatSearchSendPlacement then nil else ChatPlacementContext.Enum.InExperienceFriendsTab)
        v25 = v23

        if FFlagAppChatSearchSessionTelemetry then
            useChatSearchResultsTelemetry(v23)
        end
    end

    v23 = if v25 == nil then nil else if not v25.isActive then nil else v25
    local v26 = {
        items = if not FFlagFriendsChatServerSideConversationSearch then v24 else items,
        totalCount = #items,
        isFetching = listStatus.isFetchingConversations == true,
        hasError = listStatus.error ~= nil,
        hasFetchedInitialPage = listStatus.hasFetchedInitialPage == true,
        isFetchingNextPage = listStatus.isFetchingNextPage == true,
    }
    local v27 = true

    if listStatus.oldestConversationIsFetched ~= true then
        v27 = listStatus.isExhausted == true
    end

    v26.oldestConversationIsFetched = v27
    v26.loadNext = v22.loadNext
    local u278 = resolveListState(v26, v23)
    local items_3 = u278.items
    local shouldOfferRetry = u278.shouldOfferRetry
    local v28 = u133 ~= ""
    local v29 = if not FFlagFriendsChatServerSideConversationSearch then v28 else v23 ~= nil

    if FFlagAppChatSearchSessionTelemetry then
        useChatSearchSession(v29 and a1.visible ~= false, FFlagFriendsChatServerSideConversationSearch)
    end

    local u362 = useFriendsChatLandingTelemetry({
        conversations = items,
        displayedConversations = items_3,
        isFiltered = v29,
        emptyStateType = if not FFlagFriendsChatLandingTelemetryFields then nil else getLandingEmptyStateType(u278, v28),
    })
    local v30 = {
        searchPlaceholder = v11.SearchPlaceholder,
        loadingConversations = v11.Loading,
        loadConversationsError = v11.SomethingWentWrong,
        noLoadedConversationsFound = v11.NoChatFound,
        noFriends = v11.NoFriends,
    }
    local loadingConversations = if not u278.isInitialLoading then
        if not u278.shouldShowBlockingError then
            if not u278.shouldShowEmptyState then
                nil
            else
                if not u278.hasNoFriends then
                    v30.noLoadedConversationsFound
                else
                    if not FFlagFriendsChatSuggestedUsers then v30.noFriends else nil
        else
            v30.loadConversationsError
    else
        v30.loadingConversations
    local v31 = nil
    local hasNewFriend = nil
    local u448 = nil

    if FFlagFriendsChatSuggestedUsers then
        v3 = useSuggestedUserItems({
            isSearchActive = v29,
            hasFetchedAllConversations = u278.oldestConversationIsFetched == true,
        })
        local items_2 = v3.items
        hasNewFriend = v3.hasNewFriend
        v4 = {items_2, loadingConversations, shouldOfferRetry}
        v31 = React.useMemo(
            function()
                -- Line: 353
                -- upvalues: items_2 (val), shouldOfferRetry (val), loadingConversations (val)
                -- upvalues: ConversationListTrailingItems (upval)
                if #items_2 ~= 0 and not shouldOfferRetry then
                    if loadingConversations == nil then
                        return items_2
                    end

                    local v1 = {
                        ConversationListTrailingItems.statusText("listStatus", loadingConversations),
                    }
                    table.move(items_2, 1, #items_2, 2, v1)

                    return v1
                end

                return nil
            end,
            v4
        )

        if FFlagFriendsChatSuggestedUsersImpressionTelemetry then
            u448 = useSuggestedUsersImpressionTelemetry(v31)
        end
    end

    v3 = false

    if v31 ~= nil then
        v3 = loadingConversations ~= nil
    end

    local v32 = nil
    local u462 = nil

    if FFlagFriendsChatSuggestedUsers then
        local v33
        v33, v4 = React.useState(false)
        u462 = v4
        v32 = shouldHideSearchBar({
            isUnderFriendCountThreshold = useIsUnderFriendCountThreshold(),
            hasSearchText = v28,
            isSearchBoxFocused = v33,
        })
    end

    local useCallback = React.useCallback
    local v34 = {a1.onConversationActivated}
    local u488 = useCallback(
        function(a1_2)
            -- Line: 383
            -- upvalues: a1 (val), FFlagFriendsChatServerSideConversationSearch (upval)
            -- upvalues: searchIntroducedConversationIds (upval)
            if a1.onConversationActivated ~= nil and a1_2 ~= nil and a1_2.id ~= nil then
                if FFlagFriendsChatServerSideConversationSearch then
                    searchIntroducedConversationIds.remove(a1_2.id)
                end

                a1.onConversationActivated(a1_2.id)
            end
        end,
        v34
    )
    v4 = nil

    if FFlagFriendsChatSuggestedUsers then
        local useCallback_2 = React.useCallback
        v5 = {a1.onConversationActivated, u448}
        v4 = useCallback_2(
            function(a1_2) -- Line: 398; upvalues: renderSuggestedUser (upval), a1 (val), u448 (ref)
                return renderSuggestedUser(a1_2, a1.onConversationActivated, u448)
            end,
            v5
        )
    end

    v34 = useChatWindowReport(a1.onAbsoluteSizeChanged)
    local v35 = useChatWindowReport(a1.onAbsolutePositionChanged)
    local useCallback_3 = React.useCallback
    local v36 = {getTransparencyStore, u362.fireSearchActivatedEvent, u462}
    v5 = useCallback_3(
        function() -- Line: 406; upvalues: u462 (ref), u362 (val), getTransparencyStore (val)
            if u462 then
                u462(true)
            end

            u362.fireSearchActivatedEvent()
            getTransparencyStore(false).setTextboxFocus()
        end,
        v36
    )
    local v37 = {getTransparencyStore, u462}
    local v38 = React.useCallback(
        function() -- Line: 414; upvalues: u462 (ref), getTransparencyStore (val)
            if u462 then
                u462(false)
            end

            getTransparencyStore(false).clearTextboxFocus()
        end,
        v37
    )
    local v39 = {getTransparencyStore}

    React.useEffect(
        function() -- Line: 421; upvalues: getTransparencyStore (val)
            return function() -- Line: 422; upvalues: getTransparencyStore (upval)
                getTransparencyStore(false).clearTextboxFocus()
            end
        end,
        v39
    )

    v36 = nil
    local u591 = nil

    if u258 then
        local v40
        local u576 = React.useRef(nil)
        v6, v40 = ReactOtter.useAnimatedBinding(1)
        v36 = v6
        local u584 = v40
        v7 = {u584}
        u591 = React.useCallback(
            function() -- Line: 437; upvalues: u576 (val), u584 (ref), ReactOtter (upval), u259 (upval), u260 (upval)
                if u576.current ~= nil then
                    pcall(task.cancel, u576.current)

                    u576.current = nil
                end

                u584(ReactOtter.instant(0))

                u576.current = task.delay(
                    u259,
                    function() -- Line: 445; upvalues: u576 (upval), u584 (upval), ReactOtter (upval), u260 (upval)
                        u576.current = nil
                        u584((ReactOtter.spring(1, u260)))
                    end
                )
            end,
            v7
        )

        React.useEffect(
            function() -- Line: 452; upvalues: u576 (val)
                return function() -- Line: 453; upvalues: u576 (upval)
                    if u576.current ~= nil then
                        pcall(task.cancel, u576.current)

                        u576.current = nil
                    end
                end
            end,
            {}
        )
    end

    v6 = {getTransparencyStore, if not u258 then nil else u591}
    v39 = React.useCallback(
        function(a1) -- Line: 463; upvalues: u258 (upval), u591 (ref), getTransparencyStore (val)
            if u258 then
                u591()
            end

            getTransparencyStore(false).resetAllTransparency()
        end,
        v6
    )
    local u628 = nil

    if FFlagFriendsChatConversationListFocusNav and items_3[1] ~= nil then
        u628 = tostring(items_3[1].id)
    end

    v6, u636, v7 = useFocusConversationList(getTransparencyStore, u628)
    local useCallback_7 = React.useCallback
    local v41 = {
        u101,
        u362.fireConversationClickedEvent,
        u362.fireConversationImpressionEvent,
        u488,
        a1.localUserId,
        u628,
        u636,
    }
    local v42 = useCallback_7(
        function(a1_2)
            -- Line: 491
            -- upvalues: React (upval), ConversationRow (upval), u101 (val), u488 (val), u362 (val), a1 (val)
            -- upvalues: FFlagFriendsChatConversationListFocusNav (upval), u628 (ref), u636 (val)
            local v1 = tostring(a1_2.item.id)
            local createElement = React.createElement
            local v2 = ConversationRow
            local v3 = {
                isWideMode = false,
                showBackground = false,
                conversationId = v1,
                entryHeight = u101,
                onActivated = u488,
                fireClickEvent = u362.fireConversationClickedEvent,
                fireImpressionEvent = u362.fireConversationImpressionEvent,
                localUserId = a1.localUserId,
            }
            v3.ref = if not FFlagFriendsChatConversationListFocusNav then
                nil
            else
                if v1 ~= u628 then nil else u636

            return createElement(v2, v3)
        end,
        v41
    )
    local v43 = {u101}
    local v44 = React.useCallback(
        function(a1, a2) -- Line: 520; upvalues: u101 (val); types: a1: table?, a2: number
            return {length = u101, offset = u101 * (a2 - 1), index = a2}
        end,
        v43
    )
    local useCallback_9 = React.useCallback
    local v45 = {u278.loadNext}
    local u709 = useCallback_9(
        function() -- Line: 528; upvalues: u278 (val)
            u278.loadNext()
        end,
        v45
    )
    local v46 = {u709}
    v43 = React.useCallback(
        function(a1, a2) -- Line: 532; upvalues: u149 (val), u709 (val); types: a1: number, a2: number
            local current = u149.current

            if current ~= nil and a2 <= current.AbsoluteSize.Y then
                u709()
            end
        end,
        v46
    )
    local v47 = {u709}
    v45 = React.useCallback(
        function() -- Line: 539; upvalues: u709 (val), Promise (upval)
            u709()
            return Promise.resolve()
        end,
        v47
    )
    v46 = React.useCallback(
        function(a1) -- Line: 544; upvalues: u134 (val); types: a1: userdata
            u134(a1.Text)
        end,
        {}
    )
    v47 = React.useCallback(
        function() -- Line: 548; upvalues: u134 (val)
            u134("")
        end,
        {}
    )
    local isLoadingNextPage = u278.isLoadingNextPage
    local oldestConversationIsFetched = u278.oldestConversationIsFetched
    local listKey = nil

    if FFlagFriendsChatServerSideConversationSearch then
        listKey = u278.listKey
    end

    local v48 = if not FFlagFriendsChatUseViewRecyclerConversationList then
        React.createElement(
            BidirectionalFlatList,
            {
                enableAutoscrollToTop = true,
                key = listKey,
                data = items_3,
                renderItem = v42,
                getItemLayout = v44,
                keyExtractor = function(a1) -- Line: 597
                    return (tostring(a1.id))
                end,
                compareItemData = function(a1, a2) -- Line: 600
                    return a1.id == a2.id
                end,
                style = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Selectable = false,
                    ScrollBarImageTransparency = if not u258 then nil else v36,
                    ScrollBarThickness = u243,
                },
                contentContainerStyle = {BackgroundTransparency = 1, BorderSizePixel = 0},
                windowSize = u249,
                initialNumToRender = u225,
                onScroll = v39,
                onContentSizeChange = v43,
                onEndReached = v45,
                onEndReachedThreshold = u101 * u231,
                AutomaticCanvasSize = Enum.AutomaticSize.XY,
                CanvasSize = UDim2.fromScale(0, 0),
                autoscrollToTopThreshold = u219,
            }
        )
    else
        React.createElement(
            ConversationListViewRecycler,
            {
                isWideMode = false,
                showScrollbarOnScroll = true,
                showHeaderEntries = false,
                shouldLogHeaderEntryExposures = false,
                shouldLogPerfExposure = false,
                key = listKey,
                Size = UDim2.fromScale(1, 1),
                entryHeight = u101,
                itemList = items_3,
                loadNext = u709,
                isLoadingNext = isLoadingNextPage,
                oldestConversationIsFetched = oldestConversationIsFetched,
                scrollbarThickness = u243,
                onScrollUpdate = v39,
                rowProps = {showBackground = false, localUserId = a1.localUserId},
                localUserId = a1.localUserId,
                handleRef = v7,
                onActivated = u488,
                fireConversationClickedEvent = u362.fireConversationClickedEvent,
                fireConversationImpressionEvent = u362.fireConversationImpressionEvent,
                trailingItems = v31,
                renderSuggestedUser = v4,
                holdScrollPositionOnChange = hasNewFriend,
            }
        )
    local createElement_3 = React.createElement
    local v49 = {Name = "chatWindow", Active = true, BackgroundColor3 = BackgroundColor3}
    v49.BackgroundTransparency = if not ReactIs.isBinding(transparencyValue) then
        transparencyValue
    else
        transparencyValue:map(function(a1) -- Line: 135; upvalues: BackgroundTransparency (val); types: a1: number
            return BackgroundTransparency + a1 * (1 - BackgroundTransparency)
        end)
    v49.BorderSizePixel = 0
    v49.ClipsDescendants = true
    v49.LayoutOrder = a1.LayoutOrder or 1
    local size = a1.size
        or UDim2.new(1, 0, 1, LayoutConstants.PanelTopSpacerHeight + v19 + LayoutConstants.PanelBottomCornerRadius)
    v49.Size = size
    v49.Visible = v2
    v49.ref = v6
    v49[React.Change.AbsoluteSize] = v34
    v49[React.Change.AbsolutePosition] = v35
    v49[React.Event.MouseEnter] = a1.onHovered
    v49[React.Event.MouseLeave] = a1.onUnhovered
    local v50 = {
        bottomCorner = React.createElement(
            "UICorner",
            {
                BottomLeftRadius = UDim.new(0, LayoutConstants.PanelBottomCornerRadius),
                BottomRightRadius = UDim.new(0, LayoutConstants.PanelBottomCornerRadius),
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
            }
        ),
    }
    v50.layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 0),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_6 = React.createElement
    local v51 = {
        Name = "SearchContainer",
        tag = "padding-small",
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, Size_1200),
        Visible = not v32,
    }
    local v52 = {}
    local createElement_7 = React.createElement
    local v53 = {
        Name = "SearchContent",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(-1, -1),
        Size = UDim2.new(1, 2, 1, 2),
    }
    local v54 = {}
    local createElement_8 = React.createElement
    local v55 = {
        Name = "SearchField",
        tag = "row align-y-center items-center gap-small padding-x-medium radius-circle clip",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 0, v9.Size.Size_800),
        stroke = {
            Color = v9.Color.Stroke.Default.Color3,
            Transparency = v17,
            Thickness = v9.Stroke.Standard,
        },
    }
    local v56 = {
        SearchIcon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                name = IconName.MagnifyingGlass,
                size = IconSize.Small,
                style = {Color3 = v9.Color.Content.Default.Color3, Transparency = v15},
            }
        ),
    }
    local createElement_10 = React.createElement
    local v57 = {
        Name = "FriendsChatConversationListSearchBox",
        BackgroundTransparency = 1,
        SelectionImageObject = v20,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
        FontFace = normalizeFontFace(v9.Typography.BodySmall.Font),
        LineHeight = v9.Typography.BodySmall.LineHeight,
        LayoutOrder = 2,
        PlaceholderColor3 = v9.Color.Content.Muted.Color3,
        PlaceholderText = v30.searchPlaceholder,
        Size = UDim2.new(0, 0, 1, 0),
        Text = u133,
        TextColor3 = v9.Color.Content.Emphasis.Color3,
        TextSize = v9.Typography.BodySmall.FontSize,
        TextTransparency = v16,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        [React.Event.Focused] = v5,
        [React.Event.FocusLost] = v38,
        [React.Change.Text] = v46,
    }
    v56.SearchBox = createElement_10(
        "TextBox",
        v57,
        {
            Flex = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
        }
    )
    v56.ClearButton = if not v28 then
        nil
    else
        React.createElement(
            View,
            {
                Name = "FriendsChatConversationListSearchClear",
                LayoutOrder = 3,
                tag = "auto-xy",
                onActivated = v47,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = IconName.CircleX,
                        size = IconSize.Small,
                        style = {
                            Color3 = v9.Color.Content.Default.Color3,
                            Transparency = v15,
                        },
                    }
                ),
            }
        )
    v54.SearchField = createElement_8(View, v55, v56)
    v52.SearchContent = createElement_7("Frame", v53, v54)
    v50.SearchContainer = createElement_6(View, v51, v52)
    local createElement_14 = React.createElement
    v51 = {
        Name = "ListArea",
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, if not v32 then -Size_1200 else 0),
    }
    v52 = {}
    local createElement_15 = React.createElement
    v53 = {
        Name = "ListContent",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        GroupTransparency = v1,
        Size = UDim2.fromScale(1, 1),
    }
    v54 = {}
    local createElement_16 = React.createElement
    v55 = {
        Name = "FriendsChatConversationListWrapper",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1),
        ref = u149,
    }
    v56 = {List = v48}
    v54.ListWrapper = createElement_16("Frame", v55, v56)

    if loadingConversations == nil or v3 then
        v8 = nil
    else
        local createElement_17 = React.createElement
        v56 = {}
        local createElement_18 = React.createElement
        v57 = {
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
            Text = loadingConversations,
        }
        local Color3 = v9.Color.Content.Default.Color3
        local Transparency = v9.Color.Content.Default.Transparency
        v57.textStyle = {
            Color3 = Color3,
            Transparency = if not ReactIs.isBinding(textTransparency) then
                Transparency
            else
                textTransparency:map(function(a1) -- Line: 145; upvalues: Transparency (val); types: a1: number
                    return Transparency + a1 * (1 - Transparency)
                end),
        }
        v56.Message = createElement_18(Text, v57)
        local v58 = shouldOfferRetry
            and React.createElement(
                IconButton,
                {
                    icon = IconName.ArrowSpinClockwise,
                    onActivated = v22.retryInitialFetch,
                    size = InputSize.Small,
                    variant = ButtonVariant.Standard,
                }
            )
            or nil
        v56.Retry = v58
        v8 = createElement_17(
            View,
            {
                tag = "col align-x-center align-y-center gap-small size-full padding-large",
                BorderSizePixel = 0,
                LayoutOrder = 2,
            },
            v56
        )
            or nil
    end

    v54.Status = v8
    v52.ListContent = createElement_15("CanvasGroup", v53, v54)
    v50.ListArea = createElement_14(View, v51, v52)

    return (createElement_3("Frame", v49, v50))
end)