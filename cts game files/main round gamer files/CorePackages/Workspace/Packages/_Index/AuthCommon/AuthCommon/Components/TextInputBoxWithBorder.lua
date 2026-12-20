-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.TextInputBoxWithBorder
-- Decompile time: 6.05 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local PasswordBox = require(AuthCommon.Components.PasswordBox)
local GenericTextBox = require(AuthCommon.Components.GenericTextBox)
local AuthStatefulRoundCornerBorder = require(AuthCommon.Components.AuthStatefulRoundCornerBorder)
local GetFFlagEnableAuthStatefulTextInputUpdates = require(Parent.SharedFlags).GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagPasswordFieldPlaceholderColor = require(AuthCommon.Flags.FFlagPasswordFieldPlaceholderColor)
local FFlagAuthTextInputHideEmptyErrorLabel = require(Parent.SharedFlags).FFlagAuthTextInputHideEmptyErrorLabel
local v1 = Roact.PureComponent:extend(script.Name)
v1.defaultProps = {
    text = "",
    textInputHeight = 30,
    textInputListPadding = 12,
    textInputType = Enum.TextInputType.NoSuggestions,
    borderState = AuthStatefulRoundCornerBorder.BorderState.Default,
}

function v1.render(a1)
    -- Line: 56
    -- upvalues: GetFFlagEnableAuthStatefulTextInputUpdates (val), FFlagAuthTextInputHideEmptyErrorLabel (val)
    -- upvalues: withStyle (val), Roact (val), normalizeFontFace (val), AuthStatefulRoundCornerBorder (val)
    -- upvalues: PasswordBox (val), FFlagPasswordFieldPlaceholderColor (val), GenericTextBox (val)
    local props = a1.props
    local text = props.text
    local textInputType = props.textInputType
    local textInputHeight = props.textInputHeight
    local textInputListPadding = if not GetFFlagEnableAuthStatefulTextInputUpdates() then
        12
    else
        props.textInputListPadding
    local layoutOrder = props.layoutOrder
    local borderState = props.borderState
    local placeholderText = props.placeholderText
    local onChangeTextCallback = props.onChangeTextCallback
    local onFocused = props.onFocused
    local onFocusLost = props.onFocusLost
    local labelText = props.labelText
    local errorText = props.errorText

    if FFlagAuthTextInputHideEmptyErrorLabel and errorText == "" then
        errorText = nil
    end

    local maxLength = props.maxLength
    local u25 = props.textInputType == Enum.TextInputType.Password

    return (withStyle(function(a1)
        -- Line: 80
        -- upvalues: props (val), Roact (upval), layoutOrder (val), textInputListPadding (val), labelText (val)
        -- upvalues: normalizeFontFace (upval), AuthStatefulRoundCornerBorder (upval), textInputHeight (val)
        -- upvalues: GetFFlagEnableAuthStatefulTextInputUpdates (upval), borderState (val), u25 (val)
        -- upvalues: PasswordBox (upval), text (val), placeholderText (val), FFlagPasswordFieldPlaceholderColor (upval)
        -- upvalues: onChangeTextCallback (val), GenericTextBox (upval), textInputType (val), onFocused (val)
        -- upvalues: onFocusLost (val), maxLength (val), errorText (ref)
        local v1
        local Font = a1.Font.Body.Font
        local v2 = a1.Font.BaseSize * a1.Font.Body.RelativeSize
        local Color = a1.Theme.TextDefault.Color
        local Transparency = a1.Theme.TextDefault.Transparency
        local Color_2 = a1.Theme.BackgroundUIContrast.Color
        local Transparency_2 = a1.Theme.BackgroundUIContrast.Transparency
        local Color_3 = a1.Theme.UIDefault.Color
        local Color_4 = a1.Theme.TextEmphasis.Color

        if props.placeholderTextColor then
            Color_3 = props.placeholderTextColor
        end

        if props.labelTextColor then
            Color_4 = props.labelTextColor
        end

        if props.textBarColor then
            Color_2 = props.textBarColor
        end

        local createElement = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = layoutOrder,
            Size = UDim2.new(1, 0, 0, 0),
        }
        local v4 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, textInputListPadding),
                }
            ),
        }
        v4.TextBoxLabel = labelText
            and Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = labelText,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.CaptionLarge.Font),
                    TextSize = a1.Font.BaseSize * a1.Font.CaptionHeader.RelativeSize,
                    TextColor3 = Color_4,
                    TextTransparency = a1.Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            )
        local createElement_4 = Roact.createElement
        local v5 = {size = UDim2.new(1, 0, 0, textInputHeight)}
        v5.layoutOrder = if not GetFFlagEnableAuthStatefulTextInputUpdates() then layoutOrder else 2
        v5.borderState = borderState
        local v6 = {}
        local v7 = u25

        if v7 then
            local createElement_5 = Roact.createElement
            v1 = {
                ManualFocusRelease = false,
                CaptureFocusOnTapStart = true,
                LayoutOrder = if GetFFlagEnableAuthStatefulTextInputUpdates() then nil else 2,
                Size = UDim2.new(1, 0, 1, 0),
                Color = Color_2,
                Transparency = Transparency_2,
                TextSize = v2,
                TextColor = Color,
                TextTransparency = Transparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = text,
                PlaceholderText = placeholderText,
                PlaceholderColor3 = if not FFlagPasswordFieldPlaceholderColor then Color_3 else nil,
                PlaceholderColor = if not FFlagPasswordFieldPlaceholderColor then nil else Color_3,
                onChangeText = onChangeTextCallback,
            }
            v7 = createElement_5(PasswordBox, v1)
        end

        v6.PasswordBox = v7
        v7 = not u25

        if v7 then
            local createElement_6 = Roact.createElement
            v1 = {
                ClearTextOnFocus = false,
                PaddingX = 12,
                LayoutOrder = if GetFFlagEnableAuthStatefulTextInputUpdates() then nil else 2,
                Size = UDim2.new(1, 0, 1, 0),
                Text = text,
                Font = Font,
                TextSize = v2,
                TextColor = Color,
                TextTransparency = Transparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                Color = Color_2,
                Transparency = Transparency_2,
                TextInputType = textInputType,
                onChangeText = onChangeTextCallback,
                PlaceholderText = placeholderText,
                PlaceholderColor = Color_3,
                onFocused = onFocused,
                onFocusLost = onFocusLost,
                TextBoxRef = if not GetFFlagEnableAuthStatefulTextInputUpdates then nil else props.textBoxRef,
                maxLength = maxLength,
            }
            v7 = createElement_6(GenericTextBox, v1)
        end

        v6.GenericTextBox = v7
        v4.TextBox = createElement_4(AuthStatefulRoundCornerBorder, v5, v6)
        v4.ErrorText = errorText
            and Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Text = errorText,
                    TextSize = a1.Font.CaptionBody.RelativeSize * a1.Font.BaseSize,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = a1.Theme.Alert.Color,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                }
            )

        return createElement("Frame", v3, v4)
    end))
end

return v1