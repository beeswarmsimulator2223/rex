-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatConversation
-- Decompile time: 133.13 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local memoize = require(Parent.AppCommonLib).memoize
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local CoreGui = ReactFocusNavigation.EngineInterface.CoreGui
local FocusNavigationService = ReactFocusNavigation.FocusNavigationService
local FocusBehaviors = require(Parent.FocusBehaviors)
local UserInputService = game:GetService("UserInputService")
local IXPService = game:GetService("IXPService")
local RoactNavigation = require(Parent.RoactNavigation)
local MessageList = require(script.Parent.MessageList)
local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local ReplyComposeBarContainer = require(script.Parent.ReplyComposeBarContainer)
local MessageReactionPicker = require(script.Parent.MessageReactions.MessageReactionPicker)
local MessageReactionsSheet = require(script.Parent.MessageReactions.MessageReactionsSheet)
local ChatInputBar = if not require(AppChat.Flags.FFlagAppChatNewChatInputBar) then
    require(script.Parent.ChatInputBarDeprecated)
else
    require(script.Parent.ChatInputBar)
local UserTypingIndicator = require(script.Parent.UserTypingIndicator)
local u99 = (require(AppChat.Logger)):new(script.Name)
local withChatPagePadding = require(AppChat.Contexts.ChatPagePadding.withChatPagePadding)

require(AppChat.Models.ConversationChannels)

