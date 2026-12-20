-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChatWindowInputBarHost
-- Decompile time: 85.03 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local ExpressionCatalogResource = require(Parent.ChatUIPrimitives.ExpressionCatalogResource)
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local TextChannelWindowAnalytics = require(script.Parent.TextChannelWindowAnalytics)
local useInExperienceLocalization = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local Logger = require(script.Parent.Logger)
local Message = require(script.Parent.Message)
local MessageWriterContext = require(script.Parent.MessageWriterContext)
local runVirtualChatCommands = require(script.Parent.runVirtualChatCommands)
local useCanSendToChannel = require(script.Parent.useCanSendToChannel).useCanSendToChannel
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local sendTextToChannel = require(script.Parent.sendTextToChannel)
local getFFlagExpChatUseChatMuteStore = require(script.Parent.getFFlagExpChatUseChatMuteStore)
local FFlagExpChatComposerFigmaParity = require(Parent.SharedFlags).FFlagExpChatComposerFigmaParity
local FFlagExpChatTextChannelWindowExpressionTray = require(script.Parent.Flags.FFlagExpChatTextChannelWindowExpressionTray)
local FFlagExpChatTextChannelWindowExpressionTrayEmoji = require(script.Parent.Flags.FFlagExpChatTextChannelWindowExpressionTrayEmoji)
local FFlagDebugExpChatTextChannelWindowStaticExpressions = require(script.Parent.Flags.FFlagDebugExpChatTextChannelWindowStaticExpressions)
local FFlagExpChatTextChannelWindowMessageComposer = require(script.Parent.Flags.FFlagExpChatTextChannelWindowMessageComposer)
local FFlagExpChatTCWRestoreSendSelectionGatedByInputMode = require(script.Parent.Flags.FFlagExpChatTCWRestoreSendSelectionGatedByInputMode)
local FFlagExpChatTextChannelWindowQuickWordsNonDirect = require(script.Parent.Flags.FFlagExpChatTextChannelWindowQuickWordsNonDirect)
local isDirectChatChannel = require(script.Parent.isDirectChatChannel)
local getDebugExpressionCatalog = require(script.Parent.TextChannelWindowExpressionTray.getDebugExpressionCatalog)
local sendExpression = require(script.Parent.TextChannelWindowExpressionTray.sendExpression)
local useTextChannelWindowComposerViewModel = require(script.Parent.useTextChannelWindowComposerViewModel)
local u141 = if not FFlagDebugExpChatTextChannelWindowStaticExpressions then
    nil
else
    ExpressionCatalogResource.createStatic(getDebugExpressionCatalog())
local ChatInputBarView = ChatUIPrimitives.ChatInputBarView
local MessageComposer = require(Parent.ChatUIPrimitives.MessageComposer)
local useFocusInputBar = ChatUIPrimitives.Hooks.useFocusInputBar

