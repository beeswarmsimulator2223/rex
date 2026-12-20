-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationList
-- Decompile time: 30.19 ms

local IXPService = game:GetService("IXPService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerfExperimentation = require(Parent.SocialExperiments).AppChatPerfExperimentation
local VisibilityControl = require(Parent.AppNavBar).VisibilityControl
local AppPage = require(Parent.RobloxAppEnums).AppPage
local BidirectionalFlatList = require(Parent.VirtualizedList).BidirectionalFlatList
local CoreGui = require(Parent.ReactFocusNavigation).EngineInterface.CoreGui
local Cryo = require(Parent.Cryo)
local FocusNavigationService = require(Parent.ReactFocusNavigation).FocusNavigationService
local memoize = require(Parent.AppCommonLib).memoize
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local Signal = require(Parent.AppCommonLib).Signal
local SocialCarousel = require(Parent.SocialCarousel)
local SocialExperiments = require(Parent.SocialExperiments)
local withStyle = require(Parent.UIBlox).Style.withStyle
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local createScrollIntervalTracker = require(AppChat.Telemetry.createScrollIntervalTracker)
local Constants = SocialCarousel.Constants
local Enums = SocialCarousel.Enums
local SquadQuickStartExperimentation = SocialExperiments.SquadQuickStartExperimentation
local ChatLandingModalContainer = require(script.Parent.ChatLandingModal.ChatLandingModalContainer)
local ConversationRow = require(script.Parent.ConversationRow)
local ConversationGroupsEntryContainer = require(script.Parent.ConversationGroupsEntryContainer)
local PartyQuickStartContainer = require(script.Parent.PartyQuickStartContainer)
local u111 = game:DefineFastInt("AppChatChatLandingInitialFetchLimit", 5)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableScrollAwayContentScrollableFix = SharedFlags.FFlagEnableScrollAwayContentScrollableFix
local u119 = game:DefineFastInt("AppChatChatLandingInitialFetchMinimumConversations", 30)
local FFlagAppChatRemoveConversationListDividerIxpEnabled = require(AppChat.Flags.FFlagAppChatRemoveConversationListDividerIxpEnabled)
local FStringAppChatRemoveConversationListDividerIxpLayer = require(AppChat.Flags.FStringAppChatRemoveConversationListDividerIxpLayer)
local FFlagAppChatReactionsIxpEnabled = require(AppChat.Flags.FFlagAppChatReactionsIxpEnabled)
local logReactionsIxpExposure = require(AppChat.Utils.logReactionsIxpExposure)
local FFlagAppChatTimestampInSubtitleIxpEnabled = require(AppChat.Flags.FFlagAppChatTimestampInSubtitleIxpEnabled)
local FStringAppChatTimestampInSubtitleIxpLayer = require(AppChat.Flags.FStringAppChatTimestampInSubtitleIxpLayer)
local u149 = game:DefineFastInt("AppChatPerfChatLandingPaginationWindowSize", 2)
local u155 = game:DefineFastInt("AppChatPerfChatLandingPaginationInitialRender", 8)
local u161 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnStartReachedUnits", 1)
local u167 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnEndReachedUnits", 10)
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local u181 = (require(script.Parent.Logger)):new(script.Name)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local u190 = Roact.PureComponent:extend("ConversationList")
u190.defaultProps = {
    focusIndex = 1,
    isDebugEnabled = false,
    LayoutOrder = 1,
    entryHeight = 64,
    shouldShowPhoneVerificationUpsell = false,
    shouldShowUnfilteredAccessFtux = false,
    shouldShowPartyUpsellFtux = false,
    isPartyQuickStartEnabled = false,
    canAccessParty = false,
    focusLock = {},
    itemList = {},
    navigateToQuickStartSquadInviteFriends = function() -- Line: 75
    end,
    navigateToSquadLobby = function() -- Line: 76
    end,
    Size = UDim2.fromScale(1, 1),
    onScrollUpdate = function() -- Line: 80
    end,
    dismissUnfilteredThreadsFtux = function() -- Line: 85
    end,
    canvasTopPadding = if not FFlagAppIaScrollAway then nil else 0,
    fireConversationImpressionEvent = function() -- Line: 87
    end,
    fireConversationClickedEvent = function() -- Line: 89
    end,
}

local function getIsSquadEnabledForRows(a1) -- Line: 93
    return a1.canAccessParty == true
end

function u190.init(a1)
    -- Line: 97
    -- upvalues: u190 (val), FFlagAppChatPerfTracking (val), Signal (val), AppPage (val), Constants (val)
    -- upvalues: FFlagAppIaScrollAway (val), FFlagEnableScrollAwayContentScrollableFix (val), VisibilityControl (val)
    -- upvalues: PartyPageCarouselExperimentation (val), memoize (val), Enums (val), Roact (val)
    -- upvalues: ChatLandingModalContainer (val), ConversationGroupsEntryContainer (val), PartyQuickStartContainer (val)
    -- upvalues: React (val), SocialCarousel (val), FFlagAppChatConsoleFocusFixes (val), ConversationRow (val)
    -- upvalues: FocusNavigationService (val), CoreGui (val), AppChatPerfExperimentation (val)
    -- upvalues: SquadQuickStartExperimentation (val), FFlagAppChatRemoveConversationListDividerIxpEnabled (val)
    -- upvalues: IXPService (val), FStringAppChatRemoveConversationListDividerIxpLayer (val)
    -- upvalues: FFlagAppChatReactionsIxpEnabled (val), logReactionsIxpExposure (val)
    -- upvalues: FFlagAppChatTimestampInSubtitleIxpEnabled (val), FStringAppChatTimestampInSubtitleIxpLayer (val)
    u190.ENTRY_HEIGHT = a1.props.entryHeight

    if FFlagAppChatPerfTracking then
        a1.scrollIntervalTracker = nil
    end

    a1.scrollViewPositionChangedSignal = Signal.new()
    local v1 = {sortId = 0, sortIndex = 1, appPage = AppPage.Chat}
    local PARTY_PAGE_IN_EXP = if not a1.props.isInExperience then
        Constants.ANALYTICS.SRC.PARTY_PAGE_UA
    else
        Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP
    v1.impressionTag = PARTY_PAGE_IN_EXP
    v1.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    a1.unifiedLogging = v1

    function a1.onScrollUpdate(a1_2) -- Line: 114; upvalues: FFlagAppChatPerfTracking (upval), a1 (val)
        if FFlagAppChatPerfTracking and a1.scrollIntervalTracker then
            a1.scrollIntervalTracker.onScrollTick()
        end

        a1.currentAnchor = math.floor(a1_2.CanvasPosition.Y / 64)
        a1.scrollViewPositionChangedSignal:fire()
        a1.props.onScrollUpdate(a1_2)
    end

    if FFlagAppIaScrollAway and FFlagEnableScrollAwayContentScrollableFix then
        a1.lastContentHeight = 0

        function a1.onViewportAbsoluteSizeChange(a1_2)
            -- Line: 127
            -- upvalues: VisibilityControl (upval), a1 (val)
            -- types: a1_2: userdata
            VisibilityControl.setContentScrollable(a1_2.AbsoluteSize.Y < a1.lastContentHeight)
        end
    end

    a1.focusLock = a1.props.focusLock

    if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
        function a1.navigateToConversationFromSocialCarousel(a1_2) -- Line: 135; upvalues: a1 (val)
            a1.props.navigateToConversationFromUserId(a1_2.id)
        end
    end

    function a1.identifier(a1) -- Line: 140
        if not a1 then
            return nil
        end

        return a1.id .. tostring(a1.unixTime)
    end

    local u43 = memoize(function() -- Line: 148; upvalues: Enums (upval), a1 (val)
        return {
            {
                tileGroup = Enums.TileGroup.StartSquad,
                onActivated = a1.props.navigateToQuickStartSquadInviteFriends,
            },
            {
                tileGroup = Enums.TileGroup.FriendsList,
                onActivated = a1.navigateToConversationFromSocialCarousel,
            },
        }
    end)

    function a1.isPartyQuickStartEnabled() -- Line: 161; upvalues: a1 (val)
        return a1.props.isPartyQuickStartEnabled
    end

    function a1.renderItem(a1_2, a2)
        -- Line: 166
        -- upvalues: Roact (upval), ChatLandingModalContainer (upval), ConversationGroupsEntryContainer (upval)
        -- upvalues: a1 (val), PartyQuickStartContainer (upval), PartyPageCarouselExperimentation (upval), React (upval)
        -- upvalues: SocialCarousel (upval), u43 (val), Constants (upval), FFlagAppIaScrollAway (upval)
        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), ConversationRow (upval)
        local item = a1_2.item

        if item.isChatLandingModal then
            return Roact.createElement(
                ChatLandingModalContainer,
                {}
            )
        end

        if item.isGroupLink then
            return Roact.createElement(
                ConversationGroupsEntryContainer,
                {entryHeight = a1.ENTRY_HEIGHT}
            )
        end

        if a1.isPartyQuickStartEnabled() and item.isQuickStartLink then
            return Roact.createElement(
                PartyQuickStartContainer,
                {entryHeight = a1.ENTRY_HEIGHT}
            )
        end

        if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() and item.isSocialCarousel then
            local createElement_3 = React.createElement
            local Entry = SocialCarousel.Entry
            local v1 = {roduxKey = "ChatAppReducer", hideCarouselHeader = true, customTileList = u43()}
            local PARTY_PAGE_IN_EXP = if not a1.props.isInExperience then
                Constants.ANALYTICS.SRC.PARTY_PAGE_UA
            else
                Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP
            v1.source = PARTY_PAGE_IN_EXP
            v1.unifiedLogging = a1.unifiedLogging

            return createElement_3(Entry, v1)
        end

        if FFlagAppIaScrollAway and item.isCanvasTopPadding then
            return Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, item.height)}
            )
        end

        if FFlagAppChatConsoleFocusFixes and item.isCanvasBottomPadding then
            return Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, item.height)}
            )
        end

        return React.createElement(
            ConversationRow,
            {
                entryHeight = a1.ENTRY_HEIGHT,
                conversationId = tostring(item.id),
                isSquadEnabled = a1.props.canAccessParty == true,
                isWideMode = a1.props.isWideMode,
                onActivated = a1.props.onActivated,
                onSquadJoinButtonActivated = a1.props.navigateToSquadLobby,
                key = "ConversationEntry" .. tostring(item.id),
                fireImpressionEvent = a1.props.fireConversationImpressionEvent,
                fireClickEvent = a1.props.fireConversationClickedEvent,
                localUserId = a1.props.localUserId,
                debugCellValue = if not a1.props.isDebugEnabled then nil else tostring(item.id),
            }
        )
    end

    local listRef = if not FFlagAppChatConsoleFocusFixes then
        Roact.createRef()
    else
        if not a1.props.listRef then Roact.createRef() else a1.props.listRef
    a1.ref = listRef
    a1.viewRef = Roact.createRef()
    a1.initialFetchesAttempted = 0
    a1.focusNavigationService = FocusNavigationService.new(CoreGui)

    function a1.getScrollRef() -- Line: 229; upvalues: a1 (val)
        if a1.ref.current == nil then
            return nil
        end

        local v1 = a1.ref.current._listRef._scrollRef.getNativeScrollRef()

        if v1 == nil then
            return nil
        end

        return v1._nativeRef.current
    end

    AppChatPerfExperimentation.logExposure()
    PartyPageCarouselExperimentation.logExposure()
    SquadQuickStartExperimentation.logExposure()

    if FFlagAppChatRemoveConversationListDividerIxpEnabled then
        IXPService:LogFlagLinkedUserLayerExposure(FStringAppChatRemoveConversationListDividerIxpLayer)
    end

    if FFlagAppChatReactionsIxpEnabled then
        logReactionsIxpExposure()
    end

    if FFlagAppChatTimestampInSubtitleIxpEnabled
        and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
        IXPService:LogFlagLinkedUserLayerExposure(FStringAppChatTimestampInSubtitleIxpLayer)
    end
