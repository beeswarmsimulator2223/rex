-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.TextBoxStateWrapper
-- Decompile time: 7.04 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Roact = require(Parent.Roact)

require(Parent.React)

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local withStyle = UIBlox.Style.withStyle
local FFlagAuthTextInputHideEmptyErrorLabel = require(Parent.SharedFlags).FFlagAuthTextInputHideEmptyErrorLabel
local v1 = Roact.Component:extend("TextBoxStateWrapper")
v1.defaultProps = {TextBoxLabelPadding = 12, InnerSidePadding = 0, IconSize = UDim2.new(1, 0, 1, 0)}

function v1.init(a1) -- Line: 56
    a1:setState({Focused = false, Hover = false})

    function a1.onMouseEnter() -- Line: 62; upvalues: a1 (val)
        a1:setState({Hover = true})
    end

    function a1.onMouseLeave() -- Line: 68; upvalues: a1 (val)
        a1:setState({Hover = false})
    end

    function a1.onFocused(...) -- Line: 74; upvalues: a1 (val)
        a1:setState({Focused = true})

        local props = a1.props

        if props.ChildProps.onFocused then
            props.ChildProps.onFocused(...)
        end
    end

    function a1.onFocusLost(...) -- Line: 84; upvalues: a1 (val)
        a1:setState({Focused = false})

        local props = a1.props

        if props.ChildProps.onFocusLost then
            props.ChildProps.onFocusLost(...)
        end
    end
end

function v1.render(a1)
    -- Line: 95
    -- upvalues: FFlagAuthTextInputHideEmptyErrorLabel (val), withStyle (val), Roact (val), normalizeFontFace (val)
    -- upvalues: ImageSetLabel (val), GetImageData (val), Cryo (val)
    local props = a1.props
    local HelpComponent = props.HelpComponent
    local ErrorText = props.ErrorText

    if FFlagAuthTextInputHideEmptyErrorLabel and ErrorText == "" then
        ErrorText = nil
    end

    local LabelText = props.LabelText

    return (withStyle(function(a1_2)
        -- Line: 105
        -- upvalues: props (val), a1 (val), Roact (upval), LabelText (val), normalizeFontFace (upval)
        -- upvalues: ImageSetLabel (upval), GetImageData (upval), Cryo (upval), ErrorText (ref), HelpComponent (val)
        local v1
        local Color = a1_2.Theme.UIDefault.Color
        local Transparency = a1_2.Theme.UIDefault.Transparency

        if props.ErrorState then
            Color = a1_2.Theme.Alert.Color
            Transparency = a1_2.Theme.Alert.Transparency
        elseif a1.state.Focused then
            Color = a1_2.Theme.IconEmphasis.Color
            Transparency = a1_2.Theme.IconEmphasis.Transparency
        elseif a1.state.Hover then
            Color = a1_2.Theme.IconDefault.Color
            Transparency = a1_2.Theme.IconDefault.Transparency
        end

        local createElement = Roact.createElement
        local v2 = {
            AnchorPoint = props.AnchorPoint,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = props.LayoutOrder,
            Position = props.Position,
            Size = UDim2.fromScale(1, 0),
        }
        v2[Roact.Change.AbsolutePosition] = props.onPositionChangedCallback
        local v3 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, props.TextBoxLabelPadding),
                }
            ),
        }
        v3.TextBoxLabel = LabelText
            and Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionLarge.Font),
                    Size = UDim2.fromScale(1, 0),
                    Text = LabelText,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                    TextSize = props.TextBoxLabelTextSize,
                    TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            )
        local createElement_4 = Roact.createElement
        local v4 = {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 2, Size = props.Size}
        v4[Roact.Ref] = props.buttonRef
        local v5 = {
            Border = Roact.createElement(
                ImageSetLabel,
                {
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(9, 9, 9, 9),
                    Image = GetImageData("LuaApp/buttons/buttonStroke") or "LuaApp/buttons/buttonStroke",
                    ImageColor3 = Color,
                    ImageTransparency = Transparency,
                }
            ),
            TextBox = Roact.createElement(
                props.ChildClass,
                Cryo.Dictionary.join(
                    props.ChildProps,
                    {
                        Size = UDim2.new(1, 0, 1, 0),
                        onMouseEnter = a1.onMouseEnter,
                        onMouseLeave = a1.onMouseLeave,
                        onFocused = a1.onFocused,
                        onFocusLost = a1.onFocusLost,
                    }
                )
            ),
        }
        local Icon = props.Icon
            and Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(1, -2, 0, 0),
                    AnchorPoint = Vector2.new(1, 0),
                },
                {
                    AspectRatio = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = 1}
                    ),
                    Icon = Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            Size = props.IconSize,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = props.Icon,
                            ImageColor3 = Color,
                            ImageTransparency = Transparency,
                        }
                    ),
                }
            )
        v5.IconWrapper = Icon
        v3.TextBox = createElement_4("Frame", v4, v5)
        local v6 = ErrorText

        if v6 then
            local createElement_9 = Roact.createElement
            v4 = {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                TextWrapped = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodySmall.Font),
                Size = UDim2.fromScale(1, 0),
                Text = ErrorText,
                TextColor3 = a1_2.Theme.Alert.Color,
                TextSize = a1_2.Font.CaptionBody.RelativeSize * a1_2.Font.BaseSize,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
            v5 = {}
            v1 = false

            if props.InnerSidePadding ~= 0 then
                v1 = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingRight = UDim.new(0, props.InnerSidePadding),
                        PaddingLeft = UDim.new(0, props.InnerSidePadding),
                    }
                )
            end

            v5.Padding = v1
            v6 = createElement_9("TextLabel", v4, v5)
        end

        v3.ErrorText = v6
        v6 = not ErrorText

        if v6 then
            v6 = HelpComponent

            if v6 then
                local createElement_11 = Roact.createElement
                v4 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 4,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                }
                v5 = {}
                v1 = false

                if props.InnerSidePadding ~= 0 then
                    v1 = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingRight = UDim.new(0, props.InnerSidePadding),
                            PaddingLeft = UDim.new(0, props.InnerSidePadding),
                        }
                    )
                end

                v5.Padding = v1
                v5.HelpComponent = HelpComponent
                v6 = createElement_11("Frame", v4, v5)
            end
        end

        v3.HelpComponentWrapper = v6

        return createElement("Frame", v2, v3)
    end))
end

return v1