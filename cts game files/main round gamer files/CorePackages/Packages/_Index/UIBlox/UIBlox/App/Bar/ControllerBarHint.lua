-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Bar.ControllerBarHint
-- Decompile time: 2.84 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local KeyLabel = require(Parent.Menu.KeyLabel.KeyLabel)
local ControllerBarHintInternalPadding = require(script.Parent.BarConstants).ControllerBarHintInternalPadding
local v1 = Roact.PureComponent:extend("ControllerBarHint")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    keyCode = t.enum(Enum.KeyCode),
    text = t.string,
    maxWidth = t.optional(t.number),
    hintTextSize = t.optional(t.number),
})

function v1.render(a1)
    -- Line: 34
    -- upvalues: withStyle (val), Roact (val), ControllerBarHintInternalPadding (val), KeyLabel (val)
    -- upvalues: GenericTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 35
        -- upvalues: Roact (upval), a1 (val), ControllerBarHintInternalPadding (upval), KeyLabel (upval)
        -- upvalues: GenericTextLabel (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            AutomaticSize = Enum.AutomaticSize.X,
        }
        local v2 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, ControllerBarHintInternalPadding),
                }
            ),
        }
        v2.ControllerBarHintIcon = Roact.createElement(
            KeyLabel,
            {LayoutOrder = 1, iconThemeKey = "IconEmphasis", keyCode = a1.props.keyCode}
        )
        local createElement_4 = Roact.createElement
        local v3 = {BackgroundTransparency = 1, LayoutOrder = 2, TextSize = a1.props.hintTextSize}
        v3.maxSize = a1.props.maxWidth and Vector2.new(a1.props.maxWidth) or nil
        v3.fontStyle = Font.Header2
        v3.colorStyle = Theme.TextEmphasis
        v3.AutomaticSize = not a1.props.maxWidth and Enum.AutomaticSize.X or nil
        v3.TextTransparency = Theme.TextEmphasis.TextTransparency
        v3.fluidSizing = not not a1.props.maxWidth
        v3.Text = a1.props.text
        v3.TextTruncate = a1.props.maxWidth and Enum.TextTruncate.AtEnd or nil
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v3.TextYAlignment = Enum.TextYAlignment.Center
        v2.ControllerBarHintText = createElement_4(GenericTextLabel, v3)

        return createElement("Frame", v1, v2)
    end)
end

return v1