end

function u190.didMount(a1)
    -- Line: 260
    -- upvalues: FFlagAppChatPerfTracking (val), createScrollIntervalTracker (val), AppChatPerfTracker (val)
    local v1

    if FFlagAppChatPerfTracking and a1.getScrollRef then
        v1 = a1.getScrollRef()

        if v1 ~= nil then
            a1.scrollIntervalTracker = createScrollIntervalTracker(AppChatPerfTracker.Events.ScrollConversationList, v1)
        end
    end

    v1 = a1.getScrollRef()

    if v1 ~= nil then
        v1.Selectable = false
    end
end

function u190.willUnmount(a1)
    -- Line: 274
    -- upvalues: FFlagAppChatPerfTracking (val), FFlagAppIaScrollAway (val)
    -- upvalues: FFlagEnableScrollAwayContentScrollableFix (val), VisibilityControl (val)
    if FFlagAppChatPerfTracking and a1.scrollIntervalTracker then
        a1.scrollIntervalTracker.cleanup()
    end

    if FFlagAppIaScrollAway and FFlagEnableScrollAwayContentScrollableFix then
        VisibilityControl.setContentScrollable(true)
    end

    a1.focusNavigationService:teardown()
end

function u190.willUpdate(a1, a2, a3) -- Line: 284; upvalues: u111 (val), u119 (val), u181 (val), u190 (val)
    if not a2.filterText or a2.filterText == "" then
        if a2.itemList[1]
            and a1.props.itemList[1]
            and a2.itemList[1].id ~= a1.props.itemList[1].id
            and a1.currentAnchor == 1 then
            a1.focusLock = {}
        end
    elseif a2.filterText ~= a1.props.filterText then
        a1.focusLock = a2.filterText
    elseif a2.itemList[1]
        and a1.props.itemList[1]
        and a2.itemList[1].id ~= a1.props.itemList[1].id
        and a1.currentAnchor == 1 then
        a1.focusLock = {}
    end

    if a2.itemList
        and a1.props.itemList ~= a2.itemList
        and a1.initialFetchesAttempted < u111
        and #a2.itemList < u119 then
        a1.initialFetchesAttempted = a1.initialFetchesAttempted + 1
        u181:info("Loading more conversations because the list (count: {} out of {}) is not enough (attempt {} out of {})", #a2.itemList, u119, a1.initialFetchesAttempted, u111)
        a1.props.loadNext()
    end

    if a2.entryHeight ~= a1.props.entryHeight then
        u190.ENTRY_HEIGHT = a2.entryHeight
    end
end

function u190.render(a1)
    -- Line: 319
    -- upvalues: Cryo (val), PartyPageCarouselExperimentation (val), FFlagAppIaScrollAway (val)
    -- upvalues: FFlagAppChatConsoleFocusFixes (val), Roact (val), FFlagEnableScrollAwayContentScrollableFix (val)
    -- upvalues: BidirectionalFlatList (val), u149 (val), u155 (val), u181 (val), Promise (val), u167 (val), u161 (val)
    -- upvalues: withStyle (val)
    local itemList = a1.props.itemList
    local v1 = true

    if a1.props.filterText ~= "" then
        v1 = a1.props.filterText == nil
    end

    local showGroupsLink = a1.props.showGroupsLink

    if v1 and showGroupsLink then
        itemList = Cryo.List.join(
            {{id = "ConversationGroupsEntryContainer", isGroupLink = true}},
            itemList
        )
    end

    if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled()
        and a1.isPartyQuickStartEnabled() then
        itemList = Cryo.List.join(
            {{id = "PartyQuickStartContainer", isQuickStartLink = true}},
            itemList
        )
    end

    if v1 then
        if a1.isPartyQuickStartEnabled()
            and PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
            if a1.props.isWideMode or not a1.props.isInExperience then
                itemList = Cryo.List.join(
                    {{id = "SocialCarousel", isSocialCarousel = true}},
                    itemList
                )
            end
        end

        itemList = Cryo.List.join(
            {{id = "UnfilteredThreadsFtux", isChatLandingModal = true}},
            itemList
        )
    end

    if FFlagAppIaScrollAway and 0 < a1.props.canvasTopPadding then
        itemList = Cryo.List.join(
            {
                {
                    id = "CanvasTopPadding",
                    isCanvasTopPadding = true,
                    height = a1.props.canvasTopPadding,
                },
            },
            itemList
        )
    end

    if FFlagAppChatConsoleFocusFixes and 0 < (a1.props.canvasBottomPadding or 0) then
        local join_6 = Cryo.List.join
        local v2 = {
            {
                id = "CanvasBottomPadding",
                isCanvasBottomPadding = true,
                height = a1.props.canvasBottomPadding,
            },
        }
        itemList = join_6(itemList, v2)
    end

    local u107 = if not FFlagAppIaScrollAway then
        nil
    else
        function(a1_2, a2) -- Line: 387; upvalues: a1 (val)
            local canvasTopPadding, v1

            if not (0 < a1.props.canvasTopPadding) then
                canvasTopPadding = a1.ENTRY_HEIGHT
                v1 = a1.ENTRY_HEIGHT * (a2 - 1)
            elseif a2 ~= 1 then
                canvasTopPadding = a1.ENTRY_HEIGHT
                v1 = a1.props.canvasTopPadding + a1.ENTRY_HEIGHT * (a2 - 2)
            else
                canvasTopPadding = a1.props.canvasTopPadding
                v1 = 0
            end

            return {length = canvasTopPadding, offset = v1, index = a2}
        end

    local function renderScroller(a1_2)
        -- Line: 411
        -- upvalues: a1 (val), Roact (upval), FFlagAppIaScrollAway (upval)
        -- upvalues: FFlagEnableScrollAwayContentScrollableFix (upval), BidirectionalFlatList (upval), itemList (ref)
        -- upvalues: u107 (val), u149 (upval), u155 (upval), u181 (upval), Promise (upval), u167 (upval), u161 (upval)
        -- upvalues: FFlagAppChatConsoleFocusFixes (upval)
        local pageBackgroundTransparency = if a1.props.pageBackgroundTransparency == nil then
            a1_2.Tokens.Color.None.Transparency
        else
            a1.props.pageBackgroundTransparency
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, Size = a1.props.Size}
        v1[Roact.Ref] = a1.viewRef
        local AbsoluteSize = Roact.Change.AbsoluteSize
        v1[AbsoluteSize] = if not FFlagAppIaScrollAway then
            nil
        else
            if not FFlagEnableScrollAwayContentScrollableFix then nil else a1.onViewportAbsoluteSizeChange
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            data = itemList,
            renderItem = a1.renderItem,
            getItemLayout = if not FFlagAppIaScrollAway then
                function(a1_2, a2) -- Line: 428; upvalues: a1 (upval)
                    return {
                        length = a1.ENTRY_HEIGHT,
                        offset = a1.ENTRY_HEIGHT * (a2 - 1),
                        index = a2,
                    }
                end
            else
                u107,
            style = {
                ScrollBarThickness = 0,
                BorderSizePixel = 0,
                BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
                BackgroundTransparency = pageBackgroundTransparency,
            },
            contentContainerStyle = {
                BorderSizePixel = 0,
                BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
                BackgroundTransparency = pageBackgroundTransparency,
            },
            windowSize = u149,
            initialNumToRender = u155,
            onScroll = a1.onScrollUpdate,
            onContentSizeChange = function(a1_2, a2)
                -- Line: 450
                -- upvalues: a1 (upval), u181 (upval), FFlagAppIaScrollAway (upval)
                -- upvalues: FFlagEnableScrollAwayContentScrollableFix (upval)
                local current = a1.viewRef.current

                if current then
                    u181:debug("onContentSizeChange - Window height: {} vs Content height: {}", current.AbsoluteSize.Y, a2)

                    if FFlagAppIaScrollAway and FFlagEnableScrollAwayContentScrollableFix then
                        a1.lastContentHeight = a2
                        a1.onViewportAbsoluteSizeChange(current)
                    end

                    if a2 <= current.AbsoluteSize.Y then
                        u181:info("Not enough content to fill the view, loading more conversations")
                        a1.props.loadNext()
                    end
                end
            end,
            onEndReached = function() -- Line: 468; upvalues: u181 (upval), a1 (upval), Promise (upval)
                u181:debug("onEndReached - Loading more conversations")
                a1.props.loadNext()

                return Promise.resolve()
            end,
            onStartReached = function() -- Line: 473; upvalues: u181 (upval), a1 (upval), Promise (upval)
                u181:debug("onStartReached - Loading previous conversations")

                if a1.props.loadPrevious then
                    a1.props.loadPrevious()
                end

                return Promise.resolve()
            end,
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            CanvasSize = UDim2.fromScale(0, 0),
            onEndReachedThreshold = a1.ENTRY_HEIGHT * u167,
            onStartReachedThreshold = a1.ENTRY_HEIGHT * u161,
            compareItemData = function(a1, a2) -- Line: 484
                return a1.id == a2.id
            end,
        }
        v3[Roact.Ref] = a1.ref
        v3.autoscrollToTopThreshold = 33
        v3.enableAutoscrollToTop = true
        v3.scrollEnabled = if not FFlagAppChatConsoleFocusFixes then nil else a1.props.scrollEnabled
        v2.scroller = createElement_2(BidirectionalFlatList, v3)

        return createElement("Frame", v1, v2)
    end

    return (withStyle(function(a1_2)
        -- Line: 495
        -- upvalues: itemList (ref), Roact (upval), a1 (val), renderScroller (val)
        if #itemList ~= 0 then
            return renderScroller(a1_2)
        end

        local createElement = Roact.createElement
        local v1 = {
            BorderSizePixel = 0,
            Size = a1.props.Size,
            BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
        }
        local pageBackgroundTransparency = if a1.props.pageBackgroundTransparency == nil then
            a1_2.Tokens.Color.None.Transparency
        else
            a1.props.pageBackgroundTransparency
        v1.BackgroundTransparency = pageBackgroundTransparency
        v1.LayoutOrder = a1.props.LayoutOrder

        return createElement("Frame", v1)
    end))
end

return u190