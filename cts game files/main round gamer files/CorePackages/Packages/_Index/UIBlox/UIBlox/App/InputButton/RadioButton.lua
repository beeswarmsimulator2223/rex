-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.InputButton.RadioButton
-- Decompile time: 3.81 ms

local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local Images = require(Parent.UIBlox.App.ImageSet.Images)
local InputButton = require(Parent.UIBlox.Core.InputButton.InputButton)
local RoactGamepad = require(Parent.RoactGamepad)
local u39 = Roact.PureComponent:extend("RadioButton")
u39.validateProps = t.strictInterface({
    text = t.string,
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    onActivated = t.callback,
    size = t.UDim2,
    layoutOrder = t.optional(t.number),
    id = t.number,
    NextSelectionDown = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    SelectionImageObject = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
    forwardRef = t.optional(t.table),
})
u39.defaultProps = {
    text = "RadioButton Text",
    isSelected = false,
    isDisabled = false,
    layoutOrder = 0,
    isRoactGamepadEnabled = true,
}

function u39.init(a1) -- Line: 52
    function a1.onSetValue() -- Line: 53; upvalues: a1 (val)
        if not a1.props.isDisabled then
            a1.props.onActivated(a1.props.id)
        end
    end
end

function u39.render(a1)
    -- Line: 60
    -- upvalues: withStyle (val), Images (val), RoactGamepad (val), InputButton (val), Roact (val)
    return withStyle(function(a1_2)
        -- Line: 61
        -- upvalues: Images (upval), a1 (val), RoactGamepad (upval), InputButton (upval), Roact (upval)
        local v1
        local Theme = a1_2.Theme
        local v2 = Images["component_assets/circle_24_stroke_1"]
        local Color = Theme.TextDefault.Color
        local v3 = Images["component_assets/circle_16"]
        local Color_2 = Theme.TextDefault.Color
        local isSelected = a1.props.isSelected
        local Color_3 = Theme.TextDefault.Color
        local Transparency = Theme.TextDefault.Transparency

        if a1.props.isDisabled then
            Transparency = 0.5
        end

        if not isSelected then
            v1 = UDim2.new(0, 0, 0, 0)
        else
            v1 = UDim2.new(0, 18, 0, 18)
            Color_2 = Theme.SystemPrimaryDefault.Color
            Color = Theme.SystemPrimaryDefault.Color
        end

        local v4 = if not a1.props.isRoactGamepadEnabled then
            InputButton
        else
            RoactGamepad.Focusable[InputButton]
        local createElement = Roact.createElement
        local v5 = {
            text = a1.props.text,
            onActivated = a1.onSetValue,
            size = a1.props.size,
            image = v2,
            imageColor = Color,
            fillImage = v3,
            fillImageSize = v1,
            fillImageColor = Color_2,
            selectedColor = Theme.SystemPrimaryDefault.Color,
            textColor = Color_3,
            transparency = Transparency,
            layoutOrder = a1.props.layoutOrder,
            isDisabled = a1.props.isDisabled,
            isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled,
        }
        v5[Roact.Ref] = a1.props.forwardRef
        v5.NextSelectionUp = a1.props.NextSelectionUp
        v5.NextSelectionDown = a1.props.NextSelectionDown
        v5.NextSelectionLeft = a1.props.NextSelectionLeft
        v5.NextSelectionRight = a1.props.NextSelectionRight
        v5.SelectionImageObject = a1.props.SelectionImageObject

        return createElement(v4, v5)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 117; upvalues: Roact (val), u39 (val), Cryo (val)
    return Roact.createElement(
        u39,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)