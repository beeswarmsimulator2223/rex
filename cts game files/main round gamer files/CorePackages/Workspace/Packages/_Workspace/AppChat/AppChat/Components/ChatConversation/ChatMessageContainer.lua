-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatMessageContainer
-- Decompile time: 204.11 ms

local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local setTimeout = require(Parent.LuauPolyfill).setTimeout
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useNavigation = require(Parent.Navigation).useNavigation
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local Options = require(AppChat.Components.ChatConversation.MessageInteraction.Options)
local OptionsEnum = require(AppChat.Components.ChatConversation.MessageInteraction.OptionsEnum)
local ChatMessageContainerConstants = require(script.Parent.ChatMessageContainerConstants)
local EnumScreens = require(AppChat.EnumScreens)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local GetTextSize = require(Parent.Style).GetTextSize
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Conversation = require(AppChat.Models.Conversation)
local getReplyLabelDescriptor = require(AppChat.Utils.getReplyLabelDescriptor)

require(AppChat.Analytics.EventNames)

local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local Logger = require(script.Parent.Logger)
local NoticeText = require(script.Parent.NoticeText)
local SystemMessage = require(script.Parent.SystemMessage)
local UserProfiles = require(Parent.UserProfiles)
local DataStatus = require(Parent.DataHydration).DataStatus
local useProfileNames = require(AppChat.Hooks.useProfileNames)
local getCombinedNameFromProfileNames = require(AppChat.Users.getCombinedNameFromProfileNames)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local ChatConversationTelemetryEvents = require(AppChat.Components.ChatConversation.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local GlobalLongPressSignal = require(AppChat.Components.ChatConversation.Utils.GlobalLongPressSignal)
local MessageFtuxTooltip_2 = require(script.Parent.MessageFtuxTooltip)
local MessageFtuxTooltip = MessageFtuxTooltip_2.MessageFtuxTooltip
local MessageFtuxTooltipVariant = MessageFtuxTooltip_2.MessageFtuxTooltipVariant
local MessageFtuxTooltipDismissSignal = MessageFtuxTooltip_2.MessageFtuxTooltipDismissSignal
local SwipeDirection = require(AppChat.Enums.SwipeDirection)
local getFFlagDebugAppChat = require(AppChat.Flags.getFFlagDebugAppChat)
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)
local FFlagAppChatMessageModelOnDemand = require(AppChat.Flags.FFlagAppChatMessageModelOnDemand)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local createTelemetryEmitter = require(AppChat.Telemetry.createTelemetryEmitter)
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback
local HapticFeedbackContext = require(AppChat.Utils.HapticFeedback).HapticFeedbackContext
local HapticFeedbackType = require(AppChat.Utils.HapticFeedback).HapticFeedbackType
local useSwipeGesture = require(AppChat.Hooks.useSwipeGesture)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local UserPresence = require(Parent.Foundation).Enums.UserPresence
local FFlagAppChatEnableMessageContextMenu = require(AppChat.Flags.FFlagAppChatEnableMessageContextMenu)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatAlignAvatarToMessageGroupBottom = require(AppChat.Flags.FFlagAppChatAlignAvatarToMessageGroupBottom)
local useDescendantSelected = require(script.Parent.Hooks.useDescendantSelected).useDescendantSelected
local FFlagAppChatDisableLandingPadWhileDescendantSelected = require(AppChat.Flags.FFlagAppChatDisableLandingPadWhileDescendantSelected)
local useSubtreeSelection = if not FFlagAppChatDisableLandingPadWhileDescendantSelected then
    nil
else
    require(script.Parent.Hooks.useSubtreeSelection)
local MessageReactionChip = require(script.Parent.MessageReactions.MessageReactionChip)
local useMessageHasReactions = require(script.Parent.MessageReactions.useMessageHasReactions)
local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local ReactionTelemetryConstants = require(script.Parent.MessageReactions.ReactionTelemetryConstants)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local u279 = game:DefineFastFlag("AppChatEnableRepliesUIIxpEnabled2", false)
local u285 = game:DefineFastString("AppChatEnableRepliesUIIxpLayer1", "Party.ConversationPage")
local u291 = game:DefineFastInt("AppChatMessageLongPressDistanceThreshold", 25)
local MessageModel = require(AppChat.Models.MessageModel)
local u301 = game:DefineFastFlag("AppChatUseSymmetricSwipe", false)
local u307 = game:DefineFastInt("AppChatReplyIconSwipeOffset", 25)
local u313 = UDim2.new(0, 0, 0.5, 0)
local u319 = UDim2.new(1, 0, 0.5, 0)
local u323 = Vector2.new(0, 0.5)
local u327 = Vector2.new(1, 0.5)
local u328 = {
    failed = false,
    filteredForReceivers = false,
    isIncoming = false,
    isNewSender = false,
    parentWidth = 0,
    messageId = "",
    conversationId = "",
    messageTypePaddingOffset = 0,
    moderated = false,
    messageMaxWidth = 0,
    viewProfileOnAvatarPressed = true,
    messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
    messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
    messageHiddenNoticeText = "PLACEHOLDER This message is not available",
    unknownUserKey = "Feature.Chat.Label.UnknownUser",
    isPending = false,
    unitTestTouchEnabled = false,
    Font = Enum.Font.Gotham,
}

function u328.openViewProfile() -- Line: 107; upvalues: Logger (val)
    Logger:warning("openViewProfile was not passed to ChatMessage")
end

function u328.renderMessage() -- Line: 110; upvalues: Logger (val)
    Logger:warning("renderMessage was not passed to ChatMessage")
end

function u328.closeKeyboard() -- Line: 113
end

local u338 = if not getFFlagDebugAppChat() then "Frame" else "TextButton"

