-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.useMessageComposerViewModel
-- Decompile time: 14.50 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(script.Parent.Parent.Types)

local MessageDraftModel = require(script.Parent.Parent.MessageDraftModel)
require(ChatUIPrimitives.UniversalMessage.Types)
require(ChatUIPrimitives.createExpressionCatalogResource)

local messageDraftFromExpressionContent = require(script.Parent.Parent.messageDraftFromExpressionContent)
require(ChatUIPrimitives.universal.Autocomplete.AutocompleteTypes)
require(ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView)

local getTextLengthIfValidUtf8 = require(ChatUIPrimitives.Components.ChatInputBar.getTextLengthIfValidUtf8)
local ModerationTimeout = require(script.Parent.ModerationTimeout)
local FFlagExpChatMessageComposerDictation = require(ChatUIPrimitives.Flags.FFlagExpChatMessageComposerDictation)
local FFlagExpChatTypingIndicators = require(Parent.SharedFlags).FFlagExpChatTypingIndicators
local FFlagExpChatComposerTextWrap = require(Parent.SharedFlags).FFlagExpChatComposerTextWrap
local useChatInputBarDictation = require(ChatUIPrimitives.Components.ChatInputBar.Dictation.useChatInputBarDictation)
local Components = require(Parent.DictationCore.Components)

require(Parent.DictationCore.Constants)

local getDictationInputMode = require(ChatUIPrimitives.Components.ChatInputBar.Dictation.getDictationInputMode)
local DictationWaveformOverlay = require(ChatUIPrimitives.Components.ChatInputBar.Dictation.DictationWaveformOverlay)

