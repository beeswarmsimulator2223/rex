-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageList
-- Decompile time: 38.81 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Roact = require(Parent.Roact)
local BidirectionalFlatList = require(Parent.VirtualizedList).BidirectionalFlatList
local Promise = require(Parent.Promise)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationService = ReactFocusNavigation.FocusNavigationService
local CoreGui = ReactFocusNavigation.EngineInterface.CoreGui
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatScrollToLatest = require(AppChat.Flags.FFlagAppChatScrollToLatest)
local createScrollIntervalTracker = require(AppChat.Telemetry.createScrollIntervalTracker)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local MessageModel = require(AppChat.Models.MessageModel)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local MessageModel_2 = require(AppChat.Models.MessageModel)
local getLastMessageWithFilter = require(script.Parent.Utils.getLastMessageWithFilter)
local isScrolledAwayFromLatest = require(script.Parent.ScrollToLatest.isScrolledAwayFromLatest)
local ChatMessage = require(script.Parent.ChatMessage)
local SystemMessage = require(script.Parent.SystemMessage)
local SystemMessageContainer = require(script.Parent.SystemMessageContainer)
local CustomMessageEntryContainer = require(script.Parent.CustomMessageEntryContainer)
local GetFFlagEnableSocialCards = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local GetConversationMessageListStore = if not FFlagAppChatRefreshHistoryOnPush then
    nil
else
    require(AppChat.Stores.GetConversationMessageListStore)
local FFlagChatTranslationReadsUserGameSettings = require(Parent.SharedFlags).FFlagChatTranslationReadsUserGameSettings
local FIntAppChatMessageInitialFetchMinMessages = require(AppChat.Flags.FIntAppChatMessageInitialFetchMinMessages)
local FIntAppChatInitialMessageFetchLimit = require(AppChat.Flags.FIntAppChatInitialMessageFetchLimit)
local FFlagAppChatGuardOsaScrollToIndex = require(AppChat.Flags.FFlagAppChatGuardOsaScrollToIndex)
local FIntAppChatOsaAutoScrollDelayMs = require(AppChat.Flags.FIntAppChatOsaAutoScrollDelayMs)
local FFlagAppChatConversationLoadingSkeleton = require(AppChat.Flags.FFlagAppChatConversationLoadingSkeleton)
local ConversationMessageSkeletonList = if not FFlagAppChatConversationLoadingSkeleton then
    nil
else
    require(script.Parent.ConversationMessageSkeletonList)
local FFlagAppChatEnableAutotranslation = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local FFlagAppChatAutotranslationRespectsExperienceChatSetting = require(AppChat.Flags.FFlagAppChatAutotranslationRespectsExperienceChatSetting)
local u142 = game:DefineFastInt("AppChatPerfChatConversationPaginationWindowSize", 2)
local u148 = game:DefineFastInt("AppChatPerfChatConversationPaginationInitialRender", 10)
local u154 = game:DefineFastInt("AppChatPerfChatConversationPaginationOnStartReached", 64)
local u160 = game:DefineFastInt("AppChatPerfChatConversationPaginationOnEndReached", 100)

local function isIncomingChatMessage(a1) -- Line: 59; upvalues: EnumMessageTypes (val)
    local isIncoming = a1.isIncoming

    if isIncoming then
        isIncoming = true

        if a1.messageType ~= EnumMessageTypes.PlainText then
            isIncoming = a1.messageType == EnumMessageTypes.Link
        end
    end

    return isIncoming
end

local v1 = Roact.PureComponent:extend("MessageList")
v1.defaultProps = {
    autoScrollMaxIndex = 3,
    bottomMargin = 10,
    initialFocusIndex = 1,
    isDebugEnabled = false,
    wideMode = false,
    viewProfileOnAvatarPressed = true,
    invalidMessageTypeText = "PLACEHOLDER This message could not be displayed",
    messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
    messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
    unknownUserText = "PLACEHOLDER unknown user",
    scrollToTopOnInitialOsaLoad = false,
    Size = UDim2.new(1, 0, 1, 0),
    itemList = {},
    loadNext = function() -- Line: 74
    end,
    markAsRead = function() -- Line: 75
    end,
    onDetailsOpened = function() -- Line: 77
    end,
    openGameDetailsPage = function(a1, a2) -- Line: 78
    end,
    closeKeyboard = function() -- Line: 82
    end,
}

