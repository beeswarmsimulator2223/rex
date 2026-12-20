-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.ChatInputBarV2
-- Decompile time: 34.96 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local ChannelChip = require(script.Parent.ChannelChip)
local FFlagEnableConsoleExpControls = (require(Parent.SharedFlags)).FFlagEnableConsoleExpControls
local FFlagExpChatInputBarV2CustomSendButton = require(ExpChat.Flags.FFlagExpChatInputBarV2CustomSendButton)
local FFlagExpChatInputBarV2CornerAndTruncationFix = require(ExpChat.Flags.FFlagExpChatInputBarV2CornerAndTruncationFix)
local FFlagExpChatComposerInputBarFigmaParity = require(ExpChat.Flags.FFlagExpChatComposerInputBarFigmaParity)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatFixBackspaceNilTargetChannel = ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)

local function renderCustomSendButton(a1, a2, a3, a4)
    -- Line: 79
    -- upvalues: React (val), FFlagExpChatPresetChatGamepadEnabled (val), Foundation (val)
    -- types: a1: table, a3: boolean?, a4: function
    local ActionStandard = if not a3 then
        a2.Color.ActionEmphasis
    else
        a2.Color.ActionStandard
    local Size_800 = a2.Size.Size_800
    local createElement = React.createElement
    local v1 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0)}
    local transparencyValue = if not a3 then
        a1.transparencyValue
    else
        a1.setTransparency(0.5, a1.transparencyValue)
    v1.GroupTransparency = transparencyValue
    v1.Position = UDim2.fromScale(1, 0)
    v1.Size = UDim2.new(0, a1.sendButtonContainerWidth + 6, 1, 0)
    local v2 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v3 = {
        AutoButtonColor = false,
        BackgroundColor3 = ActionStandard.Background.Color3,
        BackgroundTransparency = ActionStandard.Background.Transparency,
        BorderSizePixel = 0,
        Selectable = if not a3 then if not FFlagExpChatPresetChatGamepadEnabled then false else nil else false,
        Size = UDim2.fromOffset(Size_800, Size_800),
        Text = "",
    }
    local v4 = if not a3 then a4 else nil
    v3[React.Event.Activated] = v4
    v2.SendButton = createElement_3(
        "TextButton",
        v3,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            IconLayout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            Icon = React.createElement(
                Foundation.Icon,
                {
                    name = Foundation.Enums.IconName.ArrowMediumUp,
                    size = Foundation.Enums.IconSize.Small,
                    style = ActionStandard.Foreground,
                }
            ),
        }
    )

    return createElement("CanvasGroup", v1, v2)
end