function ChatMessageContainer(a1)
    -- Line: 128
    -- upvalues: Cryo (val), u328 (val), MessageModel (val), FFlagAppChatEnableReactions (val), useIsInExperience (val)
    -- upvalues: useMessageHasReactions (val), React (val), FFlagAppChatConsoleFocusFixes (val), useStyle (val)
    -- upvalues: useChatPagePadding (val), Foundation (val), u301 (val), SwipeDirection (val), u313 (val), u319 (val)
    -- upvalues: u307 (val), u323 (val), u327 (val), FFlagAppChatMessageModelOnDemand (val)
    -- upvalues: ChatConversationTelemetryLayer (val), createTelemetryEmitter (val), useTelemetry (val)
    -- upvalues: useTriggerFeedback (val), HapticFeedbackContext (val), HapticFeedbackType (val)
    -- upvalues: GetMessageReactionPickerStore (val), FFlagAppChatDisableLandingPadWhileDescendantSelected (val)
    -- upvalues: useSubtreeSelection (val), useDescendantSelected (val), ReactFocusNavigation (val)
    -- upvalues: GlobalLongPressSignal (val), MessageFtuxTooltipDismissSignal (val), MessageFtuxTooltipVariant (val)
    -- upvalues: ChatConversationTelemetryEvents (val), useNavigation (val), useGetConversationFromId (val)
    -- upvalues: GetReplyingToStore (val), useLocalUserId (val), useSwipeGesture (val), EnumScreens (val)
    -- upvalues: setTimeout (val), u291 (val), UserInputService (val), FFlagAppChatEnableMessageContextMenu (val)
    -- upvalues: ReactionTelemetryConstants (val), ChatMessageContainerConstants (val), OptionsEnum (val)
    -- upvalues: Conversation (val), getReplyLabelDescriptor (val), FFlagAppChatUseUserProfileHydration (val)
    -- upvalues: useProfileNames (val), UserProfiles (val), getCombinedNameFromProfileNames (val), DataStatus (val)
    -- upvalues: useLocalization (val), GetTextSize (val), getFFlagDebugAppChat (val), Options (val)
    -- upvalues: FFlagAppChatAlignAvatarToMessageGroupBottom (val), UserTile (val), LayoutMode (val), UserPresence (val)
    -- upvalues: normalizeFontFace (val), Skeleton (val), MessageFtuxTooltip (val), MessageReactionChip (val)
    -- upvalues: u279 (val), IXPService (val), u285 (val), u338 (val), SystemMessage (val), NoticeText (val)
    local Left, u114, u302, u750, v1, v2
    local u6 = Cryo.Dictionary.join(u328, a1)
    local u13 = if not u6.visibility then
        false
    else
        u6.visibility == MessageModel.VisibilityTypes.Hidden
    local u19 = if not FFlagAppChatEnableReactions then false else not useIsInExperience()
    local u27 = if not FFlagAppChatEnableReactions then false else useMessageHasReactions(u6.messageId)
    local useCallback = React.useCallback
    local v3 = {
        u6.senderUserId,
        if not FFlagAppChatConsoleFocusFixes then nil else u6.openViewProfile,
        if not FFlagAppChatConsoleFocusFixes then nil else u6.viewProfileOnAvatarPressed,
    }
    local u52 = useCallback(
        function() -- Line: 136; upvalues: u6 (val)
            if u6.viewProfileOnAvatarPressed then
                u6.openViewProfile(u6.senderUserId)
            end
        end,
        v3
    )
    local u54 = useStyle()
    local shouldShowName = u6.shouldShowName
    local u58 = useChatPagePadding()
    local u62 = Foundation.Hooks.useTokens()
    local useMemo = React.useMemo
    local v4 = {u6.isIncoming}
    local u76 = useMemo(
        function()
            -- Line: 161
            -- upvalues: u301 (upval), u6 (val), SwipeDirection (upval), Foundation (upval), u313 (upval), u319 (upval)
            -- upvalues: u307 (upval), u323 (upval), u327 (upval)
            if not u301 then
                return {
                    direction = SwipeDirection.Right,
                    iconName = Foundation.Enums.IconName.ArrowThickToRight,
                    messagePosition = u313,
                    iconOffset = u307,
                    iconAnchorPoint = u323,
                }
            end

            local v1 = {}
            local Right = if not u6.isIncoming then
                SwipeDirection.Left
            else
                SwipeDirection.Right
            v1.direction = Right
            local ArrowThickToRight = if not u6.isIncoming then
                Foundation.Enums.IconName.ArrowThickToLeft
            else
                Foundation.Enums.IconName.ArrowThickToRight
            v1.iconName = ArrowThickToRight
            v1.messagePosition = if not u6.isIncoming then u319 else u313
            v1.iconOffset = if not u6.isIncoming then -u307 else u307
            v1.iconAnchorPoint = if not u6.isIncoming then u327 else u323

            return v1
        end,
        v4
    )
    local u83 = nil
    local u87 = React.useRef(nil)
    local u91 = React.useRef(nil)
    local u95 = React.useRef(Vector2.zero)

    if not FFlagAppChatMessageModelOnDemand then
        u114 = useTelemetry(ChatConversationTelemetryLayer.Context)
    else
        local u102 = React.useContext(ChatConversationTelemetryLayer.Context)
        local v5 = {u102}
        u114 = React.useMemo(
            function() -- Line: 199; upvalues: createTelemetryEmitter (upval), u102 (val)
                return createTelemetryEmitter(u102)
            end,
            v5
        )
    end

    local u116 = useTriggerFeedback()
    local u137 = nil
    local u159 = nil
    local u143 = nil
    local u132 = nil
    local u127 = nil

    if FFlagAppChatEnableReactions then
        u127 = React.useRef(false)
        u132 = React.useRef(nil)
        u137 = React.useRef(nil)
        local v6, u142 = React.useState(nil)
        u143 = v6
        local u148 = React.useRef(u6.renderMessage)
        u148.current = u6.renderMessage
        local useCallback_2 = React.useCallback
        local v7 = {u6.conversationId, u6.messageId, u6.isIncoming, u116}
        u159 = useCallback_2(
            function(a1)
                -- Line: 222
                -- upvalues: u137 (ref), u116 (val), HapticFeedbackContext (upval), HapticFeedbackType (upval)
                -- upvalues: GetMessageReactionPickerStore (upval), u6 (val), u148 (val), u142 (val)
                local current

                if (if not u137 then nil else u137.current) == nil then
                    return
                end

                u116(HapticFeedbackContext.Default, HapticFeedbackType.Press)

                ;(GetMessageReactionPickerStore(false)).openPicker({
                    conversationId = u6.conversationId,
                    messageId = u6.messageId,
                    isIncoming = u6.isIncoming,
                    openSource = a1,
                    bubble = current,
                    renderBubble = function() -- Line: 234; upvalues: u148 (upval)
                        return u148.current(nil, nil)
                    end,
                    onShownEnded = function() -- Line: 237; upvalues: u142 (upval)
                        u142(nil)
                    end,
                })

                u142(current.AbsoluteSize.Y)
            end,
            v7
        )
        local useEffect = React.useEffect
        v7 = {u6.messageId}

        useEffect(
            function() -- Line: 244; upvalues: u6 (val), GetMessageReactionPickerStore (upval)
                local messageId = u6.messageId
                return function() -- Line: 246; upvalues: GetMessageReactionPickerStore (upval), messageId (val)
                    GetMessageReactionPickerStore(false).closePickerForMessage(messageId)
                end
            end,
            v7
        )

        local useEffect_2 = React.useEffect
        v7 = {u13, u6.messageId}

        useEffect_2(
            function() -- Line: 251; upvalues: u13 (val), GetMessageReactionPickerStore (upval), u6 (val)
                if u13 then
                    GetMessageReactionPickerStore(false).closePickerForMessage(u6.messageId)
                end
            end,
            v7
        )
    end

    local u182 = u143 ~= nil

    if u127 then
        u127.current = u182
    end

    local v8, v9 = React.useState(false)
    local u191 = v8
    local u196, u197 = React.useState(false)
    local u201, u202 = React.useState(false)
    local u215 = nil
    local u218 = false
    local u223 = nil

    if FFlagAppChatConsoleFocusFixes then
        local v10, v11

        if not FFlagAppChatDisableLandingPadWhileDescendantSelected then
            v10, v11 = useDescendantSelected()
            u215 = v10
            u223 = v11
        else
            local v12
            v11, v12 = useSubtreeSelection()
            v10 = v11
            u223 = v12
            u215 = v10 ~= "none"
            u218 = v10 == "descendant"
        end
    end

    local u243 = nil

    if FFlagAppChatConsoleFocusFixes then
        local u228 = ReactFocusNavigation.useFocusGuiObject()
        v1 = {u91, u228}
        u243 = React.useCallback(
            function() -- Line: 286; upvalues: u91 (val), u228 (val)
                local current = u91.current

                if current then
                    u228(current)
                end
            end,
            v1
        )
    end

    React.useEffect(function() -- Line: 293; upvalues: GlobalLongPressSignal (upval), u202 (val)
        local u5 = GlobalLongPressSignal.dismissed:connect(function() -- Line: 294; upvalues: u202 (upval)
            u202(false)
        end)
        return function() -- Line: 297; upvalues: u5 (val)
            u5:disconnect()
        end
    end)

    local useMemo_3 = React.useMemo
    local v13 = {
        u6.conversationId,
        u6.senderUserId,
        u6.messageId,
        u6.sent,
        u6.content,
        u6.visibility,
    }
    local u269 = useMemo_3(
        function() -- Line: 303; upvalues: u6 (val)
            return {
                conversationId = u6.conversationId,
                targetMessageSenderId = u6.senderUserId,
                targetMessageId = u6.messageId,
                targetMessageSentAt = if not u6.sent then nil else u6.sent.dateTime,
                targetMessageLength = if not u6.content then nil else #u6.content,
                targetMessageVisibility = u6.visibility,
            }
        end,
        v13
    )

    if not FFlagAppChatConsoleFocusFixes then
        v1 = {u196, u13}
        u302 = React.useMemo(
            function() -- Line: 328; upvalues: u13 (val), u196 (val)
                return not u13 and u196
            end,
            v1
        )
    else
        v1 = {u196, u13, u215}
        u302 = React.useMemo(
            function() -- Line: 324; upvalues: u13 (val), u196 (val), u215 (ref)
                return not u13 and (u196 or u215)
            end,
            v1
        )
    end

    local useEffect_4 = React.useEffect
    v1 = {u302, u6.isLastIncomingChatMessage}

    useEffect_4(
        function()
            -- Line: 334
            -- upvalues: u302 (ref), u6 (val), MessageFtuxTooltipDismissSignal (upval)
            -- upvalues: MessageFtuxTooltipVariant (upval)
            if u302 and u6.isLastIncomingChatMessage then
                MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
            end
        end,
        v1
    )

    v1 = {u114, u269}
    local v14 = React.useCallback(
        function() -- Line: 339; upvalues: u114 (ref), ChatConversationTelemetryEvents (upval), u269 (val)
            u114.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconImpression, u269)
        end,
        v1
    )
    local u332 = useNavigation()
    local u336 = useGetConversationFromId(u6.conversationId)
    local u339 = GetReplyingToStore(false)
    local u342 = useLocalUserId()
    local v15 = {u13, u116}
    v13 = React.useCallback(
        function()
            -- Line: 348
            -- upvalues: u13 (val), u116 (val), HapticFeedbackContext (upval), HapticFeedbackType (upval)
            if not u13 then
                u116(HapticFeedbackContext.Default, HapticFeedbackType.Press)
            end
        end,
        v15
    )
    local useCallback_6 = React.useCallback
    local v16 = {u114, u269, u13, u339, u6.messageId}
    local u388 = useSwipeGesture({
        onSwipeThresholdReached = v13,
        onSwipeComplete = useCallback_6(
            function()
                -- Line: 355
                -- upvalues: u127 (ref), u114 (ref), ChatConversationTelemetryEvents (upval), u269 (val), u13 (val)
                -- upvalues: u339 (val), u6 (val)
                if u127 and u127.current then
                    return
                end

                u114.emit(ChatConversationTelemetryEvents.ConversationMessageSwiped, u269)

                if not u13 then
                    u339.setReplyingTo(u6.messageId)
                end
            end,
            v16
        ),
        direction = u76.direction,
    })
    local useCallback_7 = React.useCallback
    local v17 = {u332.navigate, u6.messageId, u6.conversationId, u6.inputBoxRef}
    local u397 = useCallback_7(
        function() -- Line: 379; upvalues: u332 (ref), EnumScreens (upval), u6 (val)
            u332.navigate(
                EnumScreens.MessageContextMenu,
                {
                    messageId = u6.messageId,
                    conversationId = u6.conversationId,
                    inputBoxRef = u6.inputBoxRef,
                }
            )
        end,
        v17
    )
    local v18 = {u83}
    local u429 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 388
            -- upvalues: u95 (val), setTimeout (upval), u291 (upval), u132 (ref), u83 (ref)
            -- types: a2: userdata?, a3: number
            if a2 then
                u95.current = Vector2.new(a2.Position.X, a2.Position.Y)
            end

            setTimeout(
                function()
                    -- Line: 392
                    -- upvalues: a2 (val), u95 (upval), u291 (upval), u132 (upval), u83 (upval), a1 (val)
                    local Magnitude = 0

                    if a2 then
                        local current = u95.current
                        Magnitude = (Vector2.new(a2.Position.X, a2.Position.Y) - current).Magnitude
                    end

                    if a2 then
                        if a2.UserInputState == Enum.UserInputState.Begin then
                            if Magnitude < u291 then
                                (if not u132 then u83 else if not u132.current then u83 else u132.current)(a1, a2)
                            end
                        elseif a2.UserInputState == Enum.UserInputState.Change
                            and Magnitude < u291 then
                            (if not u132 then u83 else if not u132.current then u83 else u132.current)(a1, a2)
                        end
                    end
                end,
                a3
            )
        end,
        v18
    )
    local useCallback_9 = React.useCallback
    local v19 = {}
    local isPending = u6.isPending
    local unitTestTouchEnabled = u6.unitTestTouchEnabled
    local MouseEnabled = UserInputService.MouseEnabled
    local TouchEnabled = UserInputService.TouchEnabled
    local v20 = u114
    local messageId = u6.messageId
    local closeKeyboard = if not FFlagAppChatMessageModelOnDemand then nil else u6.closeKeyboard
    v19[1] = isPending
    v19[2] = unitTestTouchEnabled
    v19[3] = MouseEnabled
    v19[4] = TouchEnabled
    v19[5] = u429
    v19[6] = u197
    v19[7] = u202
    v19[8] = v9
    v19[9] = v20
    v19[10] = u397
    v19[11] = u116
    v19[12] = u13
    v19[13] = u339
    v19[14] = messageId
    v19[15] = if not FFlagAppChatMessageModelOnDemand then nil else u269
    v19[16] = closeKeyboard
    v19[17] = if not FFlagAppChatEnableReactions then nil else u159
    v19[18] = if not FFlagAppChatEnableReactions then nil else u19
    u83 = useCallback_9(
        function(a1, a2, a3)
            -- Line: 418
            -- upvalues: u6 (val), UserInputService (upval), React (upval), u197 (val), u114 (ref)
            -- upvalues: ChatConversationTelemetryEvents (upval), u269 (val), u13 (val), u202 (val)
            -- upvalues: FFlagAppChatEnableReactions (upval), u19 (val), FFlagAppChatEnableMessageContextMenu (upval)
            -- upvalues: u397 (val), u159 (ref), ReactionTelemetryConstants (upval), u429 (val)
            -- upvalues: ChatMessageContainerConstants (upval), u201 (val), GlobalLongPressSignal (upval)
            -- upvalues: OptionsEnum (upval), u116 (val), HapticFeedbackContext (upval), HapticFeedbackType (upval)
            -- upvalues: u339 (val)
            -- types: a2: userdata?, a3: string?
            if u6.isPending then
                return
            end

            if UserInputService.MouseEnabled then
                if a1 == React.Event.MouseEnter then
                    u197(true)
                end

                if a1 == React.Event.MouseLeave then
                    u197(false)
                end

                if a1 == React.Event.MouseButton1Down then
                    u6.closeKeyboard()
                end
            end

            if UserInputService.GamepadEnabled
                or UserInputService.TouchEnabled
                or u6.unitTestTouchEnabled then
                if a1 == React.Event.TouchLongPress then
                    u114.emit(ChatConversationTelemetryEvents.ConversationMessageLongPressed, u269)

                    if not u13 then
                        u202(true)

                        local v1 = FFlagAppChatEnableReactions

                        if v1 then
                            v1 = u19

                            if v1 then
                                v1 = false

                                if a2 ~= nil then
                                    v1 = a2.UserInputType == Enum.UserInputType.Touch
                                end
                            end
                        end

                        if FFlagAppChatEnableMessageContextMenu and not v1 then
                            u397()
                        end

                        if v1 and u159 then
                            u159(ReactionTelemetryConstants.OpenSource.LongPress)
                        end

                        u429(React.Event.InputEnded, a2, ChatMessageContainerConstants.PEEK_VIEW_ANIMATION_MILLISEC)
                    end
                end

                if a1 == React.Event.InputBegan and a2 then
                    u114.emit(ChatConversationTelemetryEvents.ConversationMessagePressed, u269)

                    if not u13 and not u201 then
                        GlobalLongPressSignal.dismiss()
                    end

                    u429(React.Event.TouchLongPress, a2, ChatMessageContainerConstants.LONG_PRESS_DELAY_MILLISEC)
                end

                if a1 == React.Event.TouchTap then
                    u6.closeKeyboard()
                end
            end

            if a1 == React.Event.Activated then
                GlobalLongPressSignal.dismiss()

                if a3 == OptionsEnum.MessageContextMenu then
                    if ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked then
                        u114.emit(ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked, u269)
                    end

                    u397()
                end

                if a3 == OptionsEnum.Reaction and u159 then
                    u159(ReactionTelemetryConstants.OpenSource.ReactionButton)
                end

                if a3 == OptionsEnum.Reply then
                    u114.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconClicked, u269)
                    u116(HapticFeedbackContext.Default, HapticFeedbackType.Press)
                    u339.setReplyingTo(u6.messageId)
                end
            end
        end,
        v19
    )

    if u132 then
        u132.current = u83
    end

    v19 = {u429, u388}
    local u574 = React.useCallback(
        function(a1, a2)
            -- Line: 530
            -- upvalues: UserInputService (upval), u388 (ref), MessageFtuxTooltipDismissSignal (upval)
            -- upvalues: MessageFtuxTooltipVariant (upval), u429 (val), React (upval)
            -- upvalues: ChatMessageContainerConstants (upval)
            -- types: a2: userdata
            if UserInputService.TouchEnabled and u388 then
                u388.onInputBegan(a1, a2)
                MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
            end

            u429(React.Event.InputBegan, a2, ChatMessageContainerConstants.INPUT_BEGAN_DELAY_MILLISEC)
        end,
        v19
    )
    v19 = {u83}
    local u582 = React.useCallback(
        function(a1) -- Line: 539; upvalues: u83 (ref), React (upval)
            u83(React.Event.InputEnded)
        end,
        v19
    )
    v19 = {u83}
    local u589 = React.useCallback(
        function(a1) -- Line: 543; upvalues: u83 (ref), React (upval)
            u83(React.Event.MouseEnter)
        end,
        v19
    )
    v19 = {u83}
    local u596 = React.useCallback(
        function(a1) -- Line: 547; upvalues: u83 (ref), React (upval)
            u83(React.Event.MouseLeave)
        end,
        v19
    )
    v19 = {u83}
    local u603 = React.useCallback(
        function(a1) -- Line: 551; upvalues: u83 (ref), React (upval)
            u83(React.Event.TouchTap)
        end,
        v19
    )
    v19 = {u83}
    local u610 = React.useCallback(
        function(a1) -- Line: 555; upvalues: u83 (ref), React (upval)
            u83(React.Event.MouseButton1Down)
        end,
        v19
    )
    local repliesTo = u6.repliesTo

    if repliesTo then
        repliesTo = u6.repliesTo.senderTargetId
    end

    local function getDisplayNameText(a1, a2)
        -- Line: 561
        -- upvalues: u342 (ref), u6 (val), repliesTo (val), u336 (ref), Conversation (upval)
        -- upvalues: getReplyLabelDescriptor (upval)
        -- types: a1: string, a2: string
        local v1 = u342 == u6.senderUserId
        local v2 = u6.senderUserId == u6.repliesTo.senderTargetId
        local v3 = u342 == u6.repliesTo.senderTargetId

        if not repliesTo then
            return a1
        end

        local conversationType = u336 and u336.conversationType

        if conversationType ~= Conversation.Type.ONE_TO_ONE_CONVERSATION
            and conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION then
            return u6.unknownUserKey
        end

        return getReplyLabelDescriptor({
            senderIsLocalUser = v1,
            senderRepliedToSelf = v2,
            senderRepliedToLocalUser = v3,
            isGroup = conversationType == Conversation.Type.MULTI_USER_CONVERSATION,
            senderName = a1,
            repliedToName = a2,
        })
    end

    v19 = {u6.senderUserId}

    if repliesTo then
        table.insert(v19, u6.repliesTo.senderTargetId)
    end

    local v21 = nil
    local v22 = nil

    if not FFlagAppChatUseUserProfileHydration then
        v21 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = v19,
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v22 = useProfileNames(v19)
    end

    if FFlagAppChatUseUserProfileHydration then
        local v23 = getCombinedNameFromProfileNames(v22, u6.senderUserId)
        local v24 = if not repliesTo then
            nil
        else
            getCombinedNameFromProfileNames(v22, u6.repliesTo.senderTargetId)
        local v25 = false

        if v22 ~= nil then
            v25 = false

            if v22.status ~= DataStatus.Ready then
                v25 = true

                if v23 ~= nil then
                    v25 = repliesTo and v24 == nil
                end
            end
        end

        v2 = if v25 then
            nil
        else
            if not repliesTo then
                v23 or u6.unknownUserKey
            else
                getDisplayNameText(v23 or u6.unknownUserKey, v24 or u6.unknownUserKey)
    elseif not v21.data then
        u750 = true
        v2 = nil
    else
        u750 = false
        local unknownUserKey_4 = UserProfiles.Selectors.getCombinedNameFromId(v21.data, u6.senderUserId)
            or u6.unknownUserKey
        v2 = if not repliesTo then
            unknownUserKey_4
        else
            getDisplayNameText(unknownUserKey_4, UserProfiles.Selectors.getCombinedNameFromId(v21.data, u6.repliesTo.senderTargetId) or u6.unknownUserKey)
    end

    local u766 = useLocalization(
        if not repliesTo then {} else {displayName = v2}
    ).displayName or v2
    local useCallback_16 = React.useCallback
    local v26 = {
        u54.Font.BaseSize * u54.Font.Footer.RelativeSize,
        u54.Font.Footer.Font,
        u6.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH,
        u766,
        u62.Typography.CaptionSmall.Font,
    }
    local u845 = useCallback_16(
        function()
            -- Line: 650
            -- upvalues: u6 (val), ChatMessageContainerConstants (upval), GetTextSize (upval), u766 (ref), u54 (val)
            -- upvalues: u62 (val)
            local v1 = Vector2.new(math.max(1, u6.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH), (1 / 0))
            local v2 = GetTextSize(
                u766,
                u54.Font.BaseSize * u54.Font.Footer.RelativeSize,
                u62.Typography.CaptionSmall.Font,
                v1,
                {addTemporaryPadding = false}
            )

            return UDim2.new(0, v2.X, 0, v2.Y)
        end,
        v26
    )
    local u858 = 0

    if not u6.showDateTime then
        local CHAT_MESSAGE_MIN_SPACE = if u6.isNewSender then
            ChatMessageContainerConstants.CHAT_MESSAGE_MAX_SPACE
        else
            if not repliesTo then
                ChatMessageContainerConstants.CHAT_MESSAGE_MIN_SPACE
            else
                ChatMessageContainerConstants.CHAT_MESSAGE_MAX_SPACE
        u858 = CHAT_MESSAGE_MIN_SPACE + u6.messageTypePaddingOffset
    end

    local left = u58.left
    local u894 = left + u62.Size.Size_700

    if not u6.isIncoming then
        Left = Enum.HorizontalAlignment.Right
    else
        Left = Enum.HorizontalAlignment.Left

        if not Left then
            Left = Enum.HorizontalAlignment.Right
        end
    end

    local v27, u903 = React.useState(false)
    local v28 = {u903}
    local v29 = React.useCallback(
        function() -- Line: 680; upvalues: getFFlagDebugAppChat (upval), u903 (val)
            if getFFlagDebugAppChat() then
                u903(function(a1) -- Line: 682
                    return not a1
                end)
            end
        end,
        v28
    )
    local moderated = v27 or u6.moderated or u6.filteredForReceivers or u13
    local messageId_2 = if not v27 then
        if not u13 then
            u6.moderated and u6.messageModeratedNoticeText or u6.messageDefaultNoticeText
        else
            u6.messageHiddenNoticeText
    else
        u6.messageId
    local useMemo_6 = React.useMemo
    local v30 = {u62, u54, u6.isIncoming}
    local v31 = useMemo_6(
        function() -- Line: 694; upvalues: React (upval), Foundation (upval), u62 (val), u6 (val)
            return React.createElement(
                Foundation.Icon,
                {
                    name = Foundation.Enums.IconName.TriangleExclamation,
                    size = Foundation.Enums.IconSize.Large,
                    style = u62.Color.System.Alert,
                    LayoutOrder = if not u6.isIncoming then 3 else 0,
                }
            )
        end,
        v30
    )
    local u1089 = if u6.failed or u6.moderated then
        v31
    else
        if not u302 then
            nil
        else
            React.createElement(
                Options,
                {
                    LayoutOrder = if not u6.isIncoming then 1 else 2,
                    isIncoming = u6.isIncoming,
                    handleEvent = u83,
                    emitImpressionTelemetryEvent = v14,
                    showReactionButton = if not FFlagAppChatEnableReactions then nil else u19,
                }
            )
    local isIncoming = u6.isIncoming
    local u1130 = if not u388 or not u388.swipeProgress then
        nil
    else
        u388.swipeProgress:map(function(a1) -- Line: 721; upvalues: u62 (val); types: a1: number
            return {
                Color3 = u62.Color.Content.Default.Color3,
                Transparency = 1 - (math.pow(a1, 3)),
            }
        end)
    local u1170 = if not u388 or not u388.swipeOffset then
        nil
    else
        u388.swipeOffset:map(function(a1)
            -- Line: 732
            -- upvalues: u76 (val), SwipeDirection (upval)
            -- types: a1: number
            return UDim2.new(0, if u76.direction ~= SwipeDirection.Right then -a1 else a1, 0, 0)
        end)
    local u1181 = if not u388 or not u388.swipeProgress then
        nil
    else
        u388.swipeProgress:map(function(a1) -- Line: 740; upvalues: u76 (val); types: a1: number
            return u76.messagePosition + UDim2.new(0, a1 * u76.iconOffset, 0, 0)
        end)

    local function renderMessage()
        -- Line: 747
        -- upvalues: React (upval), u1170 (val), u589 (ref), u596 (ref), u858 (ref), u6 (val), left (val), u894 (val)
        -- upvalues: u58 (val), Left (val), Foundation (upval), FFlagAppChatAlignAvatarToMessageGroupBottom (upval)
        -- upvalues: u19 (val), u27 (val), u62 (val), UserTile (upval), LayoutMode (upval), UserPresence (upval)
        -- upvalues: u52 (val), FFlagAppChatEnableReactions (upval), shouldShowName (val)
        -- upvalues: ChatMessageContainerConstants (upval), isIncoming (val), repliesTo (val), u750 (ref)
        -- upvalues: normalizeFontFace (upval), u845 (val), u766 (ref), u54 (val), Skeleton (upval)
        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), u13 (val), u218 (ref), u223 (ref), u243 (ref), u143 (ref)
        -- upvalues: u574 (ref), u582 (ref), u603 (ref), u610 (ref), u137 (ref), u182 (val), u191 (ref), u1089 (ref)
        -- upvalues: u91 (val), u87 (val), MessageFtuxTooltip (upval), MessageFtuxTooltipVariant (upval)
        -- upvalues: MessageReactionChip (upval), u76 (val), u1181 (val), u1130 (val)
        local v1, v2
        local createElement = React.createElement
        local v3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 0),
            Position = u1170,
            [React.Event.MouseEnter] = u589,
            [React.Event.MouseLeave] = u596,
        }
        local v4 = {}
        local createElement_2 = React.createElement
        local v5 = {PaddingTop = UDim.new(0, u858)}
        v5.PaddingLeft = UDim.new(0, u6.thumbnail and left or u894)
        v5.PaddingRight = UDim.new(0, u58.right - 0)
        v4.Padding = createElement_2("UIPadding", v5)
        local createElement_3 = React.createElement
        v5 = {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Left}
        v4.Layout = createElement_3("UIListLayout", v5)

        if not u6.thumbnail then
            v2 = nil
        else
            local createElement_4 = React.createElement
            local View = Foundation.View
            v5 = {
                LayoutOrder = 1,
                tag = {
                    ["col auto-x size-0-full"] = true,
                    ["align-y-top"] = false,
                    ["align-y-bottom"] = FFlagAppChatAlignAvatarToMessageGroupBottom,
                },
            }
            v5.padding = if not u19 or not u27 then
                nil
            else
                {bottom = UDim.new(0, u62.Size.Size_600)}
            v2 = createElement_4(
                View,
                v5,
                {
                    Avatar = React.createElement(
                        Foundation.View,
                        {tag = "size-700-700"},
                        {
                            AvatarCircle = React.createElement(
                                UserTile,
                                {
                                    layoutOrder = 1,
                                    userId = u6.senderUserId,
                                    layoutMode = LayoutMode.compact,
                                    userPresenceType = UserPresence.None,
                                    onActivated = u52,
                                }
                            ),
                        }
                    ),
                }
            )
        end

        v4.AvatarContainer = v2
        local createElement_7 = React.createElement
        v5 = {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 2}
        v5.AutomaticSize = Enum.AutomaticSize.Y
        v5.Size = UDim2.new(1, u6.isIncoming and -u894 or 0, 0, 0)
        local v6 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Left,
                    SortOrder = if not FFlagAppChatEnableReactions then nil else Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_9 = React.createElement
        local v7 = {}
        local new_3 = UDim.new
        local v8 = 0
        v7.PaddingLeft = new_3(v8, u6.isIncoming and u62.Size.Size_200 or 0)
        v6.Padding = createElement_9("UIPadding", v7)
        local v9 = shouldShowName

        if v9 then
            local createElement_10 = React.createElement
            v7 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(0, u6.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            v1 = {}
            local createElement_11 = React.createElement
            local v10 = {
                PaddingLeft = UDim.new(0, ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_LEFT_PADDING),
            }
            local v11 = if not isIncoming then
                UDim.new(0, ChatMessageContainerConstants.TAIL_WIDTH)
            else
                UDim.new(0, 0)
            v10.PaddingRight = v11
            v11 = if not repliesTo then
                UDim.new(0, ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_BOTTOM_PADDING)
            else
                UDim.new(0, ChatMessageContainerConstants.REPLIED_DISPLAY_NAME_BOTTOM_PADDING)
            v10.PaddingBottom = v11
            v1.Padding = createElement_11("UIPadding", v10)

            if u750 then
                v8 = nil
            else
                local createElement_12 = React.createElement
                v10 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    FontFace = normalizeFontFace(u62.Typography.CaptionSmall.Font),
                    Size = u845(),
                }
                v11 = if not isIncoming then Vector2.new(1, 0) else Vector2.new(0, 0)
                v10.AnchorPoint = v11
                v11 = if not isIncoming then UDim2.fromScale(1, 0) else UDim2.fromScale(0, 0)
                v10.Position = v11
                v10.Text = u766
                v10.TextColor3 = u54.Theme.TextDefault.Color
                v10.TextSize = u54.Font.BaseSize * u54.Font.Footer.RelativeSize
                v10.TextTransparency = u54.Theme.TextDefault.Transparency
                v10.TextXAlignment = if not isIncoming then
                    Enum.TextXAlignment.Right
                else
                    Enum.TextXAlignment.Left
                v10.TextYAlignment = Enum.TextYAlignment.Top
                v8 = createElement_12("TextLabel", v10)
            end

            v1.DisplayName = v8

            if not u750 then
                v8 = nil
            else
                local createElement_13 = React.createElement
                v10 = {LayoutOrder = 2}
                v11 = if not isIncoming then Vector2.new(1, 0) else Vector2.new(0, 0)
                v10.AnchorPoint = v11
                v11 = if not isIncoming then UDim2.fromScale(1, 0) else UDim2.fromScale(0, 0)
                v10.Position = v11
                v10.Size = UDim2.new(0, ChatMessageContainerConstants.SHIMMER_WIDTH, 0, ChatMessageContainerConstants.SHIMMER_HEIGHT)
                v8 = createElement_13(Skeleton, v10)
            end

            v1.ShimmerName = v8
            v9 = createElement_10("Frame", v7, v1)
        end

        v6.DisplayNameContainer = v9
        local createElement_14 = React.createElement
        v7 = {}
        v7.BackgroundTransparency = 1
        v7.BorderSizePixel = 0
        v7.LayoutOrder = 2
        v7.AutomaticSize = Enum.AutomaticSize.Y
        v1 = if not FFlagAppChatConsoleFocusFixes then
            UDim2.new(1, u6.isIncoming and -u894 or 0, 0, 0)
        else
            UDim2.new(1, 0, 0, 0)
        v7.Size = v1
        v7.Selectable = if not FFlagAppChatConsoleFocusFixes then nil else not u13 and not u218
        v7.ref = if not FFlagAppChatConsoleFocusFixes then nil else u223
        v8 = if not FFlagAppChatConsoleFocusFixes then nil else u243
        v7[React.Event.SelectionGained] = v8
        v1 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10),
                    ItemLineAlignment = Enum.ItemLineAlignment.Center,
                }
            ),
        }
        v1.PickerBubbleSpace = if not u143 then
            nil
        else
            React.createElement(
                "UISizeConstraint",
                {MinSize = Vector2.new(0, u143)}
            )
        v1.Message = u6.renderMessage(
            {
                LayoutOrder = if not u6.isIncoming then 2 else 1,
                [React.Event.InputBegan] = u574,
                [React.Event.InputEnded] = u582,
                [React.Event.TouchTap] = u603,
                [React.Event.MouseButton1Down] = u610,
                ["ref"] = if not FFlagAppChatEnableReactions then nil else u137,
                ["Visible"] = if not FFlagAppChatEnableReactions then nil else not u182,
            },
            {
                isPressed = u191,
                Icons = u1089,
                bubbleRef = if not FFlagAppChatConsoleFocusFixes then nil else u91,
                ref = u87,
            }
        )
        v1.MessageFtuxTooltip = if not u6.isLastIncomingChatMessage or u13 then
            nil
        else
            React.createElement(
                MessageFtuxTooltip,
                {
                    variant = MessageFtuxTooltipVariant.Replies,
                    messageRef = u87,
                    isReversed = u6.isIncoming,
                }
            )
        v6.MessageWithIcons = createElement_14("Frame", v7, v1)
        v6.MessageReactionChip = if not u19 then
            nil
        else
            React.createElement(
                MessageReactionChip,
                {
                    layoutOrder = 3,
                    conversationId = u6.conversationId,
                    messageId = u6.messageId,
                    isIncoming = u6.isIncoming,
                    isHidden = u182,
                }
            )
        v4.MessageWithDisplayName = createElement_7("Frame", v5, v6)
        local v12 = createElement("Frame", v3, v4)

        if not u13 then
            return React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y", ClipsDescendants = false, LayoutOrder = 2, ZIndex = 2},
                {
                    ReplyIconFilled = React.createElement(
                        Foundation.Icon,
                        {
                            ZIndex = 1,
                            name = u76.iconName,
                            size = Foundation.Enums.IconSize.Medium,
                            variant = Foundation.Enums.IconVariant.Filled,
                            AnchorPoint = u76.iconAnchorPoint,
                            Position = u1181,
                            style = u1130,
                        }
                    ),
                    Content = v12,
                }
            )
        end

        return v12
    end

    local useEffect_5 = React.useEffect
    local v32 = {u6.isLastIncomingChatMessage}

    useEffect_5(
        function() -- Line: 934; upvalues: u279 (upval), u6 (val), IXPService (upval), u285 (upval)
            if u279 and u6.isLastIncomingChatMessage then
                IXPService:LogFlagLinkedUserLayerExposure(u285)
            end
        end,
        v32
    )

    local createElement_2 = React.createElement
    v32 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    v32.Text = if not getFFlagDebugAppChat() then nil else ""
    local Activated = React.Event.Activated
    v32[Activated] = if not getFFlagDebugAppChat() then nil else v29
    local v33 = {}
    local createElement_3 = React.createElement
    local v34 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Left,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v33.Layout = createElement_3("UIListLayout", v34)
    local showDateTime = u6.showDateTime
        and React.createElement(
            SystemMessage,
            {
                LayoutOrder = 1,
                Text = u6.sent:GetLongRelativeTime(),
                maxWidth = ChatMessageContainerConstants.DATETIME_MAX_WIDTH,
            }
        )
    v33.DateTime = showDateTime
    v33.MessageWithAvatar = renderMessage()
    local v35 = moderated

    if v35 then
        local createElement_5 = React.createElement
        v34 = {LayoutOrder = 3, Font = u6.Font, HorizontalAlignment = Left, Text = messageId_2}
        local Color3 = if not u13 then
            u6.moderated and u54.Theme.Alert.Color
                or u54.Theme.UIDefault.Color
        else
            u62.Color.Content.Muted.Color3
        v34.TextColor3 = Color3
        local Transparency = if not u13 then
            u6.moderated and u54.Theme.Alert.Transparency
                or u54.Theme.UIDefault.Transparency
        else
            u62.Color.Content.Muted.Transparency
        v34.TextTransparency = Transparency
        v34.TextXAlignment = u6.isIncoming and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Right
        v34.TextSize = u62.Typography.CaptionSmall.FontSize
        local v36 = {bottom = 0, top = u62.Padding.Small}
        v36.left = u6.isIncoming and u894 + ChatMessageContainerConstants.NOTICE_HORIZONTAL_PADDING
            or 0
        v36.right = not u6.isIncoming and u58.right or 0
        v34.margin = v36
        v34.maxWidth = u6.parentWidth
        v34.width = UDim.new(1, u6.isIncoming and -u894 or 0)
        v35 = createElement_5(NoticeText, v34)
    end

    v33.Notice = v35
    v33.debug = u6.debugElement or nil

    return (createElement_2(u338, v32, v33))
end

return ChatMessageContainer