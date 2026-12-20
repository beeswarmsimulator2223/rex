-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.InteractiveToast
-- Decompile time: 4.83 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Images = require(Parent_2.App.ImageSet.Images)
local withStyle = require(Parent_2.Core.Style.withStyle)
local SpringAnimatedItem = require(Parent_2.Utility.SpringAnimatedItem)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local ToastFrame = require(Parent_4.ToastFrame)
local ToastIcon = require(Parent_4.ToastIcon)
local ToastText = require(Parent_4.ToastText)
local u45 = {dampingRatio = 1, frequency = 4}
local u46 = Images["component_assets/circle_21"]
local u52 = Rect.new(10, 10, 11, 11)
local v1 = Roact.PureComponent:extend("InteractiveToast")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    buttonProps = t.optional(
        t.strictInterface({
            buttonDimensions = t.Vector2,
            buttonText = t.string,
            onActivated = t.callback,
            buttonType = t.optional(ButtonType.isEnumValue),
        })
    ),
    iconProps = t.optional(ToastIcon.validateProps),
    iconChildren = t.optional(t.table),
    isCompact = t.optional(t.boolean),
    layoutOrder = t.optional(t.integer),
    padding = t.optional(t.numberMin(0)),
    position = t.optional(t.UDim2),
    pressed = t.optional(t.boolean),
    pressedScale = t.number,
    size = t.UDim2,
    subtitleTextProps = t.optional(ToastText.validateProps),
    textFrameSize = t.optional(t.UDim2),
    titleTextProps = ToastText.validateProps,
})
v1.defaultProps = {
    layoutOrder = 1,
    pressedScale = 0.95,
    anchorPoint = Vector2.new(0.5, 0.5),
    position = UDim2.new(0.5, 0, 0.5, 0),
    size = UDim2.new(1, 0, 1, 0),
}

function v1.render(a1)
    -- Line: 72
    -- upvalues: withStyle (val), Roact (val), ImageSetComponent (val), u46 (val), u52 (val), SpringAnimatedItem (val)
    -- upvalues: u45 (val), ToastFrame (val)
    return withStyle(function(a1_2)
        -- Line: 73
        -- upvalues: Roact (upval), ImageSetComponent (upval), a1 (val), u46 (upval), u52 (upval)
        -- upvalues: SpringAnimatedItem (upval), u45 (upval), ToastFrame (upval)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local Label = ImageSetComponent.Label
        local v1 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = a1.props.anchorPoint,
            Image = u46,
            ImageColor3 = Theme.BackgroundUIDefault.Color,
            ImageTransparency = Theme.BackgroundUIDefault.Transparency,
            LayoutOrder = a1.props.layoutOrder,
            Position = a1.props.position,
            ScaleType = Enum.ScaleType.Slice,
            Size = a1.props.size,
            SliceCenter = u52,
        }
        local v2 = {}
        local createElement_2 = Roact.createElement
        local AnimatedUIScale = SpringAnimatedItem.AnimatedUIScale
        local v3 = {springOptions = u45}
        v3.animatedValues = {scale = a1.props.pressed and a1.props.pressedScale or 1}

        function v3.mapValuesToProps(a1) -- Line: 94
            return {Scale = a1.scale}
        end

        v2.Scaler = createElement_2(AnimatedUIScale, v3)
        v2.ToastFrame = Roact.createElement(
            ToastFrame,
            {
                buttonProps = a1.props.buttonProps,
                iconProps = a1.props.iconProps,
                iconChildren = a1.props.iconChildren,
                isCompact = a1.props.isCompact,
                padding = a1.props.padding,
                subtitleTextProps = a1.props.subtitleTextProps,
                textFrameSize = a1.props.textFrameSize,
                titleTextProps = a1.props.titleTextProps,
            }
        )

        return createElement(Label, v1, v2)
    end)
end

return v1