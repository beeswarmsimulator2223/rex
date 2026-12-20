-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.ChatInputBarV2Dictation
-- Decompile time: 23.26 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatFixBackspaceNilTargetChannel = ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel
local FFlagExpChatDictationFTUX = require(ExpChat.Flags.FFlagExpChatDictationFTUX)
local FFlagExpChatInputBarV2CornerAndTruncationFix = require(ExpChat.Flags.FFlagExpChatInputBarV2CornerAndTruncationFix)
local FFlagExpChatComposerInputBarFigmaParity = require(ExpChat.Flags.FFlagExpChatComposerInputBarFigmaParity)
local FFlagExpChatDictationStopReplacesSend = require(ExpChat.Flags.FFlagExpChatDictationStopReplacesSend)
local FFlagExpChatDictationFadeOverride = require(ExpChat.Flags.FFlagExpChatDictationFadeOverride)
local FFlagExpChatContinuousDictationIdleFade_2 = require(ExpChat.Flags.FFlagExpChatContinuousDictationIdleFade)
local u46 = FFlagExpChatDictationFadeOverride and FFlagExpChatContinuousDictationIdleFade_2
local FFlagEnableConsoleExpControls = (require(Parent.SharedFlags)).FFlagEnableConsoleExpControls
local ChannelChip = require(script.Parent.ChannelChip)
local StopCountdown = require(script.Parent.StopCountdown)

require(script.Parent.Dictation)

local DictationFTUX = require(script.Parent.Dictation.DictationFTUX)
local DictationWaveform = require(script.Parent.Dictation.DictationWaveform)
local useDictationInputBar = require(script.Parent.Dictation.useDictationInputBar)
local useDictationTextArea = require(script.Parent.Dictation.useDictationTextArea)
local DictationAffordances = require(script.Parent.Dictation.DictationAffordances)

local function lerp(a1, a2, a3) -- Line: 51; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

