-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.PhoneNumberTextBox
-- Decompile time: 8.09 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local CoreGui = game:GetService("CoreGui")
local Roact = require(Parent.Roact)

require(Parent.React)

local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local CountryCodeSelector = require(AuthCommon.Components.CountryCodeSelector)

require(AuthCommon.Common.Types)

local v1 = Roact.Component:extend("PhoneNumberTextBox")
local Portal = Roact.Portal
v1.defaultProps = {CountryCodeSize = 70, InnerPadding = 12}

function v1.init(a1) -- Line: 58
    a1:setState({CountryCodeHover = false, CountryCodeSearchVisible = false})

    function a1.CountryCodeMouseEnter() -- Line: 64; upvalues: a1 (val)
        a1:setState({CountryCodeHover = true})
    end

    function a1.CountryCodeMouseLeave() -- Line: 70; upvalues: a1 (val)
        a1:setState({CountryCodeHover = false})
    end

    function a1.OpenCountryCode() -- Line: 76; upvalues: a1 (val)
        a1:setState({CountryCodeSearchVisible = true})

        local props = a1.props

        if props.phoneCountryCodeSelectorCallback then
            props.phoneCountryCodeSelectorCallback(true)
        end
    end

    function a1.CloseCountryCode() -- Line: 87; upvalues: a1 (val)
        a1:setState({CountryCodeSearchVisible = false})

        local props = a1.props

        if props.phoneCountryCodeSelectorCallback then
            props.phoneCountryCodeSelectorCallback(false)
        end
    end

    function a1.SelectCountryCode(a1_2) -- Line: 98; upvalues: a1 (val)
        local props = a1.props

        if props.SetCountryCode then
            props.SetCountryCode(a1_2)
        end

        a1.CloseCountryCode()
    end
end

function v1.render(a1)
    -- Line: 107
    -- upvalues: withStyle (val), GetTextSize (val), Roact (val), ImageSetLabel (val), GetImageData (val)
    -- upvalues: normalizeFontFace (val), Portal (val), CoreGui (val), CountryCodeSelector (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 109
        -- upvalues: props (val), GetTextSize (upval), Roact (upval), ImageSetLabel (upval), GetImageData (upval)
        -- upvalues: normalizeFontFace (upval), a1 (val), Portal (upval), CoreGui (upval), CountryCodeSelector (upval)
        local Color = props.Color
        local Color_2 = a1_2.Theme.BackgroundMuted.Color
        local Transparency = props.Transparency
        local v1 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
        local Color_3 = a1_2.Theme.TextDefault.Color
        local Transparency_2 = a1_2.Theme.TextDefault.Transparency
        local Color_4 = a1_2.Theme.UIDefault.Color
        local PlaceholderText = props.PlaceholderText
        local v2 = props.Text or ""
        local TextInputTypeOverride = props.TextInputTypeOverride or Enum.TextInputType.Phone
        local v3 = " +" .. props.CountryCode.prefix
        local v4 = math.max(GetTextSize(v3, v1, a1_2.Tokens.Typography.BodyLarge.Font, Vector2.new(10000, 10000)).X + props.InnerPadding * 2, props.CountryCodeSize)
        local createElement = Roact.createElement
        local v5 = {
            Size = props.Size,
            Position = props.Position,
            AnchorPoint = props.AnchorPoint,
            LayoutOrder = props.LayoutOrder,
            BackgroundTransparency = 1,
            Text = "",
        }
        v5[Roact.Event.MouseEnter] = props.onMouseEnter
        v5[Roact.Event.MouseLeave] = props.onMouseLeave
        local v6 = {}
        local createElement_2 = Roact.createElement
        local v7 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, -v4 - 2, 1, 0),
            Position = UDim2.new(0, v4 + 2, 0, 0),
        }
        local v8 = {
            Background = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 18, 1, 0),
                    Position = UDim2.new(0, -18, 0, 0),
                    Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
                    ImageColor3 = Color,
                    ImageTransparency = Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 9, 9),
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v9 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.new(1, -props.InnerPadding * 2, 1, 0),
            Position = UDim2.new(0, props.InnerPadding, 0, 0),
            PlaceholderColor3 = Color_4,
            PlaceholderText = props.PlaceholderText,
            Text = v2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color_3,
            TextSize = v1,
            TextInputType = TextInputTypeOverride,
            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
            ClearTextOnFocus = false,
        }
        v9[Roact.Event.Focused] = props.onFocused
        v9[Roact.Event.FocusLost] = props.onFocusLost
        v9[Roact.Change.Text] = props.onChangeText
        v8.InputField = createElement_4("TextBox", v9)
        v6.InputWrapper = createElement_2("Frame", v7, v8)
        local createElement_5 = Roact.createElement
        v7 = {
            Size = UDim2.new(0, v4, 1, 0),
            ZIndex = 2,
            Text = "",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
        }
        v7[Roact.Event.MouseEnter] = a1.CountryCodeMouseEnter
        v7[Roact.Event.MouseLeave] = a1.CountryCodeMouseLeave
        v7[Roact.Event.Activated] = a1.OpenCountryCode
        v8 = {}
        local createElement_6 = Roact.createElement
        v9 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 18, 1, 0),
            Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
        }
        v9.ImageColor3 = a1.state.CountryCodeHover and Color_2 or Color
        v9.ImageTransparency = Transparency
        v9.ScaleType = Enum.ScaleType.Slice
        v9.SliceCenter = Rect.new(8, 8, 9, 9)
        v8.Background = createElement_6(ImageSetLabel, v9)
        v8.Prefix = Roact.createElement(
            "TextLabel",
            {
                ZIndex = 2,
                BackgroundTransparency = 1,
                RichText = true,
                Size = UDim2.new(1, -props.InnerPadding, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Right,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                Text = "<u>" .. v3 .. "</u>",
                TextSize = v1,
                TextColor3 = Color_3,
                TextTransparency = Transparency_2,
            }
        )
        v6.CountryCodeButton = createElement_5("TextButton", v7, v8)
        v6.Divider = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                ZIndex = 2,
                BackgroundColor3 = Color_2,
                Size = UDim2.new(0, 2, 1, 0),
                Position = UDim2.new(0, v4, 0, 0),
                BackgroundTransparency = Transparency,
            }
        )
        local createElement_9 = Roact.createElement
        local v10 = Portal
        v8 = {
            CountryCodeSelectionGui = Roact.createElement(
                "ScreenGui",
                {
                    Enabled = true,
                    DisplayOrder = 13,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {
                    CountryCodeSelector = Roact.createElement(
                        CountryCodeSelector,
                        {
                            WidgetVisible = a1.state.CountryCodeSearchVisible,
                            CloseCallback = a1.CloseCountryCode,
                            SelectionCallback = a1.SelectCountryCode,
                        }
                    ),
                }
            ),
        }
        v6.CountryCodePortal = createElement_9(
            v10,
            {target = CoreGui},
            v8
        )

        return createElement("TextButton", v5, v6)
    end)
end

return v1