local StatusCodes = require(Parent.Http).StatusCodes
local DateTime = require(Parent.Time).DateTime
local ChatConversationMoreMenu = require(script.Parent.ChatConversationMoreMenu)
local KeyboardOffsetEventHandler = require(script.Parent.KeyboardOffsetEventHandler)
local GlobalLongPressSignal = require(script.Parent.Utils.GlobalLongPressSignal)
local ScrollToLatestButton = require(script.Parent.ScrollToLatest.ScrollToLatestButton)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatScrollToLatest = require(AppChat.Flags.FFlagAppChatScrollToLatest)
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)
local SmartSuggestionsChipRowContainer = require(script.Parent.SmartSuggestions.SmartSuggestionsChipRowContainer)
local FFlagAppChatSmartSuggestions = require(AppChat.Flags.FFlagAppChatSmartSuggestions)
local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionsSheetStore = require(AppChat.Stores.GetMessageReactionsSheetStore)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local ConversationExitType = require(AppChat.Analytics.Enums.ConversationExitType)
local SendMessageError = require(AppChat.Analytics.Enums.SendMessageError)
local withRoactChatAnalytics = require(AppChat.LegacyAnalytics.withRoactChatAnalytics)
local connectTelemetry = require(AppChat.Telemetry.connectTelemetry)
local ChatConversationTelemetryEvents = require(script.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local u207 = game:DefineFastFlag("AppChatNewChatInputBarIxpEnabled", false)
local u213 = game:DefineFastString("AppChatNewChatInputBarIxpLayer", "")
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local ConversationTopModalContainer = require(script.Parent.ConversationTopModalContainer)
local ConversationBottomModalContainer = require(script.Parent.ConversationModal.ConversationBottomModalContainer)
local v1 = Roact.PureComponent:extend("ChatConversation")
v1.defaultProps = {
    topBarHeight = 0,
    conversationId = nil,
    conversationTitle = nil,
    itemList = {},
    inputBoxRef = nil,
    wideMode = false,
    getOlderMessages = function() -- Line: 76
    end,
    isDebugEnabled = false,
    sendMessage = function() -- Line: 78
    end,
    navigateToToast = function() -- Line: 79
    end,
    markConversationAsRead = function() -- Line: 80
    end,
    postTypingStatus = function() -- Line: 81
    end,
    navigateBack = function() -- Line: 82
    end,
    openViewProfile = function() -- Line: 83
    end,
    updateConversationTitle = function() -- Line: 84
    end,
    openGameDetailsPage = function() -- Line: 85
    end,
    navigateToSquadLobby = function() -- Line: 86
    end,
    onChatInputBarReady = function() -- Line: 87
    end,
    viewProfileOnAvatarPressed = true,
    chatInputPlaceholder = "Say something",
    usersTyping = {},
    invalidMessageTypeText = "PLACEHOLDER This message could not be displayed",
    messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
    messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
    newText = "New",
    networkErrorText = "PLACEHOLDER There was a network error, please try again later",
    unknownUserText = "PLACEHOLDER unknown user",
    oneUserTyping = "PLACEHOLDER {DISPLAY_NAME} is typing...",
    twoUsersTyping = "PLACEHOLDER {DISPLAY_NAME_1} and {DISPLAY_NAME_2} are typing...",
    severalUsersTyping = "PLACEHOLDER Several users are typing...",
    bottomModalText = "PLACEHOLDER At this time, Chat is not available with this user.",
    readingMessagesIsEnabled = true,
    onConversationUnmount = function() -- Line: 102
    end,
    chatIsVisible = true,
    moreMenuEnabled = false,
    keyboardOffset = nil,
    replyingToMessageId = nil,
    shouldShowChatInputBar = true,
    shouldDisableChatInputBar = false,
    shouldShowLegacyBottomModal = false,
    telemetry = {
        emit = function() -- Line: 112
        end,
    },
    scrollToTopOnInitialOsaLoad = false,
    isInitialMessageLoading = false,
    displayNamesAvailable = true,
    shouldHideMoreMenuButton = false,
}

function v1.init(a1)
    -- Line: 120
    -- upvalues: Roact (val), FFlagAppChatEnableReactions (val), UserInputService (val), memoize (val), u99 (val)
    -- upvalues: FFlagAppChatPerfTracking (val), FFlagAppChatMessageTTIMilestones (val), AppChatPerfTracker (val)
    -- upvalues: StatusCodes (val), SendMessageError (val), ChatConversationTelemetryEvents (val), DateTime (val)
    -- upvalues: ConversationExitType (val), GetReplyingToStore (val), GlobalLongPressSignal (val)
    -- upvalues: FocusNavigationService (val), CoreGui (val)
    a1.state = {
        inputBarHeight = 0,
        keyboardOffset = 0,
        conversationBannerHeight = 0,
        messageListHeight = 0,
        bottomModalHeight = 0,
        tooltipText = "",
    }
    local inputBoxRef = a1.props.inputBoxRef or Roact.createRef()
    a1.inputBoxRef = inputBoxRef
    a1.inputBarRef = Roact.createRef()
    a1.conversationViewRef = Roact.createRef()
    a1.messageListRef = Roact.createRef()
    a1.messageAreaRef = if not FFlagAppChatEnableReactions then nil else Roact.createRef()
    a1.scrollToLatestRef = {}

    function a1.onScrolledAwayFromLatestChanged(a1_2)
        -- Line: 141
        -- upvalues: a1 (val), Roact (upval)
        -- types: a1_2: boolean
        local conversationId = if not a1_2 then nil else a1.props.conversationId

        if a1.isMounted == false then
            return
        end

        a1:setState(function(a1) -- Line: 148; upvalues: conversationId (val), Roact (upval)
            if a1.scrolledAwayFromLatestConversationId == conversationId then
                return nil
            end

            return {
                scrolledAwayFromLatestConversationId = if conversationId == nil then Roact.None else conversationId,
            }
        end)
    end

    function a1.onScrollToLatestActivated() -- Line: 158; upvalues: a1 (val)
        local current = a1.scrollToLatestRef.current

        if current then
            current()
        end

        if a1.focusNavigationService.focusedGuiObject:getValue() ~= nil then
            local v1 = a1.inputBarRef:getValue()

            if v1 then
                a1.focusNavigationService:focusGuiObject(v1)
            end
        end
    end

    function a1.getKeyboardOffset() -- Line: 173; upvalues: UserInputService (upval), a1 (val)
        if UserInputService.OnScreenKeyboardVisible
            and a1.inputBoxRef:getValue()
            and a1.inputBoxRef:getValue():IsFocused() then
            if a1.props.keyboardOffset ~= nil then
                return a1.props.keyboardOffset
            end

            local v1 = a1.conversationViewRef:getValue()

            if v1 then
                return v1.AbsolutePosition.Y + v1.AbsoluteSize.Y
                    - UserInputService.OnScreenKeyboardPosition.Y
            end
        end

        return 0
    end

    function a1.updateKeyboardOffset() -- Line: 196; upvalues: a1 (val)
        if not a1.isMounted then
            return
        end

        local v1 = a1.getKeyboardOffset()

        if a1.state.keyboardOffset ~= v1 then
            a1:setState({keyboardOffset = v1})
        end
    end

    function a1.onKeyboardOffsetChanged(a1_2) -- Line: 208; upvalues: a1 (val)
        if not a1.isMounted then
            return
        end

        if not a1.inputBoxRef:getValue() or not a1.inputBoxRef:getValue():IsFocused() then
            a1_2 = 0
        end

        if a1.state.keyboardOffset ~= a1_2 then
            a1:setState({keyboardOffset = a1_2})
        end
    end

    function a1.clearKeyboardOffset() -- Line: 225; upvalues: a1 (val)
        a1:setState({keyboardOffset = 0})
    end

    a1.loadNext = memoize(function(a1_2, a2) -- Line: 231; upvalues: a1 (val)
        return function() -- Line: 232; upvalues: a1_2 (val), a2 (val), a1 (upval)
            local v1 = a1_2(a2)

            if v1 then
                v1:catch(function() -- Line: 235; upvalues: a1 (upval)
                    a1.showNetworkErrorToast()
                end)
            end
        end
    end)
    a1.markAsRead = memoize(function(a1_2, a2) -- Line: 242; upvalues: a1 (val)
        return function() -- Line: 243; upvalues: a1 (upval), a1_2 (val), a2 (val)
            if a1.props.readingMessagesIsEnabled then
                a1_2(a2)
            end
        end
    end)

    function a1.showNetworkErrorToast() -- Line: 250; upvalues: a1 (val)
        a1.props.navigateToToast({toastProps = {toastContent = {toastTitle = a1.props.networkErrorText}}})
    end

    a1.onSendChat = memoize(function(a1_2, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 261
        -- upvalues: u99 (upval), FFlagAppChatPerfTracking (upval), FFlagAppChatMessageTTIMilestones (upval)
        -- upvalues: AppChatPerfTracker (upval), a1 (val), StatusCodes (upval), SendMessageError (upval)
        -- upvalues: ChatConversationTelemetryEvents (upval), DateTime (upval)
        return function(a1_3)
            -- Line: 271
            -- upvalues: a5 (val), u99 (upval), a2 (ref), a6 (val), a4 (val), a7 (val), FFlagAppChatPerfTracking (upval)
            -- upvalues: FFlagAppChatMessageTTIMilestones (upval), AppChatPerfTracker (upval), a1 (upval), a1_2 (val)
            -- upvalues: StatusCodes (upval), a3 (val), SendMessageError (upval), a8 (val)
            -- upvalues: ChatConversationTelemetryEvents (upval), DateTime (upval)
            local u106, v1, v2

            if a5 and a5.source == "friends" then
                u99:info("Creating a conversation for friend conversation {} via onSendChat", a2)

                v1, v2 = a6(a2, a4):await()

                if v1 and v2 then
                    u99:debug("Created conversation {} for friend conversation {} via onSendChat", v2.id, a2)

                    a2 = v2.id
                    a7(v2.id)
                    u99:info("Sending message '{}' to conversationId {} via onSendChat", a1_3, a2)

                    if FFlagAppChatPerfTracking then
                        if not FFlagAppChatMessageTTIMilestones then
                            AppChatPerfTracker.start(
                                AppChatPerfTracker.Events.MessageSendToPendingRender,
                                {conversationId = tostring(a2)}
                            )

                            AppChatPerfTracker.start(
                                AppChatPerfTracker.Events.MessageSendToFinalRender,
                                {conversationId = tostring(a2)}
                            )
                        else
                            AppChatPerfTracker.start(
                                AppChatPerfTracker.Events.MessageSendTTI,
                                {conversationId = tostring(a2)}
                            )
                        end
                    end

                    v1 = nil

                    if a1.props.replyingToMessageId then
                        v1 = {id = a1.props.replyingToMessageId}
                    end

                    v2 = a1_2(a2, a1_3, v1)

                    if v2 then
                        v2:andThen(function(a1_2)
                            -- Line: 314
                            -- upvalues: StatusCodes (upval), a1 (upval), a3 (upval), a2 (upval)
                            if a1_2 and a1_2.StatusCode == StatusCodes.CONFLICT then
                                a1.showNetworkErrorToast()
                                return
                            end

                            if a3 then
                                a3(a2)
                            end
                        end)
                    elseif a3 then
                        a3(a2)
                    end

                    a1.closeReplying()

                    u106 = {}
                    u106.messageSentResult = SendMessageError.OtherFailure
                    u106.recipientIds = a1.props.recipientIdsSerialized

                    if not v2 then
                        a8.emit(ChatConversationTelemetryEvents.ConversationMessageSent, u106)
                        return
                    end

                    ;(v2:andThen(function(a1_2)
                        -- Line: 338
                        -- upvalues: SendMessageError (upval), StatusCodes (upval), DateTime (upval), a8 (upval)
                        -- upvalues: ChatConversationTelemetryEvents (upval), a1 (upval)
                        local NoResponse
                        local id = nil
                        local id_2 = nil
                        local sender_user_id = nil
                        local v1 = nil
                        local v2 = nil
                        local StatusCode = a1_2 and a1_2.StatusCode

                        if not a1_2 then
                            NoResponse = SendMessageError.NoResponse
                        elseif StatusCode == StatusCodes.CONFLICT then
                            NoResponse = SendMessageError.Conflict
                        elseif not a1_2.responseBody then
                            NoResponse = SendMessageError.NoResponseBody
                        elseif not a1_2.responseBody.messages
                            or #a1_2.responseBody.messages == 0 then
                            NoResponse = SendMessageError.NoMessages
                        elseif a1_2.responseBody.messages[1].status then
                            NoResponse = a1_2.responseBody.messages[1].status
                            id = a1_2.responseBody.messages[1].id

                            if a1_2.responseBody.messages[1].replies_to then
                                local replies_to = a1_2.responseBody.messages[1].replies_to
                                id_2 = replies_to.id
                                sender_user_id = replies_to.sender_user_id
                                v1 = tostring((DateTime.fromIsoDate(replies_to.created_at)).dateTime)
                                v2 = if not replies_to.content then nil else #replies_to.content
                            end
                        else
                            NoResponse = SendMessageError.NoMessageStatus
                        end

                        a8.emit(
                            ChatConversationTelemetryEvents.ConversationMessageSent,
                            {
                                messageSentResult = NoResponse,
                                messageId = id,
                                recipientIds = a1.props.recipientIdsSerialized,
                                targetMessageId = id_2,
                                targetMessageSenderId = sender_user_id,
                                targetMessageSentAt = v1,
                                targetMessageLength = v2,
                            }
                        )
                    end)):catch(function()
                        -- Line: 388
                        -- upvalues: a8 (upval), ChatConversationTelemetryEvents (upval), u106 (val)
                        a8.emit(ChatConversationTelemetryEvents.ConversationMessageSent, u106)
                    end)

                    return
                end

                u99:error("Could not create conversation. Error: {}", (tostring(v2)))

                return
            end

            u99:info("Sending message '{}' to conversationId {} via onSendChat", a1_3, a2)

            if FFlagAppChatPerfTracking then
                if not FFlagAppChatMessageTTIMilestones then
                    AppChatPerfTracker.start(
                        AppChatPerfTracker.Events.MessageSendToPendingRender,
                        {conversationId = tostring(a2)}
                    )

                    AppChatPerfTracker.start(
                        AppChatPerfTracker.Events.MessageSendToFinalRender,
                        {conversationId = tostring(a2)}
                    )
                else
                    AppChatPerfTracker.start(
                        AppChatPerfTracker.Events.MessageSendTTI,
                        {conversationId = tostring(a2)}
                    )
                end
            end

            v1 = nil

            if a1.props.replyingToMessageId then
                v1 = {id = a1.props.replyingToMessageId}
            end

            v2 = a1_2(a2, a1_3, v1)

            if v2 then
                v2:andThen(function(a1_2)
                    -- Line: 314
                    -- upvalues: StatusCodes (upval), a1 (upval), a3 (upval), a2 (upval)
                    if a1_2 and a1_2.StatusCode == StatusCodes.CONFLICT then
                        a1.showNetworkErrorToast()
                        return
                    end

                    if a3 then
                        a3(a2)
                    end
                end)
            elseif a3 then
                a3(a2)
            end

            a1.closeReplying()

            u106 = {}
            u106.messageSentResult = SendMessageError.OtherFailure
            u106.recipientIds = a1.props.recipientIdsSerialized

            if not v2 then
                a8.emit(ChatConversationTelemetryEvents.ConversationMessageSent, u106)
                return
            end

            ;(v2:andThen(function(a1_2)
                -- Line: 338
                -- upvalues: SendMessageError (upval), StatusCodes (upval), DateTime (upval), a8 (upval)
                -- upvalues: ChatConversationTelemetryEvents (upval), a1 (upval)
                local NoResponse
                local id = nil
                local id_2 = nil
                local sender_user_id = nil
                local v1 = nil
                local v2 = nil
                local StatusCode = a1_2 and a1_2.StatusCode

                if not a1_2 then
                    NoResponse = SendMessageError.NoResponse
                elseif StatusCode == StatusCodes.CONFLICT then
                    NoResponse = SendMessageError.Conflict
                elseif not a1_2.responseBody then
                    NoResponse = SendMessageError.NoResponseBody
                elseif not a1_2.responseBody.messages or #a1_2.responseBody.messages == 0 then
                    NoResponse = SendMessageError.NoMessages
                elseif a1_2.responseBody.messages[1].status then
                    NoResponse = a1_2.responseBody.messages[1].status
                    id = a1_2.responseBody.messages[1].id

                    if a1_2.responseBody.messages[1].replies_to then
                        local replies_to = a1_2.responseBody.messages[1].replies_to
                        id_2 = replies_to.id
                        sender_user_id = replies_to.sender_user_id
                        v1 = tostring((DateTime.fromIsoDate(replies_to.created_at)).dateTime)
                        v2 = if not replies_to.content then nil else #replies_to.content
                    end
                else
                    NoResponse = SendMessageError.NoMessageStatus
                end

                a8.emit(
                    ChatConversationTelemetryEvents.ConversationMessageSent,
                    {
                        messageSentResult = NoResponse,
                        messageId = id,
                        recipientIds = a1.props.recipientIdsSerialized,
                        targetMessageId = id_2,
                        targetMessageSenderId = sender_user_id,
                        targetMessageSentAt = v1,
                        targetMessageLength = v2,
                    }
                )
            end)):catch(function()
                -- Line: 388
                -- upvalues: a8 (upval), ChatConversationTelemetryEvents (upval), u106 (val)
                a8.emit(ChatConversationTelemetryEvents.ConversationMessageSent, u106)
            end)
        end
    end)
    a1.onSendBtnClicked = memoize(function(a1) -- Line: 395; upvalues: ChatConversationTelemetryEvents (upval)
        return function(a1_2)
            -- Line: 398
            -- upvalues: a1 (val), ChatConversationTelemetryEvents (upval)
            -- types: a1_2: string?
            a1.emit(
                ChatConversationTelemetryEvents.ConversationSendBtnClicked,
                {sendBtnClickResult = a1_2}
            )
        end
    end)

    function a1.isMoreMenuEnabled() -- Line: 405; upvalues: a1 (val)
        return a1.props.moreMenuEnabled
    end

    a1.reportInputBarReady = if not FFlagAppChatPerfTracking then
        nil
    else
        function(a1_2) -- Line: 410; upvalues: a1 (val); types: a1_2: number
            if a1.props.onChatInputBarReady
                and a1.props.shouldShowChatInputBar
                and a1_2 > 0 then
                a1.props.onChatInputBarReady()
            end
        end

    function a1.onHeightChanged(a1_2) -- Line: 417; upvalues: FFlagAppChatPerfTracking (upval), a1 (val)
        if FFlagAppChatPerfTracking then
            a1.reportInputBarReady(a1_2.AbsoluteSize.Y)
        end

        a1:setState(function(a1, a2) -- Line: 422; upvalues: a1_2 (val)
            if a1_2.AbsoluteSize.Y ~= a1.inputBarHeight then
                return {inputBarHeight = a1_2.AbsoluteSize.Y}
            end

            return {}
        end)
    end

    a1.lastTypingRequest = 0

    function a1.chatInputTextChanged() -- Line: 432; upvalues: a1 (val)
        if a1.props.conversation and a1.props.conversation.source == "friends" then
            return
        end

        local v1 = tick()

        if 3 <= v1 - a1.lastTypingRequest then
            a1.lastTypingRequest = v1
            a1.props.postTypingStatus(a1.props.conversationId, true)
        end
    end

    a1.exitTypeForAnalytics = ConversationExitType.Default

    function a1.fireAnalyticsEventOnUnmount() -- Line: 447; upvalues: a1 (val), ConversationExitType (upval)
        a1.props.onConversationUnmount(a1.exitTypeForAnalytics)

        a1.exitTypeForAnalytics = ConversationExitType.Default
    end

    function a1.closeKeyboard() -- Line: 454; upvalues: a1 (val)
        if a1.inputBoxRef:getValue() then
            a1.inputBoxRef:getValue():ReleaseFocus()
        end
    end

    function a1.closeReplying() -- Line: 460; upvalues: GetReplyingToStore (upval)
        GetReplyingToStore(false).clear()
    end

    function a1.onPointerInput() -- Line: 463; upvalues: GlobalLongPressSignal (upval), a1 (val)
        GlobalLongPressSignal.dismiss()
        a1.closeKeyboard()
    end

    function a1.onSizeChange() -- Line: 468; upvalues: a1 (val)
        a1.updateKeyboardOffset()
    end

    function a1.calculateScrollOffset(a1) -- Line: 472; types: a1: userdata
        local Y = a1.CanvasPosition.Y
        local Y_2 = a1.AbsoluteCanvasSize.Y
        local Y_3 = a1.AbsoluteWindowSize.Y

        return Y_2 - Y - Y_3
    end

    function a1.setBannerHeight(a1_2) -- Line: 479; upvalues: a1 (val)
        a1:setState({conversationBannerHeight = a1_2})
    end

    function a1.setBottomModalHeight(a1_2) -- Line: 485; upvalues: a1 (val)
        a1:setState({bottomModalHeight = a1_2})
    end

    function a1.onMessageListSizeChange(a1_2) -- Line: 491; upvalues: a1 (val)
        a1:setState({messageListHeight = a1_2.AbsoluteSize.Y})
    end

    a1.focusNavigationService = FocusNavigationService.new(CoreGui)
end

function v1.didMount(a1)
    -- Line: 499
    -- upvalues: FFlagAppChatConsoleFocusFixes (val), FocusBehaviors (val), u207 (val), IXPService (val), u213 (val)
    -- upvalues: FFlagAppChatEnableReactions (val), GetEmojiSetsStore (val)
    a1.isMounted = true
    a1.markAsRead(a1.props.markConversationAsRead, a1.props.conversationId)()

    local v1 = a1.conversationViewRef:getValue()
    local v2 = a1.inputBarRef:getValue()

    a1.focusNavigationService:registerFocusBehavior(v1, if not FFlagAppChatConsoleFocusFixes then FocusBehaviors.mostRecentOrDefault(v2) else FocusBehaviors.default(v2))

    if not a1.props.wideMode
        and a1.focusNavigationService.focusedGuiObject:getValue() ~= nil then
        a1.focusNavigationService:focusGuiObject(v2)
    end

    if u207 and a1.props.shouldShowChatInputBar then
        IXPService:LogFlagLinkedUserLayerExposure(u213)
    end

    if FFlagAppChatEnableReactions then
        GetEmojiSetsStore(false).getAndFetchEmojiSets()
    end
end

function v1.willUpdate(a1, a2, a3)
    -- Line: 523
    -- upvalues: FFlagAppChatEnableReactions (val), GetMessageReactionsSheetStore (val)
    if a2.chatIsVisible ~= a1.props.chatIsVisible and not a2.chatIsVisible then
        a1.closeKeyboard()

        if FFlagAppChatEnableReactions then
            GetMessageReactionsSheetStore(false).closeSheet()
        end
    end
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 532
    -- upvalues: FFlagAppChatConsoleFocusFixes (val), FFlagAppChatPerfTracking (val), FFlagAppChatScrollToLatest (val)
    -- upvalues: Roact (val), FFlagAppChatEnableReactions (val), GetEmojiSetsStore (val)
    -- upvalues: GetMessageReactionsSheetStore (val)
    local v1, v2

    if a1.props.wideMode and a1.props.navigation.getParam("navigatedWithFocus") then
        v1 = a1.inputBarRef:getValue()
        a1.props.navigation.setParams({navigatedWithFocus = false})
        a1.focusNavigationService:focusGuiObject(v1)
    end

    if FFlagAppChatConsoleFocusFixes and a2.conversationId == a1.props.conversationId then
        local replyingToMessageId = a2.replyingToMessageId
        local replyingToMessageId_2 = a1.props.replyingToMessageId

        if replyingToMessageId_2 ~= nil
            and replyingToMessageId_2 ~= replyingToMessageId
            and a1.focusNavigationService.focusedGuiObject:getValue() ~= nil then
            v2 = a1.inputBarRef:getValue()

            if v2 then
                a1.focusNavigationService:focusGuiObject(v2)
            end
        end
    end

    if a2.conversationId ~= a1.props.conversationId then
        if FFlagAppChatPerfTracking then
            a1.reportInputBarReady(a1.state.inputBarHeight)
        end

        if a1.inputBoxRef:getValue() then
            v1 = a1.inputBoxRef:getValue()
            v1.Text = ""

            a1.inputBoxRef:getValue():ReleaseFocus()
        end

        a1.closeReplying()

        if FFlagAppChatScrollToLatest then
            local conversationId = a2.conversationId
            a1:setState(function(a1) -- Line: 571; upvalues: conversationId (val), Roact (upval)
                if a1.scrolledAwayFromLatestConversationId == conversationId then
                    return {scrolledAwayFromLatestConversationId = Roact.None}
                end

                return nil
            end)
        end

        a1.markAsRead(a1.props.markConversationAsRead, a1.props.conversationId, false)()

        if FFlagAppChatEnableReactions then
            GetEmojiSetsStore(false).getAndFetchEmojiSets()
            GetMessageReactionsSheetStore(false).closeSheet()
        end
    end

    if FFlagAppChatPerfTracking and a2.shouldShowChatInputBar ~= a1.props.shouldShowChatInputBar then
        a1.reportInputBarReady(a1.state.inputBarHeight)
    end

    local messageListRef = a1.messageListRef
        and a1.messageListRef.current and a1.messageListRef.current._listRef
    local _scrollRef = messageListRef
        and messageListRef._scrollRef and messageListRef._scrollRef.getNativeScrollRef()
    v2 = a1.state.messageListHeight - a3.messageListHeight

    if messageListRef and _scrollRef and a3.messageListHeight ~= 0 and v2 ~= 0 then
        local v3 = a1.calculateScrollOffset(_scrollRef._nativeRef.current)

        if v3 <= 0 then
            return
        end

        messageListRef:scrollToOffset({offset = v3 + v2})
    end
end

function v1.willUnmount(a1)
    -- Line: 621
    -- upvalues: FFlagAppChatEnableReactions (val), GetMessageReactionsSheetStore (val)
    a1.fireAnalyticsEventOnUnmount()
    a1.closeReplying()

    if FFlagAppChatEnableReactions then
        GetMessageReactionsSheetStore(false).closeSheet()
    end

    a1.keyboardConnections = {}
    a1.isMounted = false

    a1.focusNavigationService:teardown()
end

function v1.render(a1)
    -- Line: 632
    -- upvalues: FFlagAppChatScrollToLatest (val), SignalsMigrationConfig (val), Roact (val), AppChat (val)
    -- upvalues: ScrollToLatestButton (val), withRoactChatAnalytics (val), withStyle (val), withChatPagePadding (val)
    -- upvalues: KeyboardOffsetEventHandler (val), FFlagAppChatEnableReactions (val), MessageReactionsSheet (val)
    -- upvalues: MessageReactionPicker (val), ConversationTopModalContainer (val), MessageList (val)
    -- upvalues: UserTypingIndicator (val), React (val), Foundation (val), FFlagAppChatSmartSuggestions (val)
    -- upvalues: SmartSuggestionsChipRowContainer (val), ReplyComposeBarContainer (val), ChatConversationMoreMenu (val)
    -- upvalues: ChatInputBar (val), ConversationBottomModalContainer (val)
    local displayNamesAvailable = false

    if #a1.props.usersTyping > 0 then
        displayNamesAvailable = a1.props.displayNamesAvailable
    end

    local u15 = if not a1.props.conversation then
        false
    else
        a1.props.conversation.source == "friends"
    local u24 = "MessageList" .. tostring(a1.props.conversationId)
    local onScrolledAwayFromLatestChanged = if not FFlagAppChatScrollToLatest then
        nil
    else
        a1.onScrolledAwayFromLatestChanged
    local scrollToLatestRef = if not FFlagAppChatScrollToLatest then nil else a1.scrollToLatestRef
    local u109 = if not SignalsMigrationConfig.shouldUseViewRecyclerMessageList
        or a1.props.conversationId == nil then
        nil
    else
        Roact.createElement(
            require(AppChat.Components.MessageListV2.MessageListV2Container),
            {
                conversationId = a1.props.conversationId,
                itemList = a1.props.itemList,
                loadNext = if not u15 then
                    a1.loadNext(a1.props.getOlderMessages, a1.props.conversationId)
                else
                    nil,
                markAsRead = a1.markAsRead(a1.props.markConversationAsRead, a1.props.conversationId),
                closeKeyboard = a1.closeKeyboard,
                onDetailsOpened = a1.closeKeyboard,
                inputBoxRef = a1.inputBoxRef,
                openGameDetailsPage = a1.props.openGameDetailsPage,
                openMomentsDeepLink = a1.props.openMomentsDeepLink,
                openViewProfile = a1.props.openViewProfile,
                viewProfileOnAvatarPressed = a1.props.viewProfileOnAvatarPressed,
                wideMode = a1.props.wideMode,
                isDebugEnabled = a1.props.isDebugEnabled,
                readingMessagesIsEnabled = a1.props.readingMessagesIsEnabled,
                isInitialMessageLoading = a1.props.isInitialMessageLoading,
                openAtStart = a1.props.openMessageListAtStart,
                invalidMessageTypeText = a1.props.invalidMessageTypeText,
                messageDefaultNoticeText = a1.props.messageDefaultNoticeText,
                messageModeratedNoticeText = a1.props.messageModeratedNoticeText,
                messageHiddenNoticeText = a1.props.messageHiddenNoticeText,
                unknownUserText = a1.props.unknownUserText,
                onScrolledAwayFromLatestChanged = onScrolledAwayFromLatestChanged,
                scrollToLatestRef = scrollToLatestRef,
            }
        )
    local u135 = if not FFlagAppChatScrollToLatest
        or a1.props.conversationId == nil
            or a1.state.scrolledAwayFromLatestConversationId ~= a1.props.conversationId then
        nil
    else
        Roact.createElement(
            ScrollToLatestButton,
            {
                conversationId = a1.props.conversationId,
                messageListVersion = if u109 == nil then "legacy" else "viewRecycler",
                onActivated = a1.onScrollToLatestActivated,
            }
        )

    return withRoactChatAnalytics(function(a1_2)
        -- Line: 689
        -- upvalues: withStyle (upval), withChatPagePadding (upval), a1 (val), Roact (upval)
        -- upvalues: KeyboardOffsetEventHandler (upval), FFlagAppChatEnableReactions (upval)
        -- upvalues: MessageReactionsSheet (upval), MessageReactionPicker (upval), ConversationTopModalContainer (upval)
        -- upvalues: u109 (val), u24 (val), MessageList (upval), u15 (val), onScrolledAwayFromLatestChanged (val)
        -- upvalues: scrollToLatestRef (val), u135 (val), displayNamesAvailable (val), UserTypingIndicator (upval)
        -- upvalues: React (upval), Foundation (upval), FFlagAppChatSmartSuggestions (upval)
        -- upvalues: SmartSuggestionsChipRowContainer (upval), ReplyComposeBarContainer (upval)
        -- upvalues: ChatConversationMoreMenu (upval), ChatInputBar (upval), ConversationBottomModalContainer (upval)
        return withStyle(function(a1_3)
            -- Line: 690
            -- upvalues: withChatPagePadding (upval), a1 (upval), Roact (upval), KeyboardOffsetEventHandler (upval)
            -- upvalues: FFlagAppChatEnableReactions (upval), MessageReactionsSheet (upval)
            -- upvalues: MessageReactionPicker (upval), ConversationTopModalContainer (upval), u109 (upval), u24 (upval)
            -- upvalues: MessageList (upval), u15 (upval), onScrolledAwayFromLatestChanged (upval)
            -- upvalues: scrollToLatestRef (upval), u135 (upval), displayNamesAvailable (upval)
            -- upvalues: UserTypingIndicator (upval), React (upval), Foundation (upval)
            -- upvalues: FFlagAppChatSmartSuggestions (upval), SmartSuggestionsChipRowContainer (upval)
            -- upvalues: ReplyComposeBarContainer (upval), ChatConversationMoreMenu (upval), ChatInputBar (upval)
            -- upvalues: a1_2 (val), ConversationBottomModalContainer (upval)
            return withChatPagePadding(function(a1_4)
                -- Line: 691
                -- upvalues: a1 (upval), Roact (upval), a1_3 (val), KeyboardOffsetEventHandler (upval)
                -- upvalues: FFlagAppChatEnableReactions (upval), MessageReactionsSheet (upval)
                -- upvalues: MessageReactionPicker (upval), ConversationTopModalContainer (upval), u109 (upval)
                -- upvalues: u24 (upval), MessageList (upval), u15 (upval), onScrolledAwayFromLatestChanged (upval)
                -- upvalues: scrollToLatestRef (upval), u135 (upval), displayNamesAvailable (upval)
                -- upvalues: UserTypingIndicator (upval), React (upval), Foundation (upval)
                -- upvalues: FFlagAppChatSmartSuggestions (upval), SmartSuggestionsChipRowContainer (upval)
                -- upvalues: ReplyComposeBarContainer (upval), ChatConversationMoreMenu (upval), ChatInputBar (upval)
                -- upvalues: a1_2 (upval), ConversationBottomModalContainer (upval)
                local v1 = nil

                if a1.isMoreMenuEnabled() then
                    v1 = UDim.new(0, (math.max(a1_4.right - 6, 0)))

                    if a1.props.shouldDisableChatInputBar then
                        v1 = UDim.new(0, a1_4.right)
                    end
                end

                local createElement = Roact.createElement
                local v2 = {
                    AutoButtonColor = false,
                    BackgroundColor3 = a1_3.Theme.BackgroundDefault.Color,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = "",
                    Transparency = a1_3.Tokens.Color.None.Transparency,
                }
                v2[Roact.Event.TouchTap] = a1.onPointerInput
                v2[Roact.Event.MouseButton1Down] = a1.onPointerInput
                v2[Roact.Ref] = a1.conversationViewRef
                v2.Selectable = false
                local v3 = {
                    KeyboardOffsetEventHandler = Roact.createElement(
                        KeyboardOffsetEventHandler,
                        {
                            onKeyboardOffsetChanged = a1.onKeyboardOffsetChanged,
                            parentViewRef = a1.conversationViewRef,
                        }
                    ),
                }
                v3.MessageReactionsSheet = if not FFlagAppChatEnableReactions then
                    nil
                else
                    Roact.createElement(MessageReactionsSheet)
                v3.MessageReactionPicker = if not FFlagAppChatEnableReactions then
                    nil
                else
                    Roact.createElement(
                        MessageReactionPicker,
                        {messageAreaRef = a1.messageAreaRef}
                    )
                v3.Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = if not a1.isMoreMenuEnabled() then
                            Enum.HorizontalAlignment.Right
                        else
                            nil,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                )
                v3.ConversationTopModal = Roact.createElement(
                    ConversationTopModalContainer,
                    {
                        layoutOrder = 1,
                        conversationId = a1.props.conversationId,
                        setModalHeight = a1.setBannerHeight,
                    }
                )
                local createElement_6 = Roact.createElement
                local v4 = {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 2}
                v4[Roact.Change.AbsoluteSize] = a1.onMessageListSizeChange
                local Ref = Roact.Ref
                v4[Ref] = if not FFlagAppChatEnableReactions then nil else a1.messageAreaRef
                v4.Size = UDim2.new(1, 0, 1, -a1.state.inputBarHeight - a1.state.keyboardOffset - a1.state.conversationBannerHeight - a1.state.bottomModalHeight)
                local v5 = {MessageListV2 = u109}
                local v6 = u24
                local v7 = false

                if u109 == nil then
                    local createElement_7 = Roact.createElement
                    local v8 = {
                        bottomMargin = 28,
                        Size = UDim2.new(1, 0, 1, 0),
                        conversationId = a1.props.conversationId,
                        isDebugEnabled = a1.props.isDebugEnabled,
                        itemList = a1.props.itemList,
                        loadNext = if not u15 then
                            a1.loadNext(a1.props.getOlderMessages, a1.props.conversationId)
                        else
                            nil,
                        localUserId = a1.props.localUserId,
                        markAsRead = a1.markAsRead(a1.props.markConversationAsRead, a1.props.conversationId),
                        messageListRef = a1.messageListRef,
                        openViewProfile = a1.props.openViewProfile,
                        onDetailsOpened = a1.closeKeyboard,
                        closeKeyboard = a1.closeKeyboard,
                        inputBoxRef = a1.inputBoxRef,
                        wideMode = a1.props.wideMode,
                        viewProfileOnAvatarPressed = a1.props.viewProfileOnAvatarPressed,
                        readingMessagesIsEnabled = a1.props.readingMessagesIsEnabled,
                        invalidMessageTypeText = a1.props.invalidMessageTypeText,
                        messageDefaultNoticeText = a1.props.messageDefaultNoticeText,
                        messageModeratedNoticeText = a1.props.messageModeratedNoticeText,
                        messageHiddenNoticeText = a1.props.messageHiddenNoticeText,
                        unknownUserText = a1.props.unknownUserText,
                        openGameDetailsPage = a1.props.openGameDetailsPage,
                        openMomentsDeepLink = a1.props.openMomentsDeepLink,
                        scrollToTopOnInitialOsaLoad = a1.props.scrollToTopOnInitialOsaLoad,
                        isInitialMessageLoading = a1.props.isInitialMessageLoading,
                        onScrolledAwayFromLatestChanged = onScrolledAwayFromLatestChanged,
                        scrollToLatestRef = scrollToLatestRef,
                    }
                    v7 = createElement_7(MessageList, v8)
                end

                v5[v6] = v7
                v5.ScrollToLatestButton = u135
                v5.UserTypingIndicator = displayNamesAvailable
                    and Roact.createElement(
                        UserTypingIndicator,
                        {
                            ZIndex = 2,
                            height = 28,
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, 0, 1, 0),
                            usersTyping = a1.props.usersTyping,
                            oneUserTyping = a1.props.oneUserTyping,
                            twoUsersTyping = a1.props.twoUsersTyping,
                            severalUsersTyping = a1.props.severalUsersTyping,
                        }
                    )
                v3.MessageListFrame = createElement_6("Frame", v4, v5)
                local createElement_9 = React.createElement
                local View = Foundation.View
                v4 = {
                    LayoutOrder = 3,
                    tag = {
                        ["col size-full-0 auto-y gap-medium padding-y-medium"] = true,
                        ["bg-surface-100"] = a1.props.replyingToMessageId ~= nil,
                    },
                    onAbsoluteSizeChanged = a1.onHeightChanged,
                }
                v4.padding = {left = UDim.new(0, a1_4.left), right = v1}
                v5 = {
                    SmartSuggestionsChipRow = if not FFlagAppChatSmartSuggestions then
                        nil
                    else
                        React.createElement(
                            SmartSuggestionsChipRowContainer,
                            {
                                LayoutOrder = 0,
                                conversationId = a1.props.conversationId,
                                sendMessage = a1.props.sendMessage,
                                sendGameLinkChatMessage = a1.props.sendGameLinkChatMessage,
                            }
                        ),
                }
                v5.ReplyComposeBar = if not a1.props.replyingToMessageId then
                    nil
                else
                    Roact.createElement(
                        ReplyComposeBarContainer,
                        {
                            LayoutOrder = 1,
                            close = a1.closeReplying,
                            inputBoxRef = a1.inputBoxRef,
                        }
                    )
                v5.Divider = if not a1.isMoreMenuEnabled()
                    or a1.props.shouldShowChatInputBar or a1.props.shouldHideMoreMenuButton then
                    nil
                else
                    React.createElement(
                        Foundation.View,
                        {LayoutOrder = 4, tag = "size-full-0 auto-y stroke-standard stroke-default"}
                    )

                if not a1.isMoreMenuEnabled() then
                    v6 = nil
                else
                    v6 = React.createElement(
                        Foundation.View,
                        {LayoutOrder = 2, tag = "size-full-0 row gap-small auto-y align-y-center"},
                        {
                            MoreMenu = if a1.props.shouldHideMoreMenuButton then
                                nil
                            else
                                Roact.createElement(
                                    ChatConversationMoreMenu,
                                    {
                                        layoutOrder = 1,
                                        conversation = a1.props.conversation,
                                        conversationId = a1.props.conversationId,
                                        navigateToSquadLobby = a1.props.navigateToSquadLobby,
                                        showButtonText = not a1.props.shouldShowChatInputBar,
                                        tooltipText = a1.state.tooltipText,
                                    }
                                ),
                            ChatInputBar = if not a1.props.shouldShowChatInputBar then
                                nil
                            else
                                Roact.createElement(
                                    ChatInputBar,
                                    {
                                        LayoutOrder = 2,
                                        onFocusLost = a1.clearKeyboardOffset,
                                        conversationId = a1.props.conversationId,
                                        inputBoxRef = a1.inputBoxRef,
                                        inputBarRef = a1.inputBarRef,
                                        localUserId = a1.props.localUserId,
                                        messageListRef = a1.messageListRef,
                                        onSendChat = a1.onSendChat(a1.props.sendMessage, a1.props.conversationId, a1.props.markConversationAsRead, a1_2, a1.props.conversation, a1.props.createFriendConversation, a1.props.navigateToChatConversation, a1.props.telemetry),
                                        onSendBtnClicked = a1.onSendBtnClicked(a1.props.telemetry),
                                        onTextChanged = a1.chatInputTextChanged,
                                        placeholderText = a1.props.chatInputPlaceholder,
                                        isDisabled = a1.props.shouldDisableChatInputBar,
                                        inputBarDisabledText = a1.props.inputBarDisabledText,
                                        disabledEndTimestampDisplay = a1.props.inputBarDisabledEndTimestampDisplay,
                                        onDisabledInputBarActivated = a1.props.onDisabledInputBarActivated,
                                        moreMenuEnabled = a1.isMoreMenuEnabled(),
                                    }
                                ),
                        }
                    )
                end

                v5.ActionInputContainer = v6
                v5.ChatInputBar = if a1.isMoreMenuEnabled()
                    or not a1.props.shouldShowChatInputBar then
                    nil
                else
                    Roact.createElement(
                        ChatInputBar,
                        {
                            LayoutOrder = 4,
                            onFocusLost = a1.clearKeyboardOffset,
                            conversationId = a1.props.conversationId,
                            inputBoxRef = a1.inputBoxRef,
                            inputBarRef = a1.inputBarRef,
                            localUserId = a1.props.localUserId,
                            messageListRef = a1.messageListRef,
                            onSendChat = a1.onSendChat(a1.props.sendMessage, a1.props.conversationId, a1.props.markConversationAsRead, a1_2, a1.props.conversation, a1.props.createFriendConversation, a1.props.navigateToChatConversation, a1.props.telemetry),
                            onSendBtnClicked = a1.onSendBtnClicked(a1.props.telemetry),
                            onTextChanged = a1.chatInputTextChanged,
                            placeholderText = a1.props.chatInputPlaceholder,
                            isDisabled = a1.props.shouldDisableChatInputBar,
                            inputBarDisabledText = a1.props.inputBarDisabledText,
                            disabledEndTimestampDisplay = a1.props.inputBarDisabledEndTimestampDisplay,
                            onDisabledInputBarActivated = a1.props.onDisabledInputBarActivated,
                            moreMenuEnabled = a1.isMoreMenuEnabled(),
                        }
                    )
                v3.ReplyAndInputContainer = createElement_9(View, v4, v5)
                v3.BottomModal = React.createElement(
                    ConversationBottomModalContainer,
                    {
                        layoutOrder = 5,
                        conversationId = a1.props.conversationId,
                        onHeightChanged = a1.setBottomModalHeight,
                        legacyBottomModalText = a1.props.bottomModalText,
                        shouldShowLegacyBottomModal = a1.props.shouldShowLegacyBottomModal,
                        shouldShowChatInputBar = a1.props.shouldShowChatInputBar,
                    }
                )

                return createElement("TextButton", v2, v3)
            end)
        end)
    end)
end

return connectTelemetry(ChatConversationTelemetryLayer.Context)(RoactNavigation.withNavigation(v1))