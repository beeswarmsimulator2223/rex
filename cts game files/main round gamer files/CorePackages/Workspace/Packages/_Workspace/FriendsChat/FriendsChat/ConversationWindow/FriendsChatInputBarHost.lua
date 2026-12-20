-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatInputBarHost
-- Decompile time: 30.83 ms

local UserInputService = game:GetService("UserInputService")
local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local InputTypeConstants = require(Parent.InputType).InputTypeConstants
local ChatInputBoxDisabled = require(Parent.AppChat.ChatInputBoxDisabled)

require(Parent.AppChat.ConversationChannels)

local MessageCharacterLimit = require(Parent.AppChat.MessageCharacterLimit)
local ChatConversationTelemetryLayer = require(Parent.AppChat.ChatConversationTelemetryLayer)
local useChatTimeoutDetailsFromHydration = require(Parent.AppChat.useChatTimeoutDetailsFromHydration)
local useTelemetry = require(Parent.AppChat.useTelemetry)
local InterventionShared = require(Parent.InterventionShared)
local interventionTreatmentShownSignal = InterventionShared.Signals.interventionTreatmentShownSignal
local Constants = InterventionShared.Utils.Constants
local FFlagFriendsChatEnforceInputCharacterLimit = require(FriendsChat.Flags.FFlagFriendsChatEnforceInputCharacterLimit)
local FFlagFriendsChatMessageComposer = require(FriendsChat.Flags.FFlagFriendsChatMessageComposer)
local FFlagFriendsChatDictationFadeHold = require(FriendsChat.Flags.FFlagFriendsChatDictationFadeHold)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local FFlagExpChatComposerFigmaParity = require(Parent.SharedFlags).FFlagExpChatComposerFigmaParity
local FFlagExpChatTabShortcutNav = require(Parent.SharedFlags).FFlagExpChatTabShortcutNav
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local useConsumeFocusInputBarRequest = require(script.Parent.useConsumeFocusInputBarRequest)
local useFocusConversationInput = require(script.Parent.useFocusConversationInput)
local useFocusBackButtonOnUp = require(script.Parent.useFocusBackButtonOnUp)
local FFlagFriendsChatConversationListFocusNav = require(Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav
local getConversationInputPlaceholder = require(script.Parent.getConversationInputPlaceholder)
local resolveFade = require(script.Parent.Parent.Utils.resolveFade)
local useInExperienceLocalization = ChatUIPrimitives.Hooks.useInExperienceLocalization
local LayoutConstants = require(FriendsChat.LayoutConstants)
local sendFriendsChatMessage = require(script.Parent.sendFriendsChatMessage)
local useFriendsChatComposerViewModel = require(script.Parent.useFriendsChatComposerViewModel)
local ChatInputBarView = ChatUIPrimitives.ChatInputBarView
local MessageComposer = require(Parent.ChatUIPrimitives.MessageComposer)
local useChatInputBarSettings = require(Parent.ExpChatIntegration.useChatInputBarSettings)
local useChatInputBarOnFocus = require(Parent.ExpChatIntegration.useChatInputBarOnFocus)
local useChatInputBarOnDictationActiveChanged = require(Parent.ExpChatIntegration.useChatInputBarOnDictationActiveChanged)
local useChatWindowSettings = require(Parent.ExpChatIntegration.useChatWindowSettings)
local useInterpolatedClientSettings = require(Parent.ExpChatIntegration.useInterpolatedClientSettings)
local u169 = {emojis = true}

return function(a1)
    -- Line: 88
    -- upvalues: Foundation (val), ExpChatConversationListAdapter (val), useChatTimeoutDetailsFromHydration (val)
    -- upvalues: SignalsReact (val), useChatWindowSettings (val), React (val), useChatInputBarSettings (val)
    -- upvalues: useInExperienceLocalization (val), ChatUIPrimitives (val), InputTypeConstants (val)
    -- upvalues: getConversationInputPlaceholder (val), UserInputService (val), useLocalization (val)
    -- upvalues: useTelemetry (val), ChatConversationTelemetryLayer (val), useInterpolatedClientSettings (val)
    -- upvalues: useChatInputBarOnFocus (val), GetFriendsChatNavigationStore (val)
    -- upvalues: FFlagFriendsChatConversationListFocusNav (val), FFlagFriendsChatMessageComposer (val)
    -- upvalues: useFocusConversationInput (val), useConsumeFocusInputBarRequest (val), FFlagExpChatTabShortcutNav (val)
    -- upvalues: useFocusBackButtonOnUp (val), interventionTreatmentShownSignal (val), Constants (val)
    -- upvalues: sendFriendsChatMessage (val), Parent (val), FFlagAppChatReactiveFeatureRestrictions (val)
    -- upvalues: InterventionShared (val), ChatInputBoxDisabled (val), FFlagFriendsChatDictationFadeHold (val)
    -- upvalues: useChatInputBarOnDictationActiveChanged (val), useFriendsChatComposerViewModel (val)
    -- upvalues: FFlagFriendsChatEnforceInputCharacterLimit (val), MessageCharacterLimit (val), MessageComposer (val)
    -- upvalues: resolveFade (val), LayoutConstants (val), ChatInputBarView (val), FFlagExpChatComposerFigmaParity (val)
    -- upvalues: u169 (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local conversationId = a1.conversationId
    local u9 = ExpChatConversationListAdapter.isFriendPlaceholder(conversationId)
    local u12 = false

    if conversationId ~= nil then
        u12 = false

        if conversationId ~= "" then
            u12 = not u9
        end
    end

    local v2 = SignalsReact.useSignalState(
        (useChatTimeoutDetailsFromHydration({
            conversationId = if not u12 then nil else conversationId,
            conversationModerationType = a1.conversationModerationType,
        }))
    )
    local isTimedOut = v2.isTimedOut
    local u32 = useChatWindowSettings()
    local v3 = {u32}
    local v4 = React.useMemo(
        function() -- Line: 104; upvalues: u32 (val)
            return {
                BackgroundColor3 = u32.ChatWindowBackgroundColor3,
                BackgroundTransparency = u32.ChatWindowBackgroundTransparency,
            }
        end,
        v3
    )
    local v5 = not isTimedOut
    local u41 = useChatInputBarSettings()
    local useMemo_2 = React.useMemo
    local v6 = {u41, a1.isSpatialUIEnabled}
    local v7 = useMemo_2(
        function() -- Line: 115; upvalues: a1 (val), u41 (val)
            if a1.isSpatialUIEnabled and u41 and u41.SpatialPanelTextSize then
                return u41.SpatialPanelTextSize
            end

            if u41 then
                return u41.TextSize
            end

            return nil
        end,
        v6
    )
    local u50 = useInExperienceLocalization()
    v6 = ChatUIPrimitives.Hooks.useLastInputGroup()
    local u58 = v6 == InputTypeConstants.Touch
    local u63 = v6 == InputTypeConstants.Gamepad
    local KeyboardKeyCode = if not u41 then
        Enum.KeyCode.Slash
    else
        if not u41.KeyboardKeyCode then Enum.KeyCode.Slash else u41.KeyboardKeyCode
    local v8 = {u63, u58, KeyboardKeyCode, u50}
    local v9 = React.useMemo(
        function()
            -- Line: 137
            -- upvalues: getConversationInputPlaceholder (upval), u63 (val), u58 (val), KeyboardKeyCode (val), u50 (val)
            -- upvalues: UserInputService (upval)
            return getConversationInputPlaceholder(
                {isGamepad = u63, isTouch = u58},
                KeyboardKeyCode,
                u50,
                UserInputService
            )
        end,
        v8
    )
    local v10 = u50("CoreScripts.TextChat.InputBar.Hint.PrivacySettingsDisabled")
    v8 = useLocalization({timeoutDisabled = "Feature.Chat.Label.ChatDisabled"})
    local v11 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local u103 = React.useRef(v11.emit)
    u103.current = v11.emit
    local v12 = useInterpolatedClientSettings(a1.chatWindowSettings or v4)
    local u118 = useChatInputBarOnFocus()
    local u121 = GetFriendsChatNavigationStore(false)
    local useCallback = React.useCallback
    local v13 = {u118.onFocusGained, u121}
    local v14 = useCallback(
        function() -- Line: 169; upvalues: FFlagFriendsChatConversationListFocusNav (upval), u121 (val), u118 (val)
            if not FFlagFriendsChatConversationListFocusNav then
                u121.setInputBarFocused(true)
            end

            u118.onFocusGained()
        end,
        v13
    )
    local useCallback_2 = React.useCallback
    local v15 = {u118.onFocusLost, u121}
    local u135 = useCallback_2(
        function() -- Line: 175; upvalues: FFlagFriendsChatConversationListFocusNav (upval), u121 (val), u118 (val)
            if not FFlagFriendsChatConversationListFocusNav then
                u121.setInputBarFocused(false)
            end

            u118.onFocusLost()
        end,
        v15
    )
    v13 = nil

    if FFlagFriendsChatMessageComposer then
        v13 = React.useRef(nil)
    end

    v15 = useFocusConversationInput(a1.rootRef, v5, v13)
    local ref = v15.ref

    useConsumeFocusInputBarRequest(v15.focus)

    if FFlagExpChatTabShortcutNav then
        ChatUIPrimitives.Hooks.useInputBarTabNavigation(ref)
    end

    if FFlagFriendsChatConversationListFocusNav then
        useFocusBackButtonOnUp(ref, a1.backButtonRef)
    end

    local v16 = nil

    if FFlagFriendsChatConversationListFocusNav then
        v16 = Foundation.Hooks.useCursor(Foundation.Enums.CursorType.RoundedRect)
    end

    local u189 = React.useCallback(
        function() -- Line: 212; upvalues: ref (val)
            local current = ref.current

            if current then
                current:ReleaseFocus()
            end
        end,
        {}
    )
    local v17 = {u135}

    React.useEffect(
        function() -- Line: 223; upvalues: u135 (val)
            return function() -- Line: 224; upvalues: u135 (upval)
                u135()
            end
        end,
        v17
    )

    React.useEffect(
        function() -- Line: 229; upvalues: interventionTreatmentShownSignal (upval), Constants (upval), ref (val)
            local u4 = interventionTreatmentShownSignal:connect(function(a1)
                -- Line: 230
                -- upvalues: Constants (upval), ref (upval)
                if a1 == Constants.TreatmentType.PartyChatNudgeDialog
                    or a1 == Constants.TreatmentType.PartyChatTimeoutDialog then
                    local current = ref.current

                    if current then
                        current:ReleaseFocus()
                    end
                end
            end)
            return function() -- Line: 241; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        {}
    )

    local useCallback_4 = React.useCallback
    v17 = {conversationId, u12, u9, isTimedOut, a1.onFriendPlaceholderConversationCreated}
    local v18 = useCallback_4(
        function(a1_2)
            -- Line: 247
            -- upvalues: isTimedOut (val), sendFriendsChatMessage (upval), conversationId (val), u9 (val), u12 (val)
            -- upvalues: u103 (val), a1 (val)
            -- types: a1_2: string
            local v1

            if isTimedOut then
                return
            end

            if (if typeof(a1_2) ~= "string" then "" else a1_2) == "" then
                return
            end

            sendFriendsChatMessage({
                text = v1,
                conversationId = conversationId,
                isFriendPlaceholder = u9,
                hasRealConversation = u12,
                emit = function(a1, a2) -- Line: 261; upvalues: u103 (upval)
                    u103.current(a1, a2)
                end,
                onFriendPlaceholderConversationCreated = a1.onFriendPlaceholderConversationCreated,
            })
        end,
        v17
    )
    local v19 = {u189}
    local v20 = React.useCallback(
        function()
            -- Line: 276
            -- upvalues: Parent (upval), u189 (val), FFlagAppChatReactiveFeatureRestrictions (upval)
            -- upvalues: InterventionShared (upval)
            local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
            local showFeatureRestriction = require(Parent.UniversalFeatureRestrictions.showFeatureRestriction)
            local v1 = {
                onShown = u189,
                onAppeal = function() -- Line: 281
                end,
            }

            if FFlagAppChatReactiveFeatureRestrictions then
                local partyChatTimeoutReceivedSignal = InterventionShared.Signals.partyChatTimeoutReceivedSignal

                function v1.onAcknowledgementSuccess() -- Line: 285; upvalues: partyChatTimeoutReceivedSignal (val)
                    partyChatTimeoutReceivedSignal:fire(nil)
                end
            end

            showFeatureRestriction(AbuseVector.PartyChat, v1)
        end,
        v19
    )
    local FontSize = if not FFlagFriendsChatMessageComposer then
        v7 or v1.Typography.CaptionMedium.FontSize
    else
        v1.Typography.BodyMedium.FontSize
    v19 = math.max(v1.Typography.CaptionMedium.LineHeight, FontSize)
    local v21 = if not isTimedOut then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "auto-y",
                Size = UDim2.fromScale(1, 0),
                padding = {
                    top = UDim.new(0, FontSize / 2),
                    bottom = UDim.new(0, FontSize / 2),
                    left = UDim.new(0, v1.Padding.Large),
                    right = UDim.new(0, v1.Padding.XSmall),
                },
            },
            {
                TimeoutContent = React.createElement(
                    "CanvasGroup",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 5,
                        GroupTransparency = a1.transparencyValue or 0,
                        Size = UDim2.new(1, 0, 0, v19),
                    },
                    {
                        DisabledInput = React.createElement(
                            ChatInputBoxDisabled,
                            {
                                bodyText = v8.timeoutDisabled,
                                contentSize = FontSize,
                                endTimestamp = v2.timeoutEndTimestamp,
                                font = Enum.Font.BuilderSans,
                                onActivated = v20,
                                contentVerticalAlignment = Enum.VerticalAlignment.Center,
                                navigationTargetRef = v13,
                            }
                        ),
                    }
                ),
            }
        )
    local v22 = nil

    if FFlagFriendsChatMessageComposer then
        local v23 = nil

        if FFlagFriendsChatDictationFadeHold then
            v23 = useChatInputBarOnDictationActiveChanged()
        end

        v22 = React.createElement(
            MessageComposer,
            (useFriendsChatComposerViewModel({
                canLocalUserChat = v5,
                timeoutOverlay = v21,
                onSend = v18,
                onFocusGained = v14,
                onFocusLost = u135,
                placeholderText = v9,
                maximumCharacterLimit = if not FFlagFriendsChatEnforceInputCharacterLimit then nil else MessageCharacterLimit,
                textBoxRef = ref,
                navigationTargetRef = v13,
                transparency = a1.transparencyValue,
                onDictationActiveChanged = v23,
            }))
        )
    end

    local createElement_4 = React.createElement
    local v24 = {
        Name = "friendsChatInput",
        LayoutOrder = a1.LayoutOrder,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local BackgroundColor3 = v12.BackgroundColor3 or u32.ChatWindowBackgroundColor3
    v24.BackgroundColor3 = BackgroundColor3
    v24.BackgroundTransparency = resolveFade(v12.BackgroundTransparency, a1.transparencyValue)
    v24.Active = true
    v24.BorderSizePixel = 0
    v24.ClipsDescendants = true
    v24.Size = UDim2.fromScale(1, 0)
    v24[React.Event.MouseEnter] = a1.onHovered
    v24[React.Event.MouseLeave] = a1.onUnhovered
    v24.ref = a1.rootRef
    local v25 = {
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
    v25.padding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, LayoutConstants.InputBarTopPadding),
            PaddingBottom = UDim.new(0, LayoutConstants.InputBarBottomPadding + LayoutConstants.PanelBottomCornerRadius),
            PaddingLeft = UDim.new(0, LayoutConstants.InputBarSidePadding),
            PaddingRight = UDim.new(0, LayoutConstants.InputBarSidePadding),
        }
    )
    v25.inputBar = if not FFlagFriendsChatMessageComposer then
        React.createElement(
            ChatInputBarView,
            {
                showSideChip = false,
                onSend = v18,
                canLocalUserChat = v5 or false,
                composerLayout = FFlagExpChatComposerFigmaParity,
                disabledOverlay = v21,
                textSize = v7,
                textBoxRef = ref,
                selectionImageObject = v16,
                placeholderText = v9,
                disabledChatPlaceholderText = v10,
                autocomplete = u169,
                transparencyValue = a1.transparencyValue,
                onFocusGained = v14,
                onFocusLost = u135,
                maximumCharacterLimit = if not FFlagFriendsChatEnforceInputCharacterLimit then nil else MessageCharacterLimit,
            }
        )
    else
        v22

    return createElement_4("Frame", v24, v25)
end