return React.memo(function(a1)
    -- Line: 73
    -- upvalues: Foundation (val), GuiService (val), useLastInputMode (val), useCanSendToChannel (val)
    -- upvalues: useInExperienceLocalization (val), React (val), MessageWriterContext (val)
    -- upvalues: FFlagExpChatTCWRestoreSendSelectionGatedByInputMode (val), getFFlagExpChatUseChatMuteStore (val)
    -- upvalues: runVirtualChatCommands (val), Message (val), FFlagExpChatTextChannelWindowExpressionTrayEmoji (val)
    -- upvalues: sendTextToChannel (val), getFFlagExpChatProtectedChatInternalAPIs (val)
    -- upvalues: TextChannelWindowAnalytics (val), Logger (val), useFocusInputBar (val), sendExpression (val)
    -- upvalues: FFlagExpChatTextChannelWindowQuickWordsNonDirect (val), isDirectChatChannel (val)
    -- upvalues: FFlagExpChatTextChannelWindowExpressionTray (val), u141 (val)
    -- upvalues: FFlagExpChatTextChannelWindowMessageComposer (val), useTextChannelWindowComposerViewModel (val)
    -- upvalues: MessageComposer (val), ChatInputBarView (val), FFlagExpChatComposerFigmaParity (val)
    -- types: a1: table
    local v1
    local targetChannel = a1.targetChannel
    local v2 = Foundation.Hooks.useTokens()
    local guiService = a1.guiService

    if not guiService then
        guiService = GuiService
    end

    local focusNavEnabled = a1.focusNavEnabled
    local textBoxRef = a1.textBoxRef
    local u12 = useLastInputMode()
    local u16 = useCanSendToChannel(a1.targetChannel, a1.localUserId)
    local u18 = useInExperienceLocalization()
    local v3 = {u18}
    local v4 = React.useMemo(
        function() -- Line: 88; upvalues: u18 (val)
            return {
                placeholder = u18("CoreScripts.TextChat.InputBar.Hint.Touch"),
                disabled = u18("CoreScripts.TextChat.InputBar.Hint.PrivacySettingsDisabled"),
                chatUnavailable = u18("CoreScripts.TextChat.InputBar.Hint.ChatUnavailable"),
                readOnly = u18("CoreScripts.TextChat.Error.ReadOnlyChannel"),
                presetDisclaimer = u18("Feature.Chat.PresetChat.Disclaimer"),
            }
        end,
        v3
    )
    local u27 = MessageWriterContext.useMessageWriter()
    local Name = if not targetChannel then nil else targetChannel.Name
    local useCallback = React.useCallback
    local v5 = {
        targetChannel,
        u16,
        u18,
        a1.localUserId,
        u27,
        Name,
        focusNavEnabled,
        u12,
        textBoxRef,
        guiService,
    }
    local v6 = useCallback(
        function(a1_2)
            -- Line: 102
            -- upvalues: u16 (val), targetChannel (val), focusNavEnabled (val)
            -- upvalues: FFlagExpChatTCWRestoreSendSelectionGatedByInputMode (upval), u12 (val), textBoxRef (val)
            -- upvalues: guiService (val), getFFlagExpChatUseChatMuteStore (upval), a1 (val)
            -- upvalues: runVirtualChatCommands (upval), u27 (val), Message (upval), u18 (val)
            -- upvalues: FFlagExpChatTextChannelWindowExpressionTrayEmoji (upval), sendTextToChannel (upval)
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), TextChannelWindowAnalytics (upval)
            -- upvalues: Name (val), Logger (upval)
            -- types: a1_2: string
            if not u16 then
                return
            end

            if targetChannel and a1_2 ~= "" then
                if focusNavEnabled then
                    if not FFlagExpChatTCWRestoreSendSelectionGatedByInputMode or u12 == "Focus" then
                        local current = if not textBoxRef then nil else textBoxRef.current

                        if current then
                            guiService.SelectedCoreObject = current
                        end
                    end
                end

                if getFFlagExpChatUseChatMuteStore() and a1.localUserId then
                    local v1 = runVirtualChatCommands(a1_2, a1.localUserId)

                    if v1 then
                        if u27 then
                            u27.write(Message.createSystemMessage(u18(v1.key, if not next(v1.args) then nil else v1.args)))
                        end

                        return
                    end
                end

                if FFlagExpChatTextChannelWindowExpressionTrayEmoji then
                    task.spawn(sendTextToChannel, targetChannel, a1_2)
                    return
                end

                task.spawn(function()
                    -- Line: 137
                    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), targetChannel (upval), a1_2 (val)
                    -- upvalues: TextChannelWindowAnalytics (upval), Name (upval), Logger (upval)
                    local success, err = pcall(function()
                        -- Line: 138
                        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), targetChannel (upval)
                        -- upvalues: a1_2 (upval)
                        if getFFlagExpChatProtectedChatInternalAPIs() then
                            targetChannel:SendInternalAsync(a1_2)
                            return
                        end

                        targetChannel:SendAsync(a1_2)
                    end)

                    if success then
                        TextChannelWindowAnalytics.emit(
                            TextChannelWindowAnalytics.Counters.Send,
                            {
                                result = "success",
                                has_target = Name ~= nil,
                                target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(Name),
                            }
                        )
                        return
                    end

                    Logger:warning("SendAsync failed: {}", err)

                    TextChannelWindowAnalytics.emit(
                        TextChannelWindowAnalytics.Counters.Send,
                        {
                            result = "failure",
                            has_target = Name ~= nil,
                            target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(Name),
                        }
                    )
                end)
            end
        end,
        v5
    )
    local canLocalUserChat = if a1.canLocalUserChat == nil then true else a1.canLocalUserChat
    v5 = canLocalUserChat

    if v5 then
        v5 = false

        if targetChannel ~= nil then
            v5 = u16
        end
    end

    local chatUnavailable = if targetChannel ~= nil then
        if u16 then v4.disabled else v4.readOnly
    else
        v4.chatUnavailable
    local v7 = React.useMemo(
        function() -- Line: 196
            return {emojis = true}
        end,
        {}
    )
    local v8 = useFocusInputBar(a1.textBoxRef)
    local v9 = {targetChannel, canLocalUserChat}
    local v10 = React.useCallback(
        function(a1) -- Line: 204; upvalues: sendExpression (upval), targetChannel (val), canLocalUserChat (val)
            return sendExpression(a1, targetChannel, canLocalUserChat)
        end,
        v9
    )
    local v11 = FFlagExpChatTextChannelWindowQuickWordsNonDirect

    if v11 then
        v11 = not FFlagExpChatTextChannelWindowExpressionTrayEmoji

        if v11 then
            v11 = false

            if targetChannel ~= nil then
                v11 = isDirectChatChannel(targetChannel)
            end
        end
    end

    if not FFlagExpChatTextChannelWindowExpressionTray then
        v9 = nil
    else
        v9 = {sendExpression = v10, canLocalUserChat = canLocalUserChat}
        v1 = u16

        if v1 then
            v1 = false

            if targetChannel ~= nil then
                v1 = not v11
            end
        end

        v9.canSend = v1
        v9.onKeyboardActivated = v8.focus
        v9.footerText = v4.presetDisclaimer
        v9.focusNavEnabled = focusNavEnabled == true
        v9.onOpenChanged = a1.onExpressionTrayOpenChanged
        v9.catalogResource = u141
    end

    v1 = if not v9 then
        nil
    else
        {
            catalogResource = v9.catalogResource,
            onKeyboardActivated = v9.onKeyboardActivated,
            canSend = v9.canSend,
            onOpenChanged = v9.onOpenChanged,
        }
    local v12 = if not chatUnavailable or chatUnavailable == "" then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "size-full-0 auto-y",
                padding = {
                    left = UDim.new(0, 16),
                    right = UDim.new(0, 4),
                    top = UDim.new(0, 10),
                    bottom = UDim.new(0, 10),
                },
            },
            {
                Text = React.createElement(
                    Foundation.Text,
                    {
                        testId = "--social-exp-chat-text-input-disabled",
                        tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end content-muted",
                        Text = chatUnavailable,
                    }
                ),
            }
        )

    if FFlagExpChatTextChannelWindowMessageComposer then
        return React.createElement(
            MessageComposer,
            (useTextChannelWindowComposerViewModel({
                canChat = v5,
                canChatFreely = canLocalUserChat,
                targetChannel = targetChannel,
                disabledOverlay = v12,
                onSend = v6,
                expressionTray = v1,
                windowName = a1.windowName,
                placeholderText = v4.placeholder,
                textBoxRef = v8.ref,
                fontFace = a1.fontFace,
            }))
        )
    end

    return React.createElement(
        ChatInputBarView,
        {
            maximumCharacterLimit = 200,
            themedColors = true,
            onSend = v6,
            canLocalUserChat = v5,
            textSize = v2.Typography.CaptionMedium.FontSize,
            fontFace = a1.fontFace,
            placeholderText = v4.placeholder,
            disabledChatPlaceholderText = chatUnavailable,
            autocomplete = v7,
            textBoxRef = v8.ref,
            expressionTray = v9,
            composerLayout = FFlagExpChatComposerFigmaParity,
            selectionImageObject = if not focusNavEnabled then nil else a1.selectionCursor,
        }
    )
end)