local function compareItemData(a1, a2) -- Line: 92
    if a1 ~= nil and a2 ~= nil then
        local v1

        if a1.stable_key == nil then
            v1 = false

            if a1.messageId ~= nil then
                v1 = a1.messageId == a2.messageId
            end
        else
            v1 = true

            if a1.stable_key ~= a2.stable_key then
                v1 = false

                if a1.messageId ~= nil then
                    v1 = a1.messageId == a2.messageId
                end
            end
        end

        return v1
    end

    return false
end

function v1.init(a1)
    -- Line: 101
    -- upvalues: FFlagAppChatPerfTracking (val), MessageModel (val), EnumMessageTypes (val), Roact (val)
    -- upvalues: FFlagAppChatAutotranslationRespectsExperienceChatSetting (val)
    -- upvalues: FFlagChatTranslationReadsUserGameSettings (val), getLastMessageWithFilter (val)
    -- upvalues: isIncomingChatMessage (val), CustomMessageEntryContainer (val), SystemMessageContainer (val)
    -- upvalues: GetFFlagEnableSocialCards (val), FFlagAppChatEnableAutotranslation (val), ChatMessage (val)
    -- upvalues: MessageModel_2 (val), SystemMessage (val), isScrolledAwayFromLatest (val)
    -- upvalues: createScrollIntervalTracker (val), AppChatPerfTracker (val), FFlagAppChatScrollToLatest (val)
    -- upvalues: FocusNavigationService (val), CoreGui (val)
    a1.state = {width = 0, startIndex = 1, firstItem = a1.props.itemList[1]}
    a1.focusIndex = a1.props.initialFocusIndex

    if FFlagAppChatPerfTracking then
        a1._scrollIntervalTracker = nil
    end

    function a1.isValidMessageAndSenderType(a1, a2)
        -- Line: 114
        -- upvalues: MessageModel (upval), EnumMessageTypes (upval)
        if a2 == MessageModel.SenderTypes.System then
            return a1 == EnumMessageTypes.System
        end

        if a2 ~= MessageModel.SenderTypes.User then
            if a1 == EnumMessageTypes.Custom then
                return true
            end

            return false
        end

        local v1 = true

        if a1 ~= EnumMessageTypes.PlainText then
            v1 = a1 == EnumMessageTypes.Link
        end

        return v1
    end

    local messageListRef = a1.props.messageListRef or Roact.createRef()
    a1.ref = messageListRef
    local ChatTranslationEnabled = if not FFlagAppChatAutotranslationRespectsExperienceChatSetting then
        false
    else
        if not FFlagChatTranslationReadsUserGameSettings then
            game:GetService("TextChatService").ChatTranslationEnabled
        else
            UserSettings().GameSettings.ChatTranslationEnabled
    a1.lastIncomingChatMessageId = nil

    if a1.props.itemList then
        a1.lastIncomingChatMessageId = getLastMessageWithFilter(a1.props.itemList, isIncomingChatMessage)
    end

    function a1.renderItem(a1_2)
        -- Line: 141
        -- upvalues: a1 (val), Roact (upval), EnumMessageTypes (upval), CustomMessageEntryContainer (upval)
        -- upvalues: SystemMessageContainer (upval), GetFFlagEnableSocialCards (upval)
        -- upvalues: FFlagAppChatEnableAutotranslation (upval)
        -- upvalues: FFlagAppChatAutotranslationRespectsExperienceChatSetting (upval), ChatTranslationEnabled (val)
        -- upvalues: ChatMessage (upval), MessageModel_2 (upval), SystemMessage (upval)
        if not a1.isValidMessageAndSenderType(a1_2.messageType, a1_2.senderType) then
            return Roact.createElement(
                SystemMessage,
                {Text = a1.props.invalidMessageTypeText}
            )
        end

        local isDebugEnabled = a1.props.isDebugEnabled
            and Roact.createElement(
                "StringValue",
                {Value = tostring(a1_2.messageId)}
            )

        if a1_2.messageType == EnumMessageTypes.Custom then
            return Roact.createElement(
                CustomMessageEntryContainer,
                {
                    openViewProfile = a1.props.openViewProfile,
                    customEntryType = a1_2.customEntryType,
                    conversationId = a1.props.conversationId,
                }
            )
        end

        if a1_2.messageType == EnumMessageTypes.System then
            return Roact.createElement(
                SystemMessageContainer,
                {
                    cards = if not GetFFlagEnableSocialCards() then nil else a1_2.cards,
                    text = a1_2.content,
                    parentWidth = a1.state.width,
                    sent = a1_2.sent,
                    showDateTime = a1_2.showDateTime,
                    messageId = a1_2.messageId,
                    senderTargetId = if not GetFFlagEnableSocialCards() then nil else a1_2.senderTargetId,
                    conversationId = a1.props.conversationId,
                    debugElement = isDebugEnabled,
                }
            )
        end

        local additionalProps = a1_2.additionalProps

        if additionalProps then
            additionalProps.onDetailsOpened = a1.props.onDetailsOpened
        end

        if not additionalProps then
            additionalProps = {}
        end

        additionalProps.openGameDetailsPage = a1.props.openGameDetailsPage
        additionalProps.openMomentsDeepLink = a1.props.openMomentsDeepLink
        additionalProps.shareLink = a1_2.shareLink
        local contentToDisplay = nil

        if FFlagAppChatEnableAutotranslation then
            contentToDisplay = if not FFlagAppChatAutotranslationRespectsExperienceChatSetting then
                a1_2.contentToDisplay
            else
                if not ChatTranslationEnabled then nil else a1_2.contentToDisplay
        end

        return Roact.createElement(
            ChatMessage,
            {
                additionalProps = additionalProps,
                content = a1_2.content,
                debugElement = isDebugEnabled,
                failed = a1_2.failed,
                filteredForReceivers = a1_2.filteredForReceivers,
                isIncoming = a1_2.isIncoming,
                isNewSender = a1_2.isNewSender,
                isSending = a1_2.isSending,
                isUnfiltered = a1_2.moderationType == MessageModel_2.ModerationTypes.TrustedComms,
                isLastMessageInMessageGroup = a1_2.isLastMessageInMessageGroup,
                isLastIncomingChatMessage = a1_2.messageId == a1.lastIncomingChatMessageId,
                messageDefaultNoticeText = a1.props.messageDefaultNoticeText,
                conversationId = a1.props.conversationId,
                messageId = a1_2.messageId,
                messageModeratedNoticeText = a1.props.messageModeratedNoticeText,
                messageHiddenNoticeText = a1.props.messageHiddenNoticeText,
                messageType = a1_2.messageType,
                moderated = a1_2.moderated,
                openViewProfile = a1.props.openViewProfile,
                parentWidth = a1.state.width,
                readingMessagesIsEnabled = true,
                senderUserId = a1_2.senderTargetId,
                sent = a1_2.sent,
                showDateTime = a1_2.showDateTime,
                showDisplayName = a1_2.showDisplayName,
                shouldShowName = a1_2.sender.shouldShowName,
                thumbnail = a1_2.sender.thumbnail,
                wideMode = a1.props.wideMode,
                unknownUserText = a1.props.unknownUserText,
                viewProfileOnAvatarPressed = a1.props.viewProfileOnAvatarPressed,
                closeKeyboard = a1.props.closeKeyboard,
                inputBoxRef = a1.props.inputBoxRef,
                repliesTo = a1_2.repliesTo,
                visibility = a1_2.visibility,
                translatedText = contentToDisplay,
            }
        )
    end

    function a1.updateWidth(a1_2) -- Line: 238; upvalues: a1 (val)
        if a1_2.AbsoluteSize.X ~= a1.state.width then
            a1:setState({width = a1_2.AbsoluteSize.X})
        end
    end

    function a1.changeFocus(a1_2) -- Line: 245; upvalues: a1 (val)
        a1.isNearBottom = a1_2.anchorIndex <= a1.props.autoScrollMaxIndex + 1
        a1.focusIndex = if not a1.isNearBottom then a1_2.anchorIndex + 1 else 1

        if a1_2.anchorIndex == 1 and not a1.props.itemList[1].read then
            a1.props.markAsRead()
        end
    end

    function a1.identifier(a1) -- Line: 257
        return a1.messageId .. "|" .. (a1.position or "")
    end

    function a1.getScrollRef() -- Line: 261; upvalues: a1 (val)
        if a1.ref.current == nil then
            return nil
        end

        local v1 = a1.ref.current._listRef._scrollRef.getNativeScrollRef()

        if v1 == nil then
            return nil
        end

        return v1._nativeRef.current
    end

    function a1.calculateScrollOffset(a1) -- Line: 274; types: a1: userdata
        local Y = a1.CanvasPosition.Y
        local Y_2 = a1.AbsoluteCanvasSize.Y
        local Y_3 = a1.AbsoluteWindowSize.Y

        return Y_2 - Y - Y_3
    end

    a1.wasScrolledAwayFromLatest = false

    function a1.setScrolledAwayFromLatest(a1_2) -- Line: 282; upvalues: a1 (val); types: a1_2: boolean
        local onScrolledAwayFromLatestChanged = a1.props.onScrolledAwayFromLatestChanged

        if onScrolledAwayFromLatestChanged ~= nil and a1_2 ~= a1.wasScrolledAwayFromLatest then
            a1.wasScrolledAwayFromLatest = a1_2
            onScrolledAwayFromLatestChanged(a1_2)
        end
    end

    function a1.reportScrolledAwayFromLatest(a1_2)
        -- Line: 289
        -- upvalues: a1 (val), isScrolledAwayFromLatest (upval)
        -- types: a1_2: userdata
        a1.setScrolledAwayFromLatest(isScrolledAwayFromLatest(a1.calculateScrollOffset(a1_2), a1_2.AbsoluteWindowSize.Y))
    end

    a1.scrolledAwayConnections = nil

    function a1.disconnectScrolledAwayListener() -- Line: 298; upvalues: a1 (val)
        if a1.scrolledAwayConnections == nil then
            return
        end

        for i, j in a1.scrolledAwayConnections do
            j:Disconnect()
        end

        a1.scrolledAwayConnections = nil
    end

    function a1.connectScrolledAwayListener() -- Line: 307; upvalues: a1 (val)
        if a1.props.onScrolledAwayFromLatestChanged == nil then
            return
        end

        local u5 = a1.getScrollRef()

        if u5 == nil then
            a1.disconnectScrolledAwayListener()
            a1.setScrolledAwayFromLatest(false)

            return
        end

        if a1.scrolledAwayConnections ~= nil then
            return
        end

        local u15 = {}
        a1.scrolledAwayConnections = u15
        local u17 = false

        for i, j in {"CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize"} do
            table.insert(
                u15,
                ((u5:GetPropertyChangedSignal(j)):Connect(function()
                    -- Line: 326
                    -- upvalues: u17 (ref), a1 (upval), u15 (val), u5 (val)
                    if u17 then
                        return
                    end

                    u17 = true
                    task.defer(function() -- Line: 331; upvalues: u17 (upval), a1 (upval), u15 (upval), u5 (upval)
                        u17 = false

                        if a1.scrolledAwayConnections == u15 then
                            a1.reportScrolledAwayFromLatest(u5)
                        end
                    end)
                end))
            )
        end

        if not u17 then
            u17 = true
            task.defer(function() -- Line: 331; upvalues: u17 (ref), a1 (upval), u15 (val), u5 (val)
                u17 = false

                if a1.scrolledAwayConnections == u15 then
                    a1.reportScrolledAwayFromLatest(u5)
                end
            end)
        end
    end

    function a1.scrollToLatest() -- Line: 346; upvalues: a1 (val)
        local current = a1.ref.current and a1.ref.current._listRef

        if current then
            current:scrollToOffset({offset = 0, animated = false})
        end
    end

    function a1.onScroll(a1_2)
        -- Line: 357
        -- upvalues: FFlagAppChatPerfTracking (upval), a1 (val), createScrollIntervalTracker (upval)
        -- upvalues: AppChatPerfTracker (upval), FFlagAppChatScrollToLatest (upval)
        local v1

        if FFlagAppChatPerfTracking then
            if a1._scrollIntervalTracker == nil then
                v1 = a1.getScrollRef()

                if v1 ~= nil then
                    a1._scrollIntervalTracker = createScrollIntervalTracker(
                        AppChatPerfTracker.Events.ScrollMessageList,
                        v1,
                        {conversationId = a1.props.conversationId}
                    )
                end
            end

            if a1._scrollIntervalTracker then
                a1._scrollIntervalTracker.onScrollTick()
            end
        end

        v1 = a1.calculateScrollOffset(a1_2)

        if v1 < 512 then
            a1:setState(function(a1, a2) -- Line: 376
                return {firstItem = a2.itemList[1]}
            end)
        end

        if v1 < 64 then
            a1.props.markAsRead()
        end

        a1.isNearBottom = v1 < 64

        if FFlagAppChatScrollToLatest then
            a1.connectScrolledAwayListener()
        end
    end

    function a1.onScrollToIndexFailed() -- Line: 395; upvalues: a1 (val)
        local current = a1.ref.current

        if current ~= nil then
            current:scrollToEnd({animated = false})
        end
    end

    a1.initialFetchesAttempted = 0
    a1.focusNavigationService = FocusNavigationService.new(CoreGui)
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 406
    local firstItem, v1, v2

    if a2.firstItem == nil then
        return {startIndex = 1}
    end

    local v3 = 1
    local v4, v5 = a1, a2

    while v3 <= #v4.itemList do
        v2 = v4.itemList[v3]
        firstItem = v5.firstItem

        if v2 == nil or firstItem == nil then
            v1 = false
        elseif v2.stable_key == nil then
            v1 = false

            if v2.messageId ~= nil then
                v1 = v2.messageId == firstItem.messageId
            end
        else
            v1 = true

            if v2.stable_key ~= firstItem.stable_key then
                v1 = false

                if v2.messageId ~= nil then
                    v1 = v2.messageId == firstItem.messageId
                end
            end
        end

        if v1 then
            break
        end

        v3 = v3 + 1
    end

    if #v4.itemList < v3 then
        return {startIndex = 1}
    end

    return {startIndex = v3}
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 431
    -- upvalues: FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), FIntAppChatInitialMessageFetchLimit (val)
    -- upvalues: FIntAppChatMessageInitialFetchMinMessages (val), FIntAppChatOsaAutoScrollDelayMs (val)
    -- upvalues: FFlagAppChatGuardOsaScrollToIndex (val), getLastMessageWithFilter (val), isIncomingChatMessage (val)
    -- upvalues: FFlagAppChatScrollToLatest (val)
    local v1

    if FFlagAppChatPerfTracking then
        v1 = #a1.props.itemList

        if #a2.itemList < v1 then
            AppChatPerfTracker.finish(
                AppChatPerfTracker.Events.PaginationMessageList,
                {conversationId = a1.props.conversationId}
            )
        end
    end

    if a1.props.itemList
        and #a1.props.itemList == 0
        and a2.itemList
        and #a2.itemList > 0 then
        a1.initialFetchesAttempted = 0
    end

    if a1.props.itemList
        and a1.props.itemList ~= a2.itemList
        and a1.initialFetchesAttempted < FIntAppChatInitialMessageFetchLimit
        and #a1.props.itemList < FIntAppChatMessageInitialFetchMinMessages
        and a1.props.loadNext then
        a1.initialFetchesAttempted = a1.initialFetchesAttempted + 1
        a1.props.loadNext()
    end

    if a2.conversationId ~= a1.props.conversationId then
        a1.isNearBottom = true
    end

    v1 = a1.getScrollRef()

    if (if v1 == nil then 0 else a1.calculateScrollOffset(v1)) < 64 then
        a1.isNearBottom = true

        if #a1.props.itemList > 0 then
            a1.props.markAsRead()
        end
    end

    if a2.readingMessagesIsEnabled ~= a1.props.readingMessagesIsEnabled
        and a1.props.readingMessagesIsEnabled
        and a1.isNearBottom then
        a1.props.markAsRead()
    end

    if a1.props.scrollToTopOnInitialOsaLoad
        and not a2.scrollToTopOnInitialOsaLoad
        and #a1.props.itemList > 0 then
        local ref = a1.ref

        if ref then
            ref = a1.ref.current
        end

        if ref and ref.scrollToEnd then
            task.delay(
                FIntAppChatOsaAutoScrollDelayMs / 1000,
                function() -- Line: 486; upvalues: FFlagAppChatGuardOsaScrollToIndex (upval), a1 (val), ref (val)
                    if not FFlagAppChatGuardOsaScrollToIndex then
                        ref:scrollToIndex({animated = false, index = #a1.props.itemList})
                        return
                    end

                    local current = a1.ref.current
                    local v1 = #a1:getRenderedItemList()

                    if current ~= nil and v1 > 0 then
                        current:scrollToIndex({animated = false, index = v1})
                    end
                end
            )
        end
    end

    if a1.props.itemList and not a1.lastIncomingChatMessageId then
        a1.lastIncomingChatMessageId = getLastMessageWithFilter(a1.props.itemList, isIncomingChatMessage)
    end

    if FFlagAppChatScrollToLatest then
        a1.connectScrolledAwayListener()
    end
end

function v1.didMount(a1)
    -- Line: 510
    -- upvalues: FIntAppChatMessageInitialFetchMinMessages (val), FFlagAppChatScrollToLatest (val)
    if #a1.props.itemList < FIntAppChatMessageInitialFetchMinMessages and a1.props.loadNext then
        a1.props.loadNext()
    end

    a1.isNearBottom = true
    local v1 = a1.getScrollRef()

    if v1 ~= nil then
        v1.Selectable = false
    end

    if FFlagAppChatScrollToLatest then
        if a1.props.scrollToLatestRef then
            a1.props.scrollToLatestRef.current = a1.scrollToLatest
        end

        a1.connectScrolledAwayListener()
    end
end

function v1.willUnmount(a1) -- Line: 527; upvalues: FFlagAppChatPerfTracking (val), FFlagAppChatScrollToLatest (val)
    if FFlagAppChatPerfTracking and a1._scrollIntervalTracker then
        a1._scrollIntervalTracker.cleanup()
    end

    if FFlagAppChatScrollToLatest then
        local scrollToLatestRef = a1.props.scrollToLatestRef

        if scrollToLatestRef and scrollToLatestRef.current == a1.scrollToLatest then
            scrollToLatestRef.current = nil
        end

        a1.disconnectScrolledAwayListener()
    end

    a1.focusNavigationService:teardown()
end

function v1:getRenderedItemList() -- Line: 541
    local v1
    local v2 = {}
    local startIndex = self.state.startIndex

    if startIndex ~= 1 then
        v1 = self.getScrollRef()

        if (if v1 == nil then 0 else self.calculateScrollOffset(v1)) < 128 then
            startIndex = 1
        end
    end

    if startIndex ~= 1 then
        local v3 = self.props.itemList[1]
        local firstItem = self.state.firstItem

        if v3 == nil or firstItem == nil then
            v1 = false
        elseif v3.stable_key == nil then
            v1 = false

            if v3.messageId ~= nil then
                v1 = v3.messageId == firstItem.messageId
            end
        else
            v1 = true

            if v3.stable_key ~= firstItem.stable_key then
                v1 = false

                if v3.messageId ~= nil then
                    v1 = v3.messageId == firstItem.messageId
                end
            end
        end

        if not v1 then
            table.move(self.props.itemList, startIndex, #self.props.itemList, 1, v2)
            return v2
        end
    end

    return self.props.itemList
end

function v1:renderScrollingFrame()
    -- Line: 561
    -- upvalues: Roact (val), BidirectionalFlatList (val), u142 (val), u148 (val)
    -- upvalues: FFlagAppChatGuardOsaScrollToIndex (val), FFlagAppChatRefreshHistoryOnPush (val)
    -- upvalues: GetConversationMessageListStore (val), FFlagAppChatPerfTracking (val), AppChatPerfTracker (val)
    -- upvalues: Promise (val), u160 (val), u154 (val), compareItemData (val)
    local v1 = self:getRenderedItemList()
    local createElement = Roact.createElement
    local v2 = {
        data = v1,
        renderItem = function(a1) -- Line: 566; upvalues: self (val)
            return self.renderItem(a1.item)
        end,
        inverted = true,
        Size = self.props.Size,
        style = {BackgroundTransparency = 1, ScrollBarThickness = 0, Name = "MessageList"},
        contentContainerStyle = {BackgroundTransparency = 1},
        keyExtractor = function(a1, a2) -- Line: 580
            return a1.stable_key or a1.messageId or a2
        end,
        windowSize = u142,
        initialNumToRender = if not self.props.scrollToTopOnInitialOsaLoad then u148 else #v1,
        onScroll = self.onScroll,
        onScrollToIndexFailed = if not FFlagAppChatGuardOsaScrollToIndex then nil else self.onScrollToIndexFailed,
        onEndReached = function()
            -- Line: 590
            -- upvalues: FFlagAppChatRefreshHistoryOnPush (upval), GetConversationMessageListStore (upval), self (val)
            -- upvalues: FFlagAppChatPerfTracking (upval), AppChatPerfTracker (upval), Promise (upval)
            if FFlagAppChatRefreshHistoryOnPush then
                local v1 = GetConversationMessageListStore(false).resumePushHistory(self.props.conversationId)

                if v1 then
                    return v1
                end
            end

            if FFlagAppChatPerfTracking then
                AppChatPerfTracker.start(
                    AppChatPerfTracker.Events.PaginationMessageList,
                    {conversationId = self.props.conversationId}
                )
            end

            self.props.loadNext()

            return Promise.resolve()
        end,
        onEndReachedThreshold = u160,
        onStartReachedThreshold = u154,
        compareItemData = compareItemData,
        scrollEventThrottle = self.props.scrollEventThrottle or 75,
    }
    v2[Roact.Ref] = self.ref
    v2.autoscrollToTopThreshold = 33
    v2.enableAutoscrollToTop = true

    function v2.ListHeaderComponent() -- Line: 614; upvalues: Roact (upval)
        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 10)}
        )
    end

    v2.showDefaultLoadingIndicators = false

    function v2.onContentSizeChange(a1, a2) -- Line: 621; upvalues: self (val); types: a1: number, a2: number
        self:setState({width = a1})
    end

    v2.optimizeInvertedCanvasResize = true
    v2.UNSTABLE_forceSiblingLayoutUpdate = true

    return createElement(BidirectionalFlatList, v2)
end

function v1:renderEmptyMessageList() -- Line: 631; upvalues: Roact (val)
    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = self.props.Size}
    )
end

function v1.render(a1)
    -- Line: 638
    -- upvalues: FFlagAppChatConversationLoadingSkeleton (val), Roact (val), ConversationMessageSkeletonList (val)
    if FFlagAppChatConversationLoadingSkeleton and a1.props.isInitialMessageLoading then
        return Roact.createElement(
            ConversationMessageSkeletonList,
            {size = a1.props.Size}
        )
    end

    if #a1.props.itemList ~= 0 then
        return (a1:renderScrollingFrame())
    end

    return (a1:renderEmptyMessageList())
end

return v1