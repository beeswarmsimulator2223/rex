-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationInputBar
-- Decompile time: 27.78 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagExpChatDictationFTUX = require(ExpChat.Flags.FFlagExpChatDictationFTUX)
local FFlagExpChatDictationFadeOverride = require(ExpChat.Flags.FFlagExpChatDictationFadeOverride)
local FFlagExpChatContinuousDictationIdleFade_2 = require(ExpChat.Flags.FFlagExpChatContinuousDictationIdleFade)
local u24 = FFlagExpChatDictationFadeOverride and FFlagExpChatContinuousDictationIdleFade_2
local FFlagExpChatChannelChipMaxWidth = require(ExpChat.Flags.FFlagExpChatChannelChipMaxWidth)
local Config = require(ExpChat.Config)
local ChannelChip = require(script.Parent.Parent.ChannelChip)
local DictationFTUX = require(script.Parent.DictationFTUX)
local StopCountdown = require(script.Parent.Parent.StopCountdown)
local DictationWaveform = require(script.Parent.DictationWaveform)
local useDictationInputBar = require(script.Parent.useDictationInputBar)
local useDictationTextArea = require(script.Parent.useDictationTextArea)
local DictationAffordances = require(script.Parent.DictationAffordances)

local function lerp(a1, a2, a3) -- Line: 27; types: a1: number, a2: number, a3: number
    return a1 + (a2 - a1) * a3
end

local function setTransparency(a1, a2) -- Line: 33
    return a2:map(function(a1_2) -- Line: 34; upvalues: a1 (val); types: a1_2: number
        return a1 + (1 - a1) * a1_2
    end)
