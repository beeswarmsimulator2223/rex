-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView
-- Decompile time: 39.49 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagChatInputBarGuardInvalidUtf8 = require(Parent.SharedFlags).FFlagChatInputBarGuardInvalidUtf8
local FFlagExpChatComposerTextWrap = require(Parent.SharedFlags).FFlagExpChatComposerTextWrap
local FFlagExpChatHidePlaceholderUnderOverlay = require(ChatUIPrimitives.Flags.FFlagExpChatHidePlaceholderUnderOverlay)
local FFlagExpChatComposerKeepTrayEntryMounted = require(ChatUIPrimitives.Flags.FFlagExpChatComposerKeepTrayEntryMounted)
local FFlagExpChatComposerKeepTrayEntryOnDisabledOverlay = require(ChatUIPrimitives.Flags.FFlagExpChatComposerKeepTrayEntryOnDisabledOverlay)
local FFlagExpChatComposerReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)
local FFlagExpChatAutocompleteResyncKeyboardOnPick = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local FFlagExpChatLegacyAutocompleteReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatLegacyAutocompleteReportFocusAfterPick)
local getTextLengthIfValidUtf8 = require(script.Parent.getTextLengthIfValidUtf8)
local ChannelChip = require(script.Parent.ChannelChip)

require(ChatUIPrimitives.universal.Autocomplete.AutocompleteTypes)

local ChatAutocompleteDropdown = require(script.Parent.Autocomplete.ChatAutocompleteDropdown)
local useChatAutocompleteEngine = require(script.Parent.Autocomplete.useChatAutocompleteEngine)
local useAutocompleteSources = require(ChatUIPrimitives.universal.Autocomplete.useAutocompleteSources)
local ExpressionTrayView = require(ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayView)
local useExpressionTray = require(ChatUIPrimitives.Hooks.useExpressionTray)

local function getPlaceholderText(a1)
    -- Line: 38
    -- upvalues: FFlagExpChatHidePlaceholderUnderOverlay (val)
    -- types: a1: table
    if FFlagExpChatHidePlaceholderUnderOverlay
        and a1.centerOverlay ~= nil
        and a1.centerOverlayTextHidden then
        return ""
    end

    return a1.placeholderText or ""
end

local function fade(a1, a2) -- Line: 48; types: a1: number, a2: number
    return a1 + a2 * (1 - a1)
end

local function deriveTransparency(a1, a2) -- Line: 52; upvalues: ReactIs (val); types: a1: number
    if ReactIs.isBinding(a2) then
        return a2:map(function(a1_2) -- Line: 57; upvalues: a1 (val); types: a1_2: number
            return a1 + a1_2 * (1 - a1)
        end)
    end

    return a1 + a2 * (1 - a1)
end

local function deriveBackgroundStyle(a1, a2, a3)
    -- Line: 67
    -- upvalues: ReactIs (val)
    -- types: a1: userdata, a2: number
    if ReactIs.isBinding(a3) then
        return a3:map(function(a1_2) -- Line: 73; upvalues: a1 (val), a2 (val); types: a1_2: number
            return {Color3 = a1, Transparency = a2 + a1_2 * (1 - a2)}
        end)
    end

    return {Color3 = a1, Transparency = a2 + a3 * (1 - a2)}
end

local function withVariant(a1, a2) -- Line: 82
    local v1 = table.clone(a1)
    v1.variant = a2

    return v1
end

local function renderDropdown(a1)
    -- Line: 186
    -- upvalues: React (val), ChatAutocompleteDropdown (val)
    -- types: a1: table
    if a1.props.autocomplete == nil and a1.props.autocompleteOptions == nil then
        return nil
    end

    local autocomplete = a1.autocomplete

    return React.createElement(
        ChatAutocompleteDropdown,
        {
            isOpen = autocomplete.isOpen,
            results = autocomplete.results,
            selectedIndex = autocomplete.selectedIndex,
            keyboardIndex = autocomplete.keyboardIndex,
            renderEntry = autocomplete.renderEntry,
            anchorRef = a1.barContainerRef,
            onHover = autocomplete.setSelectedIndex,
            onSelect = a1.onCommitSelection,
            onDismiss = autocomplete.dismiss,
        }
    )
