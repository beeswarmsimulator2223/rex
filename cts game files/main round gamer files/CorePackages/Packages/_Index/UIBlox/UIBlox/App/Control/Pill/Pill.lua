-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Pill.Pill
-- Decompile time: 10.29 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Foundation = require(Parent_3.Foundation)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local withStyle = require(Core.Style.withStyle)
local validateImageSetData = require(Core.ImageSet.Validator.validateImageSetData)
local ControlState = require(Core.Control.Enum.ControlState)
local Interactable = require(Core.Control.Interactable)
local getContentStyle = require(Core.Button.getContentStyle)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local v1 = Roact.PureComponent:extend("Pill")
v1.validateProps = t.strictInterface({
    text = t.optional(t.string),
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    isLoading = t.optional(t.boolean),
    icon = t.union(t.string, validateImageSetData),
    onActivated = t.callback,
})
v1.defaultProps = {text = "", isSelected = false, isDisabled = false, isLoading = false}

function v1.init(a1) -- Line: 56; upvalues: ControlState (val)
    a1.state = {controlState = ControlState.Initialize}
end

function v1.render(a1)
    -- Line: 62
    -- upvalues: withStyle (val), ControlState (val), getContentStyle (val), getIconSize (val), IconSize (val)
    -- upvalues: GetTextSize (val), GetFontFromFontStyle (val), Roact (val), Interactable (val), ImageSetComponent (val)
    -- upvalues: GenericTextLabel (val), Skeleton (val), Radius (val)
    return withStyle(function(a1_2)
        -- Line: 63
        -- upvalues: a1 (val), ControlState (upval), getContentStyle (upval), getIconSize (upval), IconSize (upval)
        -- upvalues: GetTextSize (upval), GetFontFromFontStyle (upval), Roact (upval), Interactable (upval)
        -- upvalues: ImageSetComponent (upval), GenericTextLabel (upval), Skeleton (upval), Radius (upval)
        local v1
        local Font = a1_2.Font
        local isSelected = a1.props.isSelected
        local isDisabled = a1.props.isDisabled
        local isLoading = a1.props.isLoading
        local icon = a1.props.icon
        local text = a1.props.text
        local onActivated = a1.props.onActivated
        local v2 = {}
        local v3 = if not isSelected then "IconDefault" else "SystemPrimaryContent"
        v2[ControlState.Default] = v3
        v3 = if not isSelected then "IconEmphasis" else "SystemPrimaryContent"
        v2[ControlState.Hover] = v3
        local v4 = {}
        local v5 = if not isSelected then "TextDefault" else "SystemPrimaryContent"
        v4[ControlState.Default] = v5
        v5 = if not isSelected then "TextEmphasis" else "SystemPrimaryContent"
        v4[ControlState.Hover] = v5
        v3 = {}
        local v6 = if not isSelected then "BackgroundUIDefault" else "SystemPrimaryDefault"
        v3[ControlState.Default] = v6
        v6 = if not isSelected then "BackgroundUIDefault" else "SystemPrimaryOnHover"
        v3[ControlState.Hover] = v6
        v5 = getContentStyle(v2, a1.state.controlState, a1_2)
        v6 = getContentStyle(v4, a1.state.controlState, a1_2)
        local v7 = getContentStyle(v3, a1.state.controlState, a1_2)
        local v8 = getIconSize(IconSize.Small)
        local v9 = Font.CaptionHeader.RelativeSize * Font.BaseSize
        local X = GetTextSize(text, v9, GetFontFromFontStyle(Font.CaptionHeader), Vector2.new(10000, 10000)).X
        local v10 = X + 24
        local v11 = 240 - (28 + v8)

        if isLoading then
            v1 = Roact.createElement(
                Skeleton,
                {
                    Size = UDim2.fromOffset(v10 + 4 + v8, 28),
                    radius = Radius.Circle,
                }
            )
        else
            local createElement = Roact.createElement
            local v12 = {
                Size = UDim2.new(0, v10 + 4 + v8, 0, 28),
                BackgroundColor3 = v7.Color,
                BackgroundTransparency = v7.Transparency,
                AutoButtonColor = false,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                isDisabled = isDisabled,
            }
            local v13 = not isLoading and onActivated or nil
            v12[Roact.Event.Activated] = v13

            function v12.onStateChanged(a1_2, a2) -- Line: 108; upvalues: a1 (upval)
                a1:setState({controlState = a2})
            end

            local v14 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        Padding = UDim.new(0, 0),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
            }
            local createElement_3 = Roact.createElement
            local v15 = {
                ClipsDescendants = true,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, X + 4 + v8, 1, 0),
            }
            local v16 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        Padding = UDim.new(0, 4),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
            }
            local createElement_5 = Roact.createElement
            local Label = ImageSetComponent.Label
            local v17 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v8, v8),
                Image = icon,
                ImageColor3 = v5.Color,
                ImageTransparency = v5.Transparency,
            }
            v16.Icon = createElement_5(Label, v17)
            local v18 = false

            if 0 < (string.len(text)) then
                local createElement_6 = Roact.createElement
                v17 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(X, v9),
                }
                local v19 = {}
                local createElement_7 = Roact.createElement
                local v20 = GenericTextLabel
                local v21 = {
                    Text = text,
                    BackgroundTransparency = 1,
                    fontStyle = Font.CaptionHeader,
                    colorStyle = v6,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.fromOffset(v11, v9),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
                v21[Roact.Ref] = a1.PillText
                v19.PillText = createElement_7(v20, v21)
                v19[1] = Roact.createElement(
                    "UISizeConstraint",
                    {MaxSize = Vector2.new(v11, 28)}
                )
                v18 = createElement_6("Frame", v17, v19)
            end

            v16.TextArea = v18
            v16.UISizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(216, 28)}
            )
            v14.Content = createElement_3("Frame", v15, v16)
            v14.UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            )
            v14.UISizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(240, 28)}
            )
            v1 = createElement(Interactable, v12, v14)
                or Roact.createElement(
                    Skeleton,
                    {
                        Size = UDim2.fromOffset(v10 + 4 + v8, 28),
                        radius = Radius.Circle,
                    }
                )
        end

        return v1
    end)
end

return v1