end

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: Foundation (val), useDictationInputBar (val), DictationAffordances (val), React (val), u24 (val)
    -- upvalues: useDictationTextArea (val), Config (val), StopCountdown (val), ChannelChip (val)
    -- upvalues: FFlagExpChatChannelChipMaxWidth (val), DictationWaveform (val), FFlagExpChatDictationFTUX (val)
    -- upvalues: DictationFTUX (val)
    local v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local v4 = useDictationInputBar({
        inputText = a1.inputText,
        setInputText = a1.setInputText,
        chatInputBarSettings = a1.chatInputBarSettings,
        customTextBoxRef = a1.customTextBoxRef,
        textBoxRef = a1.textBoxRef,
        targetTextChannel = a1.targetTextChannel,
        isGlobalChatTabActive = a1.isGlobalChatTabActive,
        onDictationActivityChanged = a1.onDictationActivityChanged,
        onDictationStateChanged = a1.onDictationStateChanged,
        onSendRecordingTap = a1.onSendRecordingTap,
        onTranscriptionStaged = a1.onTranscriptionStaged,
    })
    local v5 = DictationAffordances.deriveMicSendButton(
        v4,
        {
            idleSendDisabled = false,
            hasEmptyInputText = a1.inputText == "",
            idleSendIcon = Foundation.Enums.IconName.PaperAirplane,
            idleSendVariant = Foundation.Enums.ButtonVariant.Emphasis,
            idleSendActivated = a1.onSendActivated,
        }
    )
    local u58 = DictationAffordances.deriveBackgroundColors(
        v4,
        {
            defaultColor3 = a1.chatInputBarSettings.BackgroundColor3,
            defaultTransparency = a1.chatInputBarBackgroundTransparency,
            listeningColor3 = v3.Color.Shift.Shift_200.Color3,
            listeningTransparency = v3.Color.Shift.Shift_200.Transparency,
        }
    )
    local useMemo = React.useMemo
    local v6 = {a1.transparencyValue, u58.color3, u58.baseTransparency}
    local v7 = useMemo(
        function() -- Line: 75; upvalues: a1 (val), u58 (val)
            return a1.transparencyValue:map(function(a1) -- Line: 76; upvalues: u58 (upval); types: a1: number
                local v1 = {Color3 = u58.color3}
                local baseTransparency = u58.baseTransparency
                v1.Transparency = baseTransparency + (1 - baseTransparency) * a1

                return v1
            end)
        end,
        v6
    )
    local u71 = DictationAffordances.shouldPreventFade(v4, u24)
    local useMemo_2 = React.useMemo
    local v8 = {u71, a1.transparencyValue}
    v6 = useMemo_2(
        function() -- Line: 87; upvalues: u71 (val), a1 (val)
            if u71 then
                return a1.transparencyValue:map(function(a1) -- Line: 89; types: a1: number
                    return 0
                end)
            end

            return a1.transparencyValue
        end,
        v8
    )
    local v9 = useDictationTextArea(
        v4,
        {
            transparencyValue = a1.transparencyValue,
            showPlaceholderText = a1.showPlaceholderText,
        }
    )
    local useLongPressOverlay = v5.useLongPressOverlay
    local micGestureHandlers = v4.micGestureHandlers
    local createElement = React.createElement
    local View = Foundation.View
    local v10 = {
        Name = "Background",
        tag = "row align-y-center gap-small size-full-0 auto-y padding-x-xsmall radius-medium",
        backgroundStyle = v7,
    }
    local v11 = {Color = Config.ChatInputBarBorderColor3}
    local ChatInputBarBorderTransparency = Config.ChatInputBarBorderTransparency
    v11.Transparency = a1.transparencyValue:map(function(a1)
        -- Line: 34
        -- upvalues: ChatInputBarBorderTransparency (val)
        -- types: a1: number
        return ChatInputBarBorderTransparency + (1 - ChatInputBarBorderTransparency) * a1
    end)
    v10.stroke = v11
    v11 = {
        StopCountdown = React.createElement(
            StopCountdown,
            {
                LayoutOrder = 1,
                countdownProgress = v4.dictation.bindings.countdownProgress,
                onActivated = v4.dictation.stopDictation,
                Visible = v4.dictation.bindings.isRecording,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(0, 0),
        SelectionBehaviorDown = a1.selectionBehavior,
        SelectionBehaviorLeft = a1.selectionBehavior,
        SelectionBehaviorRight = a1.selectionBehavior,
        SelectionBehaviorUp = a1.selectionBehavior,
        SelectionGroup = a1.selectionGroup,
    }
    local v13 = {}
    local createElement_4 = React.createElement
    local v14 = {}
    local transparencyValue_2 = a1.transparencyValue
    local u137 = 0
    v14.transparency = transparencyValue_2:map(function(a1) -- Line: 34; upvalues: u137 (val); types: a1: number
        return u137 + (1 - u137) * a1
    end)
    v14.onAbsoluteSizeChanged = a1.onChannelChipAbsoluteSizeChanged
    v14.onChannelChipActivated = a1.onChannelChipActivated
    v14.targetTextChannelDisplayName = a1.targetTextChannelDisplayName or ""
    v14.isChannelBarVisible = a1.isChannelBarVisible
    v14.developerChannelTabsEnabled = a1.developerChannelTabsEnabled
    v13.TargetChannelChip = createElement_4(ChannelChip, v14)
    local v15 = not a1.canLocalUserChat

    if v15 then
        local createElement_5 = React.createElement
        v14 = {
            BackgroundTransparency = 1,
            TextWrapped = true,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = Config.ChatInputBarFont,
            Text = a1.disabledChatPlaceholderText,
            Position = UDim2.fromScale(1, 0),
            Size = a1.targetChannelWidth:map(function(a1) -- Line: 145; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        local PlaceholderColor3 = a1.showPlaceholderText
            and a1.chatInputBarSettings.PlaceholderColor3
            or a1.chatInputBarSettings.TextColor3
        v14.TextColor3 = PlaceholderColor3
        local SpatialPanelTextSize = if not a1.isSpatialUIEnabled then
            a1.chatInputBarSettings.TextSize
        else
            a1.chatInputBarSettings.SpatialPanelTextSize
        v14.TextSize = SpatialPanelTextSize
        local u193 = if not a1.showPlaceholderText then 0 else 0.5
        v14.TextTransparency = a1.transparencyValue:map(function(a1)
            -- Line: 34
            -- upvalues: u193 (val)
            -- types: a1: number
            return u193 + (1 - u193) * a1
        end)
        v14.Selectable = a1.isPlaceholderSelectable
        v14.SelectionImageObject = a1.placeholderSelectionImageObject
        v14.TextXAlignment = Enum.TextXAlignment.Left
        v14.TextYAlignment = Enum.TextYAlignment.Top
        v14.ref = a1.placeholderRef
        v15 = createElement_5("TextLabel", v14)
    end

    v13.DisabledPlaceholderLabel = v15

    if not a1.canLocalUserChat then
        v15 = nil
    else
        local createElement_6 = React.createElement
        v14 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.fromScale(1, 0),
            Size = a1.targetChannelWidth:map(function(a1) -- Line: 169; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        v1 = {}
        local createElement_7 = React.createElement
        v2 = {
            AnchorPoint = Vector2.new(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            ClearTextOnFocus = false,
            FontFace = a1.chatInputBarSettings.FontFace,
        }
        v2.PlaceholderText = a1.showPlaceholderText and a1.placeholderText or ""
        v2.Selectable = a1.isTextBoxSelectable
        v2.SelectionImageObject = a1.cursor
        v2.Size = UDim2.fromScale(1, 0)
        v2.Text = ""
        v2.PlaceholderColor3 = a1.chatInputBarSettings.PlaceholderColor3
        v2.TextColor3 = a1.chatInputBarSettings.TextColor3
        local SpatialPanelTextSize_2 = if not a1.isSpatialUIEnabled then
            a1.chatInputBarSettings.TextSize
        else
            a1.chatInputBarSettings.SpatialPanelTextSize
        v2.TextSize = SpatialPanelTextSize_2
        v2.TextTransparency = v9.textTransparency
        v2.TextStrokeTransparency = v9.textStrokeTransparency
        v2.TextStrokeColor3 = a1.chatInputBarSettings.TextStrokeColor3
        v2.TextTruncate = if not FFlagExpChatChannelChipMaxWidth then
            nil
        else
            if not a1.showPlaceholderText then nil else Enum.TextTruncate.AtEnd
        v2.TextWrapped = if not FFlagExpChatChannelChipMaxWidth then true else not a1.showPlaceholderText
        v2.TextXAlignment = Enum.TextXAlignment.Left
        v2.TextYAlignment = Enum.TextYAlignment.Top
        v2.ZIndex = 2
        v2[React.Event.Focused] = a1.onFocused
        v2[React.Event.FocusLost] = a1.onFocusLost
        v2[React.Change.Text] = a1.onTextChanged
        v2[React.Event.ReturnPressedFromOnScreenKeyboard] = a1.onReturnPressedFromOnScreenKeyboard
        local customTextBoxRef = if not a1.chatInputBarSettings.TextBox then
            a1.textBoxRef
        else
            a1.customTextBoxRef
        v2.ref = customTextBoxRef
        v1.TextBox = createElement_7("TextBox", v2)
        v15 = createElement_6("Frame", v14, v1) or nil
    end

    v13.TextBoxContainer = v15
    local createElement_8 = React.createElement
    v14 = {BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3}
    v14.AnchorPoint = Vector2.new(0, 0.5)
    v14.Position = UDim2.fromScale(0, 0.5)
    v14.Size = UDim2.new(1, 0, 0, if not a1.isSpatialUIEnabled then a1.chatInputBarSettings.TextSize else a1.chatInputBarSettings.SpatialPanelTextSize)
    v14.Visible = v4.dictation.bindings.isAudioActive
    v1 = {}
    local createElement_9 = React.createElement
    v2 = {}
    local isRecording = v4.isRecording or v4.isListening
    v2.isActive = isRecording
    v2.audioDeviceInput = v4.dictation.audioDeviceInput
    v2.transcribedSamplesBinding = v4.transcribedSamplesBinding
    v2.transparencyValue = if not v4.isListening then
        nil
    else
        if u71 then nil else a1.transparencyValue
    v2.onSample = v4.onWaveformSample
    v1.List = createElement_9(DictationWaveform, v2)
    v13.WaveformOverlay = createElement_8("Frame", v14, v1)
    v13.UIFlexItem = React.createElement(
        "UIFlexItem",
        {FlexMode = Enum.UIFlexMode.Fill}
    )
    v11.TextArea = createElement_3("Frame", v12, v13)
    local createElement_11 = React.createElement
    local View_2 = Foundation.View
    v12 = {
        tag = "auto-xy padding-xsmall",
        LayoutOrder = 3,
        ref = v4.micButtonSlotRef,
        GroupTransparency = v6,
    }
    v13 = {}
    local createElement_12 = React.createElement
    local IconButton = Foundation.IconButton
    v14 = {
        isCircular = true,
        icon = v5.icon,
        size = Foundation.Enums.InputSize.Small,
        variant = v5.variant,
        isDisabled = v5.isDisabled,
        onActivated = if not useLongPressOverlay then
            v5.onActivated
        else
            function() -- Line: 263
            end,
        Selectable = if not useLongPressOverlay then nil else false,
    }
    v13.IconButton = createElement_12(IconButton, v14)

    if not useLongPressOverlay or micGestureHandlers == nil then
        v15 = nil
    else
        local createElement_13 = React.createElement
        v14 = {
            Active = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            ZIndex = 2,
            Selectable = true,
            SelectionImageObject = v4.micCursor,
        }
        v14[React.Event.Activated] = micGestureHandlers[React.Event.Activated]
        v14[React.Event.InputBegan] = micGestureHandlers[React.Event.InputBegan]
        v14[React.Event.InputEnded] = micGestureHandlers[React.Event.InputEnded]
        v15 = createElement_13("TextButton", v14)
    end

    v13.InputTarget = v15
    v11.MicButton = createElement_11(View_2, v12, v13)
    v11.FTUX = if not FFlagExpChatDictationFTUX
        or not v4.ftux or not v4.ftux.shouldShow then
        nil
    else
        React.createElement(
            DictationFTUX,
            {
                anchorRef = v4.micButtonSlotRef,
                onDismiss = if not FFlagExpChatDictationFTUX then nil else v4.ftux.dismiss,
            }
        )
    v11.SendIcon = React.createElement(
        Foundation.Icon,
        {
            Visible = false,
            name = Foundation.Enums.IconName.PaperAirplane,
            style = {Transparency = 0, Color3 = a1.chatInputBarSettings.PlaceholderColor3},
            size = Foundation.Enums.IconSize.Small,
        }
    )

    return createElement(View, v10, v11)
end)