end

local function renderSideChip(a1) -- Line: 204; upvalues: React (val), ChannelChip (val); types: a1: table
    return React.createElement(
        ChannelChip,
        {
            transparency = a1.transparencyValue,
            sideChipText = a1.props.sideChipText,
            showSideChip = a1.props.showSideChip,
            onSideChipActivated = a1.props.onSideChipActivated,
            onAbsoluteSizeChanged = a1.onChannelChipAbsoluteSizeChanged,
        }
    )
end

local function renderSendButton(a1) -- Line: 214; upvalues: React (val), Foundation (val); types: a1: table
    local createElement = React.createElement
    local IconButton = Foundation.IconButton
    local v1 = {isCircular = true, icon = Foundation.Enums.IconName.ArrowMediumUp}
    local Standard = if not a1.isSendDisabled then
        Foundation.Enums.ButtonVariant.Emphasis
    else
        Foundation.Enums.ButtonVariant.Standard
    v1.variant = Standard
    v1.size = Foundation.Enums.InputSize.Small
    v1.isDisabled = a1.isSendDisabled
    v1.onActivated = a1.onSendActivated

    return createElement(IconButton, v1)
end

local function renderLegacy(a1)
    -- Line: 227
    -- upvalues: React (val), Foundation (val), renderDropdown (val), deriveBackgroundStyle (val), ReactIs (val)
    -- upvalues: renderSideChip (val), normalizeFontFace (val), FFlagExpChatHidePlaceholderUnderOverlay (val)
    -- upvalues: renderSendButton (val)
    -- types: a1: table
    local createElement_10, primary, v1, v2, v3
    local tokens = a1.tokens
    local props = a1.props
    local textSize = props.textSize or tokens.Typography.CaptionMedium.FontSize
    local v4 = props.primary ~= nil
    local canChat = not a1.shouldReplaceDisabledContent
        and (if not a1.hasLeadingAction then
            not v4
        else
            not a1.isEmpty and a1.canChat and not v4)
    local v5 = if not a1.showLeadingAction then 0 else 36
    local v6 = if canChat then
        a1.sendButtonContainerWidth + 6
    else
        if not v4 then 0 else a1.sendButtonContainerWidth + 6
    local createElement = React.createElement
    local View = Foundation.View
    local v7 = {tag = "auto-y", Size = UDim2.new(1, 0, 0, 0), ref = a1.barContainerRef}
    local v8 = {Dropdown = renderDropdown(a1), TrayOverlay = a1.trayOverlay}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v9 = {tag = "auto-y", Size = UDim2.fromScale(1, 0)}
    local v10 = {}
    local createElement_3 = React.createElement
    local View_3 = Foundation.View
    local v11 = {
        LayoutOrder = 2,
        cornerRadius = UDim.new(0, 20),
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        backgroundStyle = deriveBackgroundStyle(a1.surfaceColor, 0.2, a1.transparencyValue),
    }
    local v12 = {Color = tokens.Color.Stroke.Default.Color3}
    local Transparency = tokens.Color.Stroke.Default.Transparency
    local transparencyValue = a1.transparencyValue
    v12.Transparency = if not ReactIs.isBinding(transparencyValue) then
        Transparency + transparencyValue * (1 - Transparency)
    else
        transparencyValue:map(function(a1) -- Line: 57; upvalues: Transparency (val); types: a1: number
            return Transparency + a1 * (1 - Transparency)
        end)
    v11.stroke = v12
    v11.padding = {right = UDim.new(0, 2)}
    v12 = {
        CustomDisabledContent = if not a1.shouldReplaceDisabledContent then nil else props.disabledOverlay,
    }
    v12.LeadingActionContainer = if not a1.showLeadingAction then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "position-top-left", Size = UDim2.new(0, v5, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                Action = a1.leadingAddon,
            }
        )

    if a1.shouldReplaceDisabledContent then
        v1 = nil
    else
        local v13, v14, v15
        local createElement_6 = React.createElement
        local View_5 = Foundation.View
        v2 = {tag = "auto-y", Position = UDim2.fromOffset(v5, 0)}
        v2.Size = UDim2.new(1, -(v5 + v6), 0, 0)
        v2.padding = {
            top = UDim.new(0, 10),
            bottom = UDim.new(0, 10),
            left = UDim.new(0, 10),
            right = UDim.new(0, 10),
        }
        v3 = {SideChip = renderSideChip(a1), CenterOverlay = props.centerOverlay}

        if a1.canChat then
            v13 = nil
        else
            local createElement_7 = React.createElement
            local Text = Foundation.Text
            v14 = {
                tag = "position-top-right anchor-top-right auto-y text-caption-medium text-wrap text-align-x-left text-align-y-top content-muted",
                Text = props.disabledChatPlaceholderText or "",
                Size = a1.reserveSize,
            }
            local transparencyValue_2 = a1.transparencyValue

            if not ReactIs.isBinding(transparencyValue_2) then
                v15 = transparencyValue_2 * 0.5 + 0.5
            else
                local u226 = 0.5
                v15 = transparencyValue_2:map(function(a1) -- Line: 57; upvalues: u226 (val); types: a1: number
                    return u226 + a1 * (1 - u226)
                end)
            end

            v14.TextTransparency = v15
            v13 = createElement_7(Text, v14)
        end

        v3.DisabledLabel = v13

        if not a1.canChat then
            v13 = nil
        else
            local v16
            local createElement_8 = React.createElement
            local View_6 = Foundation.View
            v14 = {tag = "position-top-right anchor-top-right auto-y", Size = a1.reserveSize}
            v15 = {}
            local createElement_9 = React.createElement
            local v17 = {
                AnchorPoint = Vector2.new(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundTransparency = 1,
                ClearTextOnFocus = false,
                MaxVisibleGraphemes = props.maximumCharacterLimit or -1,
            }
            local fontFace = props.fontFace
                or normalizeFontFace(tokens.Typography.CaptionMedium.Font)
            v17.FontFace = fontFace
            v17.PlaceholderText = if not FFlagExpChatHidePlaceholderUnderOverlay then
                props.placeholderText or ""
            else
                if props.centerOverlay == nil then
                    props.placeholderText or ""
                else
                    not props.centerOverlayTextHidden and props.placeholderText or ""
            v17.PlaceholderColor3 = a1.placeholderColor
            v17.Size = UDim2.fromScale(1, 0)
            v17.Text = props.defaultValue or ""
            v17.TextColor3 = a1.textColor
            v17.TextSize = textSize

            if props.centerOverlay == nil or not props.centerOverlayTextHidden then
                local transparencyValue_3 = a1.transparencyValue

                if not ReactIs.isBinding(transparencyValue_3) then
                    v16 = transparencyValue_3 * 1 + 0
                else
                    local u328 = 0
                    v16 = transparencyValue_3:map(function(a1) -- Line: 57; upvalues: u328 (val); types: a1: number
                        return u328 + a1 * (1 - u328)
                    end)
                end
            else
                v16 = 1
            end

            v17.TextTransparency = v16
            v17.TextWrapped = true
            v17.TextXAlignment = Enum.TextXAlignment.Left
            v17.TextYAlignment = Enum.TextYAlignment.Top
            v17.TextEditable = props.enableFocusedWrite ~= false
            v17.ZIndex = 2
            v17[React.Change.Text] = a1.onTextChanged
            v17[React.Event.ReturnPressedFromOnScreenKeyboard] = a1.onReturnPressedFromOnScreenKeyboard
            v17[React.Event.Focused] = a1.onFocused
            v17[React.Event.FocusLost] = a1.onFocusLost
            v17.ref = a1.textBoxRef
            v17.SelectionImageObject = props.selectionImageObject
            v17.Selectable = if props.selectionImageObject == nil then nil else true
            v15.TextBox = createElement_9("TextBox", v17)
            v13 = createElement_8(View_6, v14, v15)
        end

        v3.TextBoxContainer = v13
        v1 = createElement_6(View_5, v2, v3)
    end

    v12.TextContainer = v1

    if canChat then
        createElement_10 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            GroupTransparency = a1.transparencyValue,
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, a1.sendButtonContainerWidth + 6, 1, 0),
        }
        v3 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        primary = if not v4 then renderSendButton(a1) else props.primary
        v3.SendButton = primary
        v1 = createElement_10("CanvasGroup", v2, v3)
    elseif not v4 then
        v1 = nil
    else
        createElement_10 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            GroupTransparency = a1.transparencyValue,
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, a1.sendButtonContainerWidth + 6, 1, 0),
        }
        v3 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        primary = if not v4 then renderSendButton(a1) else props.primary
        v3.SendButton = primary
        v1 = createElement_10("CanvasGroup", v2, v3)
    end

    v12.SendButtonContainer = v1
    v10.InputGroup = createElement_3(View_3, v11, v12)
    v8.Container = createElement_2(View_2, v9, v10)

    return createElement(View, v7, v8)