return function(a1)
    -- Line: 137
    -- upvalues: Foundation (val), React (val), MessageDraftModel (val), messageDraftFromExpressionContent (val)
    -- upvalues: ModerationTimeout (val), FFlagExpChatMessageComposerDictation (val), getTextLengthIfValidUtf8 (val)
    -- upvalues: useChatInputBarDictation (val), getDictationInputMode (val), Components (val)
    -- upvalues: DictationWaveformOverlay (val), FFlagExpChatTypingIndicators (val), FFlagExpChatComposerTextWrap (val)
    -- types: a1: table
    local v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local v4 = Foundation.Hooks.useCursor(Foundation.Enums.CursorType.RoundedRect)
    local moderationTimeout = a1.moderationTimeout
    local transparency = a1.transparency
    local u18 = false

    if moderationTimeout ~= nil then
        u18 = moderationTimeout.status ~= "none"
    end

    local v5 = false

    if moderationTimeout ~= nil then
        v5 = moderationTimeout.status == "active"
    end

    local canSend = a1.chatAvailability.canSend

    if canSend then
        canSend = not u18
    end

    local sendMessageDraft = a1.messageDelivery.sendMessageDraft
    local onFocusChanged = a1.onFocusChanged
    local expressionTray = a1.expressionTray
    local destinationSubtitle = a1.destinationSubtitle
    local u47 = if not expressionTray then
        a1.chatAvailability.canSend
    else
        if expressionTray.canSend == nil then
            a1.chatAvailability.canSend
        else
            expressionTray.canSend

    if u47 then
        u47 = not u18
    end

    local u54 = React.useRef(sendMessageDraft)
    u54.current = sendMessageDraft
    local u59 = React.useCallback(
        function(a1) -- Line: 160; upvalues: u54 (val), MessageDraftModel (upval); types: a1: string
            u54.current(MessageDraftModel.fromPlainText(a1))
        end,
        {}
    )
    local u64 = React.useCallback(
        function(a1) -- Line: 164; upvalues: messageDraftFromExpressionContent (upval), u54 (val)
            local v1 = messageDraftFromExpressionContent(a1)

            if v1 == nil then
                return false
            end

            u54.current(v1)

            return true
        end,
        {}
    )
    local autocomplete = a1.autocomplete
    local v6 = {autocomplete}
    local v7 = React.useMemo(
        function() -- Line: 174; upvalues: autocomplete (val), u54 (val)
            if autocomplete == nil then
                return nil
            end

            return {
                sources = autocomplete.sources,
                onAction = function(a1) -- Line: 180; upvalues: u54 (upval)
                    if a1.kind ~= "sendDraft" then
                        return false
                    end

                    u54.current(a1.draft)

                    return true
                end,
            }
        end,
        v6
    )
    local v8 = {onFocusChanged}
    local v9 = React.useCallback(
        function() -- Line: 190; upvalues: onFocusChanged (val)
            if onFocusChanged then
                onFocusChanged(true)
            end
        end,
        v8
    )
    local v10 = {onFocusChanged}
    v6 = React.useCallback(
        function() -- Line: 196; upvalues: onFocusChanged (val)
            if onFocusChanged then
                onFocusChanged(false)
            end
        end,
        v10
    )
    local catalogResource = if not expressionTray then nil else expressionTray.catalogResource
    local onKeyboardActivated = if not expressionTray then nil else expressionTray.onKeyboardActivated
    local cooldownDurationSeconds = if not expressionTray then
        nil
    else
        expressionTray.cooldownDurationSeconds
    local cooldownScope = if not expressionTray then nil else expressionTray.cooldownScope
    local onOpenChanged = if not expressionTray then nil else expressionTray.onOpenChanged
    local u108 = expressionTray ~= nil
    local v11 = {
        u108,
        u64,
        canSend,
        u47,
        catalogResource,
        onKeyboardActivated,
        cooldownDurationSeconds,
        cooldownScope,
        onOpenChanged,
    }
    local v12 = React.useMemo(
        function()
            -- Line: 209
            -- upvalues: u108 (val), u64 (val), canSend (val), u47 (val), catalogResource (val)
            -- upvalues: onKeyboardActivated (val), cooldownDurationSeconds (val), cooldownScope (val)
            -- upvalues: onOpenChanged (val)
            if not u108 then
                return nil
            end

            return {
                focusNavEnabled = true,
                sendExpression = u64,
                canLocalUserChat = canSend,
                canSend = u47,
                catalogResource = catalogResource,
                onKeyboardActivated = onKeyboardActivated,
                cooldownDurationSeconds = cooldownDurationSeconds,
                cooldownScope = cooldownScope,
                onOpenChanged = onOpenChanged,
            }
        end,
        v11
    )
    local v13 = {u18, moderationTimeout, transparency}
    local v14 = React.useMemo(
        function()
            -- Line: 238
            -- upvalues: u18 (val), React (upval), ModerationTimeout (upval), moderationTimeout (val)
            -- upvalues: transparency (val)
            if not u18 then
                return nil
            end

            return React.createElement(
                ModerationTimeout,
                {state = moderationTimeout, transparency = transparency}
            )
        end,
        v13
    )
    local textBoxRef = a1.textBoxRef
    local navigationTargetRef = a1.navigationTargetRef
    local v15 = React.useRef(nil)
    local u217 = textBoxRef or v15
    local v16 = {navigationTargetRef, u217, canSend}

    React.useLayoutEffect(
        function() -- Line: 255; upvalues: canSend (val), navigationTargetRef (val), u217 (val)
            if canSend and navigationTargetRef ~= nil then
                local current = u217.current

                if current == nil then
                    return
                end

                navigationTargetRef.current = current

                return function() -- Line: 264; upvalues: navigationTargetRef (upval), current (val)
                    if navigationTargetRef.current == current then
                        navigationTargetRef.current = nil
                    end
                end
            end
        end,
        v16
    )

    local upsell = if not v14 then
        if not canSend then a1.chatAvailability.upsell else nil
    else
        v14
    local u246 = nil
    v16 = nil
    local v17 = nil
    local isAudioActive = nil
    local v18 = nil

    if FFlagExpChatMessageComposerDictation then
        local u239, u240 = React.useState(true)
        u246 = React.useCallback(
            function(a1) -- Line: 293; upvalues: u240 (val); types: a1: string
                u240(a1 == "")
            end,
            {}
        )
        v1 = {canSend}

        React.useEffect(
            function() -- Line: 297; upvalues: canSend (val), u240 (val)
                if not canSend then
                    u240(true)
                end
            end,
            v1
        )

        local maximumCharacterLimit = a1.maximumCharacterLimit
        local v19 = {u59, u217, maximumCharacterLimit}
        local u271 = React.useCallback(
            function(a1)
                -- Line: 307
                -- upvalues: getTextLengthIfValidUtf8 (upval), maximumCharacterLimit (val), u59 (val), u217 (val)
                -- upvalues: u240 (val)
                -- types: a1: string
                if a1 == "" then
                    return
                end

                local v1 = getTextLengthIfValidUtf8(a1)

                if maximumCharacterLimit ~= nil and v1 ~= nil and maximumCharacterLimit < v1 then
                    return
                end

                u59(a1)

                local current = u217.current

                if current then
                    current.Text = ""
                end

                u240(true)
            end,
            v19
        )
        v1, v19, v2 = useChatInputBarDictation(a1.dictation, u217, u271, u239, canSend)
        local u281 = v1 and canSend
        local v20 = {u271, u217}
        local u288 = React.useCallback(
            function() -- Line: 327; upvalues: u217 (val), u271 (val)
                local current = u217.current
                u271(if not current then "" else current.Text)
            end,
            v20
        )
        local dictation = v19.dictation
        local isMicVisible = v19.isMicVisible
        local isSubmitVisible = v19.isSubmitVisible
        local u299 = getDictationInputMode(if not a1.dictation then nil else a1.dictation.handsFreeEnabled)
        local useMemo_4 = React.useMemo
        local v21 = {
            u281,
            isMicVisible,
            isSubmitVisible,
            dictation.getDictationState,
            dictation.getIsMicInUseElsewhere,
            dictation.startDictation,
            dictation.stopDictation,
            dictation.bindings.countdownProgress,
            u299,
            u239,
            u288,
        }
        v16 = useMemo_4(
            function()
                -- Line: 341
                -- upvalues: u281 (val), React (upval), Foundation (upval), isSubmitVisible (val), u239 (val)
                -- upvalues: u288 (val), isMicVisible (val), Components (upval), dictation (val), u299 (val)
                if not u281 then
                    return nil
                end

                local createElement = React.createElement
                local Fragment = React.Fragment
                local v1 = {}
                local createElement_2 = React.createElement
                local View = Foundation.View
                local v2 = {}
                local createElement_3 = React.createElement
                local IconButton = Foundation.IconButton
                local v3 = {
                    testId = "--social-exp-chat-iconbutton-dictation-send",
                    isCircular = true,
                    icon = Foundation.Enums.IconName.ArrowMediumUp,
                }
                local Standard = if not u239 then
                    Foundation.Enums.ButtonVariant.Emphasis
                else
                    Foundation.Enums.ButtonVariant.Standard
                v3.variant = Standard
                v3.size = Foundation.Enums.InputSize.Small
                v3.isDisabled = u239
                v3.onActivated = u288
                v2.Content = createElement_3(IconButton, v3)
                v1.SendButton = createElement_2(
                    View,
                    {tag = "auto-xy", Visible = isSubmitVisible},
                    v2
                )
                v1.DictationMic = React.createElement(
                    Foundation.View,
                    {tag = "auto-xy", Visible = isMicVisible},
                    {
                        Content = React.createElement(
                            Components.MicButton,
                            {
                                getDictationState = dictation.getDictationState,
                                getIsMicInUseElsewhere = dictation.getIsMicInUseElsewhere,
                                onStart = dictation.startDictation,
                                onStop = dictation.stopDictation,
                                countdownProgress = dictation.bindings.countdownProgress,
                                inputMode = u299,
                            }
                        ),
                    }
                )

                return createElement(Fragment, nil, v1)
            end,
            v21
        )
        v17 = if not u281 then
            nil
        else
            React.createElement(
                DictationWaveformOverlay,
                {
                    isAudioActive = v19.isAudioActive,
                    isAudioActiveBinding = dictation.bindings.isAudioActive,
                    audioDeviceInput = dictation.audioDeviceInput,
                    onWaveformSample = v19.onWaveformSample,
                    transcribedSamplesBinding = v19.transcribedSamplesBinding,
                    lineHeight = v3.Typography.BodyMedium.FontSize,
                    transparencyValue = transparency or 0,
                }
            )
        isAudioActive = if not u281 then nil else v19.isAudioActive
        v18 = if not u281 then nil else not v2
    end

    local v22 = u246

    if FFlagExpChatTypingIndicators then
        local onDraftChanged = a1.onDraftChanged
        local u382 = React.useRef(onDraftChanged)
        u382.current = onDraftChanged
        local u386 = React.useRef("")
        v2 = {u246}
        v1 = React.useCallback(
            function(a1) -- Line: 416; upvalues: u246 (ref), u386 (val), u382 (val); types: a1: string
                if u246 then
                    u246(a1)
                end

                if a1 == u386.current then
                    return
                end

                u386.current = a1
                local current = u382.current

                if current then
                    current(a1)
                end
            end,
            v2
        )
        local u397 = React.useCallback(
            function() -- Line: 430; upvalues: u386 (val), u382 (val)
                if u386.current == "" then
                    return
                end

                u386.current = ""
                local current = u382.current

                if current then
                    current("")
                end
            end,
            {}
        )
        local v23 = {canSend, u397}

        React.useEffect(
            function() -- Line: 440; upvalues: canSend (val), u397 (val)
                if not canSend then
                    u397()
                end
            end,
            v23
        )

        v23 = {u397}
        React.useEffect(
            function() -- Line: 445; upvalues: u397 (val)
                return u397
            end,
            v23
        )

        local u416 = onDraftChanged ~= nil
        local v24 = {u416}

        React.useEffect(
            function() -- Line: 449; upvalues: u416 (val), u386 (val)
                if not u416 then
                    u386.current = ""
                end
            end,
            v24
        )

        if u416 then
            v22 = v1
        end
    end

    return {
        composerLayout = true,
        themedColors = true,
        onSend = u59,
        canLocalUserChat = canSend,
        disabledOverlay = upsell,
        pillStrokeStyle = if not v5 then nil else v3.Color.System.Alert,
        expressionTray = v12,
        sideChipText = if not destinationSubtitle then nil else destinationSubtitle.text,
        showSideChip = destinationSubtitle ~= nil,
        onSideChipActivated = if not destinationSubtitle then nil else destinationSubtitle.onActivated,
        placeholderText = a1.placeholderText,
        maximumCharacterLimit = a1.maximumCharacterLimit,
        textWrapped = if not FFlagExpChatComposerTextWrap then nil else a1.textWrapped,
        autocompleteOptions = v7,
        textBoxRef = u217,
        selectionImageObject = v4,
        fontFace = a1.fontFace,
        transparencyValue = transparency,
        onFocusGained = if not onFocusChanged then nil else v9,
        onFocusLost = if not onFocusChanged then nil else v6,
        enableFocusedWrite = v18,
        onChange = v22,
        primary = v16,
        centerOverlay = v17,
        centerOverlayTextHidden = isAudioActive,
    }
end