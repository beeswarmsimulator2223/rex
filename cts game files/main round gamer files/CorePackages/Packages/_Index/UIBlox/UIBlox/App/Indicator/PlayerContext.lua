-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.PlayerContext
-- Decompile time: 6.92 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local ControlState = require(Core.Control.Enum.ControlState)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local withStyle = require(Core.Style.withStyle)
local getContentStyle = require(Core.Button.getContentStyle)
local getIconSize = require(App.ImageSet.getIconSize)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local IconSize = require(App.ImageSet.Enum.IconSize)
local validateFontInfo = require(Parent_2.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent_2.Core.Style.Validator.validateTypographyInfo)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local v1 = Roact.PureComponent:extend("PlayerContext")
local u69 = {[ControlState.Default] = "TextDefault"}
local u72 = {[ControlState.Default] = "IconOnHover", [ControlState.Hover] = "IconDefault"}
v1.validateProps = t.strictInterface({
    text = t.optional(t.string),
    icon = t.optional(t.union(t.string, t.table)),
    iconSize = t.optional(
        t.intersection(
            t.UDim2,
            function(a1) -- Line: 33
                if a1.X.Scale == 0 and a1.Y.Scale == 0 then
                    return true
                end

                return false, "Only Offset values are allowed"
            end
        )
    ),
    iconColor = t.optional(t.Color3),
    iconTransparency = t.optional(t.number),
    onActivated = t.optional(t.callback),
    Selectable = t.optional(t.boolean),
    fontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    textHeight = t.optional(t.number),
    textColorStyle = t.optional(validateColorInfo),
    iconPadding = t.optional(t.number),
    iconTextSpacing = t.optional(t.number),
    layoutOrder = t.optional(t.number),
    horizontalAlignment = t.optional(t.EnumItem),
    textXAlignment = t.optional(t.EnumItem),
})
v1.defaultProps = {
    text = "",
    Selectable = true,
    textHeight = 28,
    iconPadding = 4,
    iconTextSpacing = 4,
    layoutOrder = 1,
    iconSize = UDim2.fromOffset(getIconSize(IconSize.Small), getIconSize(IconSize.Small)),
    horizontalAlignment = Enum.HorizontalAlignment.Left,
    textXAlignment = Enum.TextXAlignment.Left,
}

function v1.init(a1) -- Line: 87
    a1.state = {}
end

function v1.render(a1)
    -- Line: 91
    -- upvalues: withStyle (val), getContentStyle (val), u72 (val), u69 (val), Roact (val), ImageSetComponent (val)
    -- upvalues: GenericTextLabel (val)
    local controlState = a1.state.controlState
    local text = a1.props.text
    local icon = a1.props.icon
    local iconSize = a1.props.iconSize
    local horizontalAlignment = a1.props.horizontalAlignment
    local onActivated = a1.props.onActivated

    return withStyle(function(a1_2)
        -- Line: 101
        -- upvalues: getContentStyle (upval), u72 (upval), controlState (val), u69 (upval), onActivated (val), a1 (val)
        -- upvalues: iconSize (val), Roact (upval), horizontalAlignment (val), icon (val), ImageSetComponent (upval)
        -- upvalues: text (val), GenericTextLabel (upval)
        local v1 = getContentStyle(u72, controlState, a1_2)
        local v2 = getContentStyle(u69, controlState, a1_2)
        local v3 = onActivated and v1 or v2
        local iconTransparency = a1.props.iconTransparency

        if not a1.props.iconTransparency then
            iconTransparency = if not a1.props.iconColor then v3.Transparency else 0
        end

        local iconColor = a1.props.iconColor

        if not a1.props.iconColor then
            iconColor = v3.Color
        end

        local textHeight = a1.props.textHeight
        local textColorStyle = a1.props.textColorStyle or (if not onActivated then v2 else v1)
        local iconPadding = a1.props.iconPadding
        local iconTextSpacing = a1.props.iconTextSpacing
        local v4 = iconSize.X.Offset + iconPadding * 2
        local v5 = iconSize.Y.Offset + iconPadding * 2
        local fontStyle = a1.props.fontStyle or a1_2.Font.CaptionHeader
        local createElement = Roact.createElement
        local v6 = {
            Size = UDim2.new(1, 0, 0, textHeight),
            BackgroundTransparency = 1,
            Selectable = a1.props.Selectable,
        }
        v6.Active = not not onActivated
        v6.LayoutOrder = a1.props.layoutOrder
        v6[Roact.Event.Activated] = onActivated
        local v7 = {}
        local createElement_2 = Roact.createElement
        local v8 = {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = horizontalAlignment,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, iconTextSpacing),
        }
        v7.UIListLayout = createElement_2("UIListLayout", v8)
        v7.IconFrame = icon
            and Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromOffset(v4, v5)},
                {
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        }
                    ),
                    icon = Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = iconSize,
                            Image = icon,
                            ImageColor3 = iconColor,
                            ImageTransparency = iconTransparency,
                        }
                    ),
                }
            )
        local v9 = text

        if v9 then
            local createElement_6 = Roact.createElement
            v8 = {
                TextWrapped = true,
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, if not icon then 0 else -(v4 + iconTextSpacing), 0, 0),
                Text = text,
                TextXAlignment = a1.props.textXAlignment,
                fontStyle = fontStyle,
                colorStyle = textColorStyle,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            v9 = createElement_6(GenericTextLabel, v8)
        end

        v7.Text = v9

        return createElement("ImageButton", v6, v7)
    end)
end

return v1