end

local function renderComposer(a1)
    -- Line: 368
    -- upvalues: FFlagExpChatComposerTextWrap (val), React (val), Foundation (val), renderDropdown (val)
    -- upvalues: FFlagExpChatComposerKeepTrayEntryMounted (val), renderSideChip (val), ReactIs (val)
    -- upvalues: normalizeFontFace (val), FFlagExpChatHidePlaceholderUnderOverlay (val), renderSendButton (val)
    -- types: a1: table
    local v1, v2, v3
    local tokens = a1.tokens
    local props = a1.props
    local FontSize = tokens.Typography.BodyMedium.FontSize
    local v4 = props.primary ~= nil
    local v5 = not a1.shouldReplaceDisabledContent
    local v6 = a1.sendButtonContainerWidth + 6
    local v7 = FFlagExpChatComposerTextWrap and props.textWrapped == true
    local createElement = React.createElement
    local View = Foundation.View
    local v8 = {tag = "size-full-0 auto-y", ref = a1.barContainerRef}
    local v9 = {Dropdown = renderDropdown(a1), TrayOverlay = a1.trayOverlay}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v10 = {
        LeadingButton = if not FFlagExpChatComposerKeepTrayEntryMounted then
            if not a1.showLeadingAction then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {LayoutOrder = 1, tag = "auto-xy"},
                    {Action = a1.leadingAddon}
                )
        else
            if not a1.hasLeadingAction then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {LayoutOrder = 1, tag = "auto-xy", Visible = a1.showLeadingAction},
                    {Action = a1.leadingAddon}
                ),
    }
    local createElement_5 = React.createElement
    local View_5 = Foundation.View
    local v11 = {
        LayoutOrder = 2,
        tag = "grow size-0 auto-y",
        cornerRadius = UDim.new(0, if not v7 then tokens.Radius.Circle else 20),
        backgroundStyle = a1.pillBackgroundStyle,
        stroke = a1.pillStroke,
    }
    v11.sizeConstraint = {MinSize = Vector2.new(0, 40)}
    v11.padding = {right = UDim.new(0, 4)}
    local v12 = {
        CustomDisabledContent = if not a1.shouldReplaceDisabledContent then nil else props.disabledOverlay,
    }

    if a1.shouldReplaceDisabledContent then
        v1 = nil
    else
        local v13, v14, v15
        local createElement_6 = React.createElement
        local View_6 = Foundation.View
        v2 = {tag = "auto-y", ClipsDescendants = true}
        v3 = if not v7 then Vector2.new(0, 0.5) else Vector2.new(0, 0)
        v2.AnchorPoint = v3
        v3 = if not v7 then UDim2.fromScale(0, 0.5) else UDim2.fromScale(0, 0)
        v2.Position = v3
        v2.Size = UDim2.new(1, -v6, 0, 0)
        v2.padding = {
            left = UDim.new(0, 16),
            right = UDim.new(0, 4),
            top = UDim.new(0, 10),
            bottom = UDim.new(0, 10),
        }
        v3 = {SideChip = renderSideChip(a1), CenterOverlay = props.centerOverlay}

        if a1.canChat then
            v13 = nil
        else
            local createElement_7 = React.createElement
            local Text = Foundation.Text
            v14 = {
                tag = "position-top-right anchor-top-right auto-y text-body-medium text-align-x-left text-truncate-end content-muted",
                Text = props.disabledChatPlaceholderText or "",
                Size = a1.reserveSize,
            }
            local transparencyValue = a1.transparencyValue

            if not ReactIs.isBinding(transparencyValue) then
                v15 = transparencyValue * 0.5 + 0.5
            else
                local u187 = 0.5
                v15 = transparencyValue:map(function(a1) -- Line: 57; upvalues: u187 (val); types: a1: number
                    return u187 + a1 * (1 - u187)
                end)
            end

            v14.TextTransparency = v15
            v13 = createElement_7(Text, v14)
        end

        v3.DisabledLabel = v13

        if not a1.canChat then
            v13 = nil
        else
            local createElement_8 = React.createElement
            local View_7 = Foundation.View
            v14 = {tag = "position-top-right anchor-top-right auto-y clip", Size = a1.reserveSize}
            v15 = {}
            local createElement_9 = React.createElement
            local v16 = {
                AnchorPoint = Vector2.new(0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ClearTextOnFocus = false,
                MaxVisibleGraphemes = props.maximumCharacterLimit or -1,
            }
            local fontFace = props.fontFace
                or normalizeFontFace(tokens.Typography.BodyMedium.Font)
            v16.FontFace = fontFace
            v16.PlaceholderText = if not FFlagExpChatHidePlaceholderUnderOverlay then
                props.placeholderText or ""
            else
                if props.centerOverlay == nil then
                    props.placeholderText or ""
                else
                    not props.centerOverlayTextHidden and props.placeholderText or ""
            v16.PlaceholderColor3 = a1.composerPlaceholderColor
            local v17 = if not v7 then UDim2.fromScale(1, 0) else UDim2.new(1, 0, 0, 20)
            v16.Size = v17
            v16.Text = props.defaultValue or ""
            v16.TextColor3 = a1.textColor
            v16.TextSize = FontSize
            v16.TextTransparency = if props.centerOverlay == nil then
                a1.textTransparency
            else
                if not props.centerOverlayTextHidden then a1.textTransparency else 1
            v16.TextWrapped = v7
            v16.TextXAlignment = Enum.TextXAlignment.Left
            v16.TextYAlignment = Enum.TextYAlignment.Center
            v16.TextEditable = props.enableFocusedWrite ~= false
            v16.ZIndex = 2
            v16[React.Change.Text] = a1.onTextChanged
            v16[React.Event.ReturnPressedFromOnScreenKeyboard] = a1.onReturnPressedFromOnScreenKeyboard
            v16[React.Event.Focused] = a1.onFocused
            v16[React.Event.FocusLost] = a1.onFocusLost
            v16.ref = a1.textBoxRef
            v16.SelectionImageObject = props.selectionImageObject
            v16.Selectable = if props.selectionImageObject == nil then nil else true
            v15.TextBox = createElement_9("TextBox", v16)
            v13 = createElement_8(View_7, v14, v15)
        end

        v3.TextBoxContainer = v13
        v1 = createElement_6(View_6, v2, v3)
    end

    v12.TextContainer = v1

    if not v5 then
        v1 = nil
    else
        local createElement_10 = React.createElement
        v2 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            GroupTransparency = a1.pillTransparency,
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, 0, 1, 0),
        }
        v3 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local primary = if not v4 then renderSendButton(a1) else props.primary
        v3.SendButton = primary
        v1 = createElement_10("CanvasGroup", v2, v3)
    end

    v12.SendButtonContainer = v1
    v10.InputGroup = createElement_5(View_5, v11, v12)
    v9.Container = createElement_2(
        View_2,
        {tag = "row align-y-center gap-small size-full-0 auto-y"},
        v10
    )

    return createElement(View, v8, v9)