return React.memo(function(a1)
    -- Line: 132
    -- upvalues: Foundation (val), React (val), FFlagExpChatInputBarV2CornerAndTruncationFix (val), ChannelChip (val)
    -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (val), Config (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), FFlagExpChatComposerInputBarFigmaParity (val)
    -- upvalues: FFlagExpChatInputBarV2CustomSendButton (val), renderCustomSendButton (val)
    -- upvalues: FFlagExpChatPresetChatGamepadEnabled (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local setTransparency = a1.setTransparency
    local chatInputBarSettings = a1.chatInputBarSettings
    local chatInputBarBackgroundTransparency = a1.chatInputBarBackgroundTransparency
    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local canLocalUserChatDerived = a1.canLocalUserChatDerived
    local targetChannelWidth = a1.targetChannelWidth
    local showPlaceholderText = a1.showPlaceholderText
    local hasEmptyInputText = a1.hasEmptyInputText
    local cursor = a1.cursor
    local placeholderRef = a1.placeholderRef
    local textBoxRef = a1.textBoxRef
    local customTextBoxRef = a1.customTextBoxRef
    local onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged
    local onFocused = a1.onFocused
    local onFocusLost = a1.onFocusLost
    local onTextChanged = a1.onTextChanged
    local onReturnPressedFromOnScreenKeyboard = a1.onReturnPressedFromOnScreenKeyboard
    local onSendActivated = a1.onSendActivated
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = chatInputBarSettings.BackgroundColor3,
        BackgroundTransparency = setTransparency(chatInputBarBackgroundTransparency, a1.transparencyValue),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 0),
    }
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {}
    local v10 = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
        UDim.new(1, 0)
    else
        UDim.new(0, 20)
    v9.CornerRadius = v10
    v8.UICorner = createElement_4("UICorner", v9)
    v8.UIStroke = React.createElement(
        "UIStroke",
        {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = v2.Color.Stroke.Default.Color3,
            Transparency = setTransparency(v2.Color.Stroke.Default.Transparency, a1.transparencyValue),
        }
    )
    v8.UIPadding = React.createElement(
        "UIPadding",
        {PaddingRight = UDim.new(0, 2)}
    )
    local createElement_7 = React.createElement
    v9 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromScale(0, 0),
    }
    v9.Size = UDim2.new(1, -(a1.sendButtonContainerWidth + 6), 0, 0)
    v10 = {}
    local createElement_8 = React.createElement
    local v11 = {
        transparency = setTransparency(0, a1.transparencyValue),
        onAbsoluteSizeChanged = onAbsoluteSizeChanged,
        onChannelChipActivated = if not FFlagExpChatFixBackspaceNilTargetChannel then
            a1.resetTargetChannel
        else
            function() -- Line: 194; upvalues: a1 (val)
                a1.resetTargetChannel(a1.isGlobalChatTabActive)
            end,
        targetTextChannelDisplayName = a1.targetTextChannelDisplayName or "",
        isChannelBarVisible = a1.isChannelBarVisible,
        developerChannelTabsEnabled = a1.developerChannelTabsEnabled,
    }
    v10.TargetChannelChip = createElement_8(ChannelChip, v11)
    local v12 = not canLocalUserChatDerived

    if v12 then
        local createElement_9 = React.createElement
        v11 = {
            BackgroundTransparency = 1,
            Selectable = true,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = Config.ChatInputBarFont,
            Text = a1.disabledChatPlaceholderText,
            Position = UDim2.fromScale(1, 0),
            Size = targetChannelWidth:map(function(a1) -- Line: 209; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        local PlaceholderColor3 = showPlaceholderText and chatInputBarSettings.PlaceholderColor3
            or chatInputBarSettings.TextColor3
        v11.TextColor3 = PlaceholderColor3
        local SpatialPanelTextSize = if not isSpatialUIEnabled then
            chatInputBarSettings.TextSize
        else
            chatInputBarSettings.SpatialPanelTextSize
        v11.TextSize = SpatialPanelTextSize
        v11.TextTransparency = setTransparency(if not showPlaceholderText then 0 else 0.5, a1.transparencyValue)
        v11.SelectionImageObject = cursor
        v11.TextWrapped = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
            not (FFlagExpChatPresetChatEnabled and showPlaceholderText and a1.shouldTruncatePlaceholder)
        else
            not showPlaceholderText
        v11.TextTruncate = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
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
        v11.TextXAlignment = Enum.TextXAlignment.Left
        v11.TextYAlignment = Enum.TextYAlignment.Top
        v11.ref = placeholderRef
        v12 = createElement_9("TextLabel", v11)
    end

    v10.DisabledPlaceholderLabel = v12
    v12 = canLocalUserChatDerived

    if v12 then
        local createElement_10 = React.createElement
        v11 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = UDim2.fromScale(1, 0),
            Size = targetChannelWidth:map(function(a1) -- Line: 245; types: a1: number
                return UDim2.new(1, -(a1 + 8), 0, 0)
            end),
        }
        local v13 = {}
        local v14 = canLocalUserChatDerived

        if v14 then
            local createElement_11 = React.createElement
            local v15 = {
                AnchorPoint = Vector2.new(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundTransparency = 1,
                ClearTextOnFocus = false,
                FontFace = chatInputBarSettings.FontFace,
            }
            v15.PlaceholderText = showPlaceholderText and a1.placeholderText or ""
            v15.Selectable = if not FFlagEnableConsoleExpControls then nil else true
            v15.SelectionImageObject = cursor
            v15.Size = UDim2.fromScale(1, 0)
            v15.Text = ""
            local Color3 = if not FFlagExpChatComposerInputBarFigmaParity then
                chatInputBarSettings.PlaceholderColor3
            else
                if chatInputBarSettings.PlaceholderColor3 ~= Config.ChatInputBarPlaceholderColor then
                    chatInputBarSettings.PlaceholderColor3
                else
                    v2.DarkMode.Content.Default.Color3
            v15.PlaceholderColor3 = Color3
            v15.TextColor3 = chatInputBarSettings.TextColor3
            local SpatialPanelTextSize_2 = if not isSpatialUIEnabled then
                chatInputBarSettings.TextSize
            else
                chatInputBarSettings.SpatialPanelTextSize
            v15.TextSize = SpatialPanelTextSize_2
            v15.TextTransparency = setTransparency(if not showPlaceholderText then 0 else if FFlagExpChatComposerInputBarFigmaParity then 0 else 0.5, a1.transparencyValue)
            v15.TextStrokeTransparency = setTransparency(chatInputBarSettings.TextStrokeTransparency, a1.transparencyValue)
            v15.TextStrokeColor3 = chatInputBarSettings.TextStrokeColor3
            v15.TextWrapped = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
                not (FFlagExpChatPresetChatEnabled
                    and showPlaceholderText and a1.shouldTruncatePlaceholder)
            else
                not showPlaceholderText
            v15.TextTruncate = if not FFlagExpChatInputBarV2CornerAndTruncationFix then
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
            v15.TextXAlignment = Enum.TextXAlignment.Left
            v15.TextYAlignment = Enum.TextYAlignment.Top
            v15.ZIndex = 2
            v15[React.Event.Focused] = onFocused
            v15[React.Event.FocusLost] = onFocusLost
            v15[React.Change.Text] = onTextChanged
            v15[React.Event.ReturnPressedFromOnScreenKeyboard] = onReturnPressedFromOnScreenKeyboard
            v15.ref = if not chatInputBarSettings.TextBox then textBoxRef else customTextBoxRef
            v14 = createElement_11("TextBox", v15)
        end

        v13.TextBox = v14
        v12 = createElement_10("Frame", v11, v13)
    end

    v10.TextBoxContainer = v12
    local createElement_12 = React.createElement
    v11 = {
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
        PaddingTop = UDim.new(0, 10),
    }
    v10.UIPadding = createElement_12("UIPadding", v11)
    v8.TextContainer = createElement_7("Frame", v9, v10)

    if not FFlagExpChatInputBarV2CustomSendButton then
        local createElement_13 = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            GroupTransparency = a1.transparencyValue,
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, a1.sendButtonContainerWidth + 6, 1, 0),
        }
        v10 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local createElement_15 = React.createElement
        local IconButton = Foundation.IconButton
        v11 = {isCircular = true, icon = Foundation.Enums.IconName.ArrowMediumUp}
        local Standard = if not hasEmptyInputText then
            Foundation.Enums.ButtonVariant.Emphasis
        else
            Foundation.Enums.ButtonVariant.Standard
        v11.variant = Standard
        v11.size = Foundation.Enums.InputSize.Small
        v11.isDisabled = hasEmptyInputText
        v11.Selectable = if not FFlagExpChatPresetChatGamepadEnabled then false else nil
        v11.onActivated = onSendActivated
        v10.SendButton = createElement_15(IconButton, v11)
        v1 = createElement_13("CanvasGroup", v9, v10)
    else
        v1 = renderCustomSendButton(a1, v2, hasEmptyInputText, onSendActivated)
    end

    v8.SendButtonContainer = v1
    v6.InputGroup = createElement_3("Frame", v7, v8)
    v4.Container = createElement_2("Frame", v5, v6)

    return createElement("Frame", v3, v4)
end)