return React.memo(function(a1)
    -- Line: 97
    -- upvalues: Foundation (val), useDictationInputBar (val), DictationAffordances (val), React (val), u46 (val)
    -- upvalues: useDictationTextArea (val), FFlagExpChatDictationStopReplacesSend (val)
    -- upvalues: FFlagExpChatInputBarV2CornerAndTruncationFix (val), StopCountdown (val), ChannelChip (val)
    -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (val), Config (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), FFlagExpChatComposerInputBarFigmaParity (val)
    -- upvalues: DictationWaveform (val), FFlagExpChatDictationFTUX (val), DictationFTUX (val)
    -- types: a1: table
    local v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local setTransparency = a1.setTransparency
    local chatInputBarSettings = a1.chatInputBarSettings
    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local canLocalUserChatDerived = a1.canLocalUserChatDerived
    local targetChannelWidth = a1.targetChannelWidth
    local showPlaceholderText = a1.showPlaceholderText
    local v4 = a1.hasEmptyInputText == true
    local cursor = a1.cursor
    local v5 = useDictationInputBar({
        inputText = a1.inputText,
        setInputText = a1.setInputText,
        chatInputBarSettings = chatInputBarSettings,
        customTextBoxRef = a1.customTextBoxRef,
        textBoxRef = a1.textBoxRef,
        targetTextChannel = a1.targetTextChannel,
        isGlobalChatTabActive = a1.isGlobalChatTabActive,
        onDictationActivityChanged = a1.onDictationActivityChanged,
        onDictationStateChanged = a1.onDictationStateChanged,
        onSendActivated = a1.onSendActivated,
        onSendRecordingTap = a1.onSendRecordingTap,
        onTranscriptionStaged = a1.onTranscriptionStaged,
    })
    local deriveMicSendButton = DictationAffordances.deriveMicSendButton
    local v6 = {hasEmptyInputText = v4, idleSendIcon = Foundation.Enums.IconName.ArrowMediumUp}
    local Standard = if not v4 then
        Foundation.Enums.ButtonVariant.Emphasis
    else
        Foundation.Enums.ButtonVariant.Standard
    v6.idleSendVariant = Standard
    v6.idleSendActivated = a1.onSendActivated
    v6.idleSendDisabled = v4
    local v7 = deriveMicSendButton(v5, v6)
    local u74 = DictationAffordances.deriveBackgroundColors(
        v5,
        {
            defaultColor3 = chatInputBarSettings.BackgroundColor3,
            defaultTransparency = a1.chatInputBarBackgroundTransparency,
            listeningColor3 = v3.Color.Shift.Shift_200.Color3,
            listeningTransparency = v3.Color.Shift.Shift_200.Transparency,
        }
    )
    local useMemo = React.useMemo
    local v8 = {a1.transparencyValue, u74.color3, u74.baseTransparency}
    v6 = useMemo(
        function() -- Line: 141; upvalues: a1 (val), u74 (val)
            return a1.transparencyValue:map(function(a1) -- Line: 142; upvalues: u74 (upval); types: a1: number
                local v1 = {Color3 = u74.color3}
                local baseTransparency = u74.baseTransparency
                v1.Transparency = baseTransparency + (1 - baseTransparency) * a1

                return v1
            end)
        end,
        v8
    )
    local u87 = DictationAffordances.shouldPreventFade(v5, u46)
    local useMemo_2 = React.useMemo
    local v9 = {u87, a1.transparencyValue}
    v8 = useMemo_2(
        function() -- Line: 151; upvalues: u87 (val), a1 (val)
            if u87 then
                return a1.transparencyValue:map(function(a1) -- Line: 153; types: a1: number
                    return 0
                end)
            end

            return a1.transparencyValue
        end,
        v9
    )
    local v10 = useDictationTextArea(
        v5,
        {transparencyValue = a1.transparencyValue, showPlaceholderText = showPlaceholderText}
    )
    local useLongPressOverlay = v7.useLongPressOverlay
    local micGestureHandlers = v5.micGestureHandlers
    local isRecording = FFlagExpChatDictationStopReplacesSend and v5.isRecording
    local createElement = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v14 = {}
    local createElement_3 = React.createElement
    local View = Foundation.View
    local v15 = {
        LayoutOrder = 1,
        tag = {
            ["row align-y-center auto-y padding-x-xxsmall"] = true,
            ["radius-circle"] = not FFlagExpChatInputBarV2CornerAndTruncationFix,
        },
    }
    v15.cornerRadius = if not FFlagExpChatInputBarV2CornerAndTruncationFix then nil else UDim.new(0, 20)
    v15.backgroundStyle = v6
    v15.stroke = {
        Color = v3.Color.Stroke.Default.Color3,
        Transparency = setTransparency(v3.Color.Stroke.Default.Transparency, a1.transparencyValue),
    }
    v15.Position = UDim2.fromScale(0, 0)
    v15.Size = UDim2.fromScale(1, 0)
    local v16 = {
        StopCountdown = if not FFlagExpChatDictationStopReplacesSend then
            React.createElement(
                StopCountdown,
                {
                    LayoutOrder = 1,
                    countdownProgress = v5.dictation.bindings.countdownProgress,
                    onActivated = v5.dictation.stopDictation,
                    Visible = v5.dictation.bindings.isRecording,
                }
            )
        else
            nil,
    }
    local createElement_5 = React.createElement
    local v17 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(0, 0),
    }
    local v18 = {}
    local createElement_6 = React.createElement
    local v19 = {
        transparency = setTransparency(0, a1.transparencyValue),
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        onChannelChipActivated = if not FFlagExpChatFixBackspaceNilTargetChannel then
            a1.resetTargetChannel
        else
            function() -- Line: 214; upvalues: a1 (val)
                a1.resetTargetChannel(a1.isGlobalChatTabActive)
            end,
        targetTextChannelDisplayName = a1.targetTextChannelDisplayName or "",
        isChannelBarVisible = a1.isChannelBarVisible,
        developerChannelTabsEnabled = a1.developerChannelTabsEnabled,
    }
    v18.TargetChannelChip = createElement_6(ChannelChip, v19)
    local v20 = not canLocalUserChatDerived

    if v20 then
        local createElement_7 = React.createElement
        v19 = {
            BackgroundTransparency = 1,
            Selectable = true,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = Config.ChatInputBarFont,
            Text = a1.disabledChatPlaceholderText,
            Position = UDim2.fromScale(1, 0),
            Size = targetChannelWidth:map(function(a1) -- Line: 229; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        local PlaceholderColor3 = showPlaceholderText and chatInputBarSettings.PlaceholderColor3
            or chatInputBarSettings.TextColor3
        v19.TextColor3 = PlaceholderColor3
        local SpatialPanelTextSize = if not isSpatialUIEnabled then
            chatInputBarSettings.TextSize
        else
            chatInputBarSettings.SpatialPanelTextSize
        v19.TextSize = SpatialPanelTextSize
        v19.TextTransparency = setTransparency(if not showPlaceholderText then 0 else 0.5, a1.transparencyValue)
        v19.SelectionImageObject = cursor
        v19.TextWrapped = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
            not (FFlagExpChatPresetChatEnabled and showPlaceholderText and a1.shouldTruncatePlaceholder)
        else
            not showPlaceholderText
        v19.TextTruncate = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
            if not FFlagExpChatPresetChatEnabled then
                nil
            else
                if not showPlaceholderText then nil else Enum.TextTruncate.AtEnd
        else
            if not showPlaceholderText then
                if not FFlagExpChatPresetChatEnabled then
                    nil
                else
                    if not showPlaceholderText then nil else Enum.TextTruncate.AtEnd
            else
                Enum.TextTruncate.AtEnd
        v19.TextXAlignment = Enum.TextXAlignment.Left
        v19.TextYAlignment = Enum.TextYAlignment.Top
        v19.ref = a1.placeholderRef
        v20 = createElement_7("TextLabel", v19)
    end

    v18.DisabledPlaceholderLabel = v20
    v20 = canLocalUserChatDerived

    if v20 then
        local createElement_8 = React.createElement
        v19 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.fromScale(1, 0),
            Size = targetChannelWidth:map(function(a1) -- Line: 264; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        v1 = {}
        local v21 = canLocalUserChatDerived

        if v21 then
            local createElement_9 = React.createElement
            v2 = {
                AnchorPoint = Vector2.new(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundTransparency = 1,
                ClearTextOnFocus = false,
                FontFace = chatInputBarSettings.FontFace,
            }
            v2.PlaceholderText = showPlaceholderText and a1.placeholderText or ""
            v2.Selectable = if not FFlagEnableConsoleExpControls then nil else true
            v2.SelectionImageObject = cursor
            v2.Size = UDim2.fromScale(1, 0)
            v2.Text = ""
            local Color3 = if not FFlagExpChatComposerInputBarFigmaParity then
                chatInputBarSettings.PlaceholderColor3
            else
                if chatInputBarSettings.PlaceholderColor3 ~= Config.ChatInputBarPlaceholderColor then
                    chatInputBarSettings.PlaceholderColor3
                else
                    v3.DarkMode.Content.Default.Color3
            v2.PlaceholderColor3 = Color3
            v2.TextColor3 = chatInputBarSettings.TextColor3
            local SpatialPanelTextSize_2 = if not isSpatialUIEnabled then
                chatInputBarSettings.TextSize
            else
                chatInputBarSettings.SpatialPanelTextSize
            v2.TextSize = SpatialPanelTextSize_2
            v2.TextTransparency = v10.textTransparency
            v2.TextStrokeTransparency = v10.textStrokeTransparency
            v2.TextStrokeColor3 = chatInputBarSettings.TextStrokeColor3
            v2.TextWrapped = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
                true
            else
                not showPlaceholderText
            v2.TextTruncate = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
                nil
            else
                if not showPlaceholderText then nil else Enum.TextTruncate.AtEnd
            v2.TextXAlignment = Enum.TextXAlignment.Left
            v2.TextYAlignment = Enum.TextYAlignment.Top
            v2.ZIndex = 2
            v2[React.Event.Focused] = a1.onFocused
            v2[React.Event.FocusLost] = a1.onFocusLost
            v2[React.Change.Text] = a1.onTextChanged
            v2[React.Event.ReturnPressedFromOnScreenKeyboard] = a1.onReturnPressedFromOnScreenKeyboard
            local customTextBoxRef = if not chatInputBarSettings.TextBox then
                a1.textBoxRef
            else
                a1.customTextBoxRef
            v2.ref = customTextBoxRef
            v21 = createElement_9("TextBox", v2)
        end

        v1.TextBox = v21
        v20 = createElement_8("Frame", v19, v1)
    end

    v18.TextBoxContainer = v20
    local createElement_10 = React.createElement
    v19 = {BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3}
    v19.AnchorPoint = Vector2.new(0, 0.5)
    v19.Position = UDim2.fromScale(0, 0.5)
    v19.Size = UDim2.new(1, 0, 0, if not isSpatialUIEnabled then chatInputBarSettings.TextSize else chatInputBarSettings.SpatialPanelTextSize)
    v19.Visible = v5.dictation.bindings.isAudioActive
    v1 = {}
    local createElement_11 = React.createElement
    v2 = {}
    local isRecording_2 = v5.isRecording or v5.isListening
    v2.isActive = isRecording_2
    v2.audioDeviceInput = v5.dictation.audioDeviceInput
    v2.transcribedSamplesBinding = v5.transcribedSamplesBinding
    v2.transparencyValue = if not v5.isListening then
        nil
    else
        if u87 then nil else a1.transparencyValue
    v2.onSample = v5.onWaveformSample
    v1.List = createElement_11(DictationWaveform, v2)
    v18.WaveformOverlay = createElement_10("Frame", v19, v1)
    v18.UIFlexItem = React.createElement(
        "UIFlexItem",
        {FlexMode = Enum.UIFlexMode.Fill}
    )
    v18.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, v3.Padding.Medium),
            PaddingRight = UDim.new(0, v3.Padding.Medium),
            PaddingTop = UDim.new(0, 10),
        }
    )
    v16.TextContainer = createElement_5("Frame", v17, v18)
    local createElement_14 = React.createElement
    local View_2 = Foundation.View
    v17 = {
        tag = "auto-xy padding-xxsmall",
        LayoutOrder = 3,
        ref = v5.micButtonSlotRef,
        GroupTransparency = v8,
    }
    v18 = {
        TrailingStopCountdown = if not isRecording then
            nil
        else
            React.createElement(
                StopCountdown,
                {
                    countdownProgress = v5.dictation.bindings.countdownProgress,
                    onActivated = v5.dictation.stopDictation,
                }
            ),
    }
    local createElement_16 = React.createElement
    local IconButton = Foundation.IconButton
    v19 = {
        isCircular = true,
        icon = v7.icon,
        variant = v7.variant,
        size = Foundation.Enums.InputSize.Small,
        isDisabled = v7.isDisabled,
        Selectable = if not useLongPressOverlay then nil else false,
        onActivated = if not useLongPressOverlay then
            v7.onActivated
        else
            function() -- Line: 377
            end,
        Visible = if not isRecording then nil else false,
    }
    v18.SendButton = createElement_16(IconButton, v19)

    if not useLongPressOverlay or micGestureHandlers == nil then
        v20 = nil
    else
        local createElement_17 = React.createElement
        v19 = {
            Active = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            ZIndex = 2,
            Selectable = true,
            SelectionImageObject = v5.micCursor,
        }
        v19[React.Event.Activated] = micGestureHandlers[React.Event.Activated]
        v19[React.Event.InputBegan] = micGestureHandlers[React.Event.InputBegan]
        v19[React.Event.InputEnded] = micGestureHandlers[React.Event.InputEnded]
        v20 = createElement_17("TextButton", v19)
    end

    v18.InputTarget = v20
    v16.SendButtonContainer = createElement_14(View_2, v17, v18)
    v16.FTUX = if not FFlagExpChatDictationFTUX
        or not v5.ftux or not v5.ftux.shouldShow then
        nil
    else
        React.createElement(
            DictationFTUX,
            {
                anchorRef = v5.micButtonSlotRef,
                onDismiss = if not FFlagExpChatDictationFTUX then nil else v5.ftux.dismiss,
            }
        )
    v14.InputGroup = createElement_3(View, v15, v16)
    v12.Container = createElement_2("Frame", v13, v14)

    return createElement("Frame", v11, v12)
end)