end

return React.memo(function(a1)
    -- Line: 507
    -- upvalues: Foundation (val), React (val), ReactIs (val), deriveBackgroundStyle (val), deriveTransparency (val)
    -- upvalues: useChatAutocompleteEngine (val), FFlagExpChatLegacyAutocompleteReportFocusAfterPick (val)
    -- upvalues: FFlagExpChatAutocompleteResyncKeyboardOnPick (val), useAutocompleteSources (val)
    -- upvalues: FFlagExpChatComposerReportFocusAfterPick (val), FFlagChatInputBarGuardInvalidUtf8 (val)
    -- upvalues: getTextLengthIfValidUtf8 (val), useExpressionTray (val), ExpressionTrayView (val)
    -- upvalues: FFlagExpChatComposerKeepTrayEntryOnDisabledOverlay (val)
    -- upvalues: FFlagExpChatComposerKeepTrayEntryMounted (val), renderComposer (val), renderLegacy (val)
    -- types: a1: table
    local leftAddon, v1, v2
    local u4 = Foundation.Hooks.useTokens()
    local themedColors = a1.themedColors
    local Color3 = if not themedColors then
        u4.DarkMode.Surface.Surface_100.Color3
    else
        u4.Color.Surface.Surface_100.Color3
    local Color3_2 = if not themedColors then
        u4.DarkMode.Content.Muted.Color3
    else
        u4.Color.Content.Muted.Color3
    local Color3_3 = if not themedColors then
        u4.DarkMode.Content.Emphasis.Color3
    else
        u4.Color.Content.Emphasis.Color3
    local Color3_4 = if not themedColors then
        u4.DarkMode.Content.Default.Color3
    else
        u4.Color.Content.Default.Color3
    local onChange = a1.onChange
    local onSend = a1.onSend
    local canLocalUserChat = a1.canLocalUserChat
    local u52 = a1.transparencyValue or 0
    local maximumCharacterLimit = a1.maximumCharacterLimit
    local v3 = not canLocalUserChat and a1.disabledOverlay ~= nil
    local pillStrokeStyle = a1.pillStrokeStyle
    local v4 = {canLocalUserChat, u52, pillStrokeStyle}
    local u69 = React.useMemo(
        function() -- Line: 533; upvalues: canLocalUserChat (val), pillStrokeStyle (val), u52 (val), ReactIs (upval)
            if not canLocalUserChat and pillStrokeStyle == nil then
                if not ReactIs.isBinding(u52) then
                    return u52 * 0.5 + 0.5
                end

                local u7 = 0.5

                return (u52:map(function(a1) -- Line: 57; upvalues: u7 (val); types: a1: number
                    return u7 + a1 * (1 - u7)
                end))
            end

            return u52
        end,
        v4
    )
    local v5 = {Color3, u69}
    local v6 = React.useMemo(
        function() -- Line: 538; upvalues: deriveBackgroundStyle (upval), Color3 (val), u69 (val)
            return deriveBackgroundStyle(Color3, 0.2, u69)
        end,
        v5
    )
    local v7 = {u4, u69, pillStrokeStyle, u52}
    v4 = React.useMemo(
        function() -- Line: 541; upvalues: pillStrokeStyle (val), u52 (val), ReactIs (upval), u4 (val), u69 (val)
            local v1

            if pillStrokeStyle then
                v1 = {Color = pillStrokeStyle.Color3}
                local u6 = pillStrokeStyle.Transparency or 0
                v1.Transparency = if not ReactIs.isBinding(u52) then
                    u6 + u52 * (1 - u6)
                else
                    u52:map(function(a1) -- Line: 57; upvalues: u6 (val); types: a1: number
                        return u6 + a1 * (1 - u6)
                    end)

                return v1
            end

            v1 = {Color = u4.Color.Stroke.Default.Color3}
            local Transparency = u4.Color.Stroke.Default.Transparency
            v1.Transparency = if not ReactIs.isBinding(u69) then
                Transparency + u69 * (1 - Transparency)
            else
                u69:map(function(a1) -- Line: 57; upvalues: Transparency (val); types: a1: number
                    return Transparency + a1 * (1 - Transparency)
                end)

            return v1
        end,
        v7
    )
    local v8 = {u52}
    v5 = React.useMemo(
        function() -- Line: 553; upvalues: deriveTransparency (upval), u52 (val)
            return deriveTransparency(0, u52)
        end,
        v8
    )
    v7 = React.useRef(nil)
    local u104 = a1.textBoxRef or v7
    local v9 = React.useRef(nil)
    local v10 = useChatAutocompleteEngine(u104, a1.autocomplete, if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then a1.onFocusGained else if not FFlagExpChatAutocompleteResyncKeyboardOnPick then nil else a1.onFocusGained)
    local v11 = useAutocompleteSources(u104, a1.autocompleteOptions, nil, if FFlagExpChatComposerReportFocusAfterPick then a1.onFocusGained else if not FFlagExpChatAutocompleteResyncKeyboardOnPick then nil else a1.onFocusGained)
    local u152 = if a1.autocompleteOptions == nil then v10 else v11
    local u158 = React.useRef(a1.defaultValue or "")
    local v12, u163 = React.useState(function() -- Line: 577; upvalues: a1 (val)
        return (a1.defaultValue or "") == ""
    end)
    local u167, u168 = React.useBinding(0)
    local v13 = React.useCallback(
        function(a1) -- Line: 583; upvalues: u168 (val); types: a1: userdata
            u168(a1.AbsoluteSize.X)
        end,
        {}
    )
    local Size_200 = u4.Size.Size_200
    local u183 = a1.composerLayout == true
    local v14 = {u167, Size_200, u183}
    local v15 = React.useMemo(
        function() -- Line: 589; upvalues: u183 (val), u167 (val), Size_200 (val)
            if u183 then
                return u167:map(function(a1) -- Line: 591; upvalues: Size_200 (upval); types: a1: number
                    return UDim2.new(1, -(if not (a1 > 0) then 0 else a1 + Size_200), 0, 0)
                end)
            end

            return u167:map(function(a1) -- Line: 596; upvalues: Size_200 (upval); types: a1: number
                return UDim2.new(1, -(a1 + Size_200), 0, 0)
            end)
        end,
        v14
    )
    local v16 = {onSend, u104}
    local u213 = React.useCallback(
        function() -- Line: 601; upvalues: u104 (val), onSend (val), u163 (val)
            local Text
            local current = u104.current

            if (if not current then "" else current.Text) == "" then
                return
            end

            onSend(Text)

            if current then
                current.Text = ""
            end

            u163(true)
        end,
        v16
    )
    local v17 = {u104}
    v14 = React.useCallback(
        function() -- Line: 614; upvalues: u104 (val)
            local current = u104.current

            if current then
                current:ReleaseFocus(true)
            end
        end,
        v17
    )
    local useCallback_4 = React.useCallback
    local v18 = {onChange, maximumCharacterLimit, u152.onTextChanged}
    v16 = useCallback_4(
        function(a1)
            -- Line: 621
            -- upvalues: maximumCharacterLimit (val), FFlagChatInputBarGuardInvalidUtf8 (upval)
            -- upvalues: getTextLengthIfValidUtf8 (upval), u158 (val), u163 (val), onChange (val), u152 (val)
            -- types: a1: userdata
            local Text = a1.Text

            if maximumCharacterLimit ~= nil then
                local v1

                if not FFlagChatInputBarGuardInvalidUtf8 then
                    v1 = utf8.nfcnormalize(Text)
                    local v2 = utf8.len(v1) or #v1

                    if maximumCharacterLimit < v2 then
                        a1.Text = u158.current
                        return
                    end

                    u158.current = Text
                else
                    v1 = getTextLengthIfValidUtf8(Text)

                    if v1 ~= nil then
                        if maximumCharacterLimit < v1 then
                            a1.Text = u158.current
                            return
                        end

                        u158.current = Text
                    end
                end
            end

            u163(Text == "")

            if onChange then
                onChange(Text)
            end

            u152.onTextChanged(Text)
        end,
        v18
    )
    local useCallback_5 = React.useCallback
    local v19 = {a1.onFocusGained}
    v17 = useCallback_5(
        function() -- Line: 653; upvalues: a1 (val)
            if a1.onFocusGained then
                a1.onFocusGained()
            end
        end,
        v19
    )
    local useCallback_6 = React.useCallback
    local v20 = {a1.autocompleteOptions}
    local u257 = useCallback_6(
        function(a1_2) -- Line: 662; upvalues: a1 (val), u163 (val); types: a1_2: userdata
            if a1.autocompleteOptions ~= nil then
                u163(a1_2.Text == "")
            end
        end,
        v20
    )
    local useCallback_7 = React.useCallback
    local v21 = {u152.commitSelection, u104, u257}
    v19 = useCallback_7(
        function(a1) -- Line: 668; upvalues: u152 (val), u104 (val), u257 (val); types: a1: number
            u152.commitSelection(a1)

            local current = u104.current

            if current ~= nil then
                u257(current)
            end
        end,
        v21
    )
    local useCallback_8 = React.useCallback
    local v22 = {u213, a1.onFocusLost, u104, u152.interceptSend, u257}
    v20 = useCallback_8(
        function(a1_2, a2)
            -- Line: 677
            -- upvalues: u104 (val), u152 (val), u257 (val), u213 (val), a1 (val)
            -- types: a2: boolean
            local current = u104.current

            if not current then
                if a2 then
                    u213()
                end
            elseif u152.interceptSend(current, a2) then
                u257(current)
            elseif a2 then
                u213()
            end

            if a1.onFocusLost then
                a1.onFocusLost()
            end
        end,
        v22
    )
    local v23 = {canLocalUserChat}

    React.useEffect(
        function() -- Line: 697; upvalues: canLocalUserChat (val), u163 (val)
            if not canLocalUserChat then
                u163(true)
            end
        end,
        v23
    )

    v21 = useExpressionTray(a1.expressionTray)
    v22 = nil
    v23 = nil

    if v21 ~= nil and v21.isVisible then
        local createElement = React.createElement
        v1 = table.clone(v21)
        v1.variant = "entry"
        v22 = createElement(ExpressionTrayView, v1)
        local createElement_2 = React.createElement
        v1 = table.clone(v21)
        v1.variant = "overlay"
        v23 = createElement_2(ExpressionTrayView, v1)
    end

    local v24 = (if v22 == nil then a1.leftAddon else v22) ~= nil

    if not FFlagExpChatComposerKeepTrayEntryOnDisabledOverlay then
        v1 = v24 and v12 and not v3
    else
        v2 = v24

        if v2 then
            v2 = v12

            if v2 then
                v2 = true

                if v22 == nil then
                    v2 = not v3
                end
            end
        end

        v1 = v2
    end

    if FFlagExpChatComposerKeepTrayEntryMounted then
        local isOpen = false

        if a1.composerLayout == true then
            isOpen = false

            if v21 ~= nil then
                isOpen = v21.isOpen

                if isOpen then
                    isOpen = not v1
                end
            end
        end

        local onPressedOutside = if v21 == nil then nil else v21.onPressedOutside
        local v25 = {isOpen, onPressedOutside}

        React.useEffect(
            function() -- Line: 733; upvalues: isOpen (val), onPressedOutside (val)
                if isOpen and onPressedOutside ~= nil then
                    onPressedOutside()
                end
            end,
            v25
        )
    end

    local v26 = true

    if a1.autocomplete ~= nil then
        v26 = a1.autocompleteOptions == nil
    end

    assert(v26, "Pass autocomplete or autocompleteOptions, not both")

    v2 = {
        sendButtonContainerWidth = 30,
        tokens = u4,
        props = a1,
        leadingAddon = leftAddon,
        trayOverlay = v23,
        canChat = canLocalUserChat,
        isEmpty = v12,
        isSendDisabled = v12 or not canLocalUserChat,
        hasLeadingAction = v24,
        showLeadingAction = v1,
        shouldReplaceDisabledContent = v3,
        transparencyValue = u52,
        textColor = Color3_3,
        surfaceColor = Color3,
        placeholderColor = Color3_2,
        composerPlaceholderColor = Color3_4,
        pillTransparency = u69,
        pillBackgroundStyle = v6,
        pillStroke = v4,
        textTransparency = v5,
        textBoxRef = u104,
        barContainerRef = v9,
        reserveSize = v15,
        autocomplete = u152,
        onChannelChipAbsoluteSizeChanged = v13,
        onSendActivated = u213,
        onCommitSelection = v19,
        onReturnPressedFromOnScreenKeyboard = v14,
        onTextChanged = v16,
        onFocused = v17,
        onFocusLost = v20,
    }

    if a1.composerLayout == true then
        return renderComposer(v2)
    end

    return renderLegacy(v2)
end)