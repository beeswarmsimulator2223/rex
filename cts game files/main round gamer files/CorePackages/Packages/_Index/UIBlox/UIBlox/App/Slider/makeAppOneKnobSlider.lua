-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Slider.makeAppOneKnobSlider
-- Decompile time: 3.66 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local makeAppSlider = require(Parent_4.makeAppSlider)
local SliderTextInput = require(Parent_4.SliderTextInput)
local withStyle = require(Parent_2.Core.Style.withStyle)
local validateStyle = require(Parent.Style.Validator.validateStyle)

local function wrapStyleAndRef(a1) -- Line: 15; upvalues: Roact (val), withStyle (val), Cryo (val)
    return Roact.forwardRef(function(a1_2, a2)
        -- Line: 16
        -- upvalues: withStyle (upval), Cryo (upval), Roact (upval), a1 (val)
        return withStyle(function(a1_3)
            -- Line: 17
            -- upvalues: Cryo (upval), a1_2 (val), a2 (val), Roact (upval), a1 (upval)
            return Roact.createElement(
                a1,
                (Cryo.Dictionary.join(
                    a1_2,
                    {style = a1_3, forwardedRef = a2}
                ))
            )
        end)
    end)
end

return function(a1)
    -- Line: 28
    -- upvalues: Roact (val), makeAppSlider (val), t (val), validateStyle (val), SliderTextInput (val)
    -- upvalues: wrapStyleAndRef (val)
    local v1 = Roact.PureComponent:extend("OneKnobAppSliderFor" .. a1)
    local u12 = makeAppSlider(a1, false)
    v1.validateProps = t.strictInterface({
        value = t.number,
        min = t.number,
        max = t.number,
        onValueChanged = t.callback,
        onDragStart = t.optional(t.callback),
        onDragEnd = t.optional(t.callback),
        stepInterval = t.optional(t.numberPositive),
        textInputEnabled = t.optional(t.boolean),
        isDisabled = t.optional(t.boolean),
        width = t.optional(t.UDim),
        position = t.optional(t.UDim2),
        anchorPoint = t.optional(t.Vector2),
        layoutOrder = t.optional(t.integer),
        forwardedRef = t.optional(t.table),
        NextSelectionUp = t.optional(t.table),
        NextSelectionDown = t.optional(t.table),
        customTrack = t.optional(t.table),
        customKnobColorLower = t.optional(t.Color3),
        customPressedKnobShadowTransparencyLower = t.optional(t.number),
        customKnobHeight = t.optional(t.number),
        customKnobBorderSize = t.optional(t.number),
        customKnobBorderColor = t.optional(t.Color3),
        style = validateStyle,
        containerRef = t.optional(t.table),
    })
    v1.defaultProps = {stepInterval = 1, textInputEnabled = false, width = UDim.new(1, 0)}

    function v1.render(a1) -- Line: 86; upvalues: Roact (upval), u12 (val), SliderTextInput (upval)
        local props = a1.props
        local v1 = {
            value = props.value,
            min = props.min,
            max = props.max,
            stepInterval = props.stepInterval,
            isDisabled = props.isDisabled,
            onValueChanged = props.onValueChanged,
            onDragStartLower = props.onDragStart,
            onDragEnd = props.onDragEnd,
            style = props.style,
            forwardedRef = props.forwardedRef,
            NextSelectionUp = props.NextSelectionUp,
            NextSelectionDown = props.NextSelectionDown,
            customTrack = props.customTrack,
            customKnobHeight = props.customKnobHeight,
            customKnobBorderColor = props.customKnobBorderColor,
            customKnobBorderSize = props.customKnobBorderSize,
            customKnobColorLower = props.customKnobColorLower,
            customPressedKnobShadowTransparencyLower = props.customPressedKnobShadowTransparencyLower,
            containerRef = props.containerRef,
        }

        if props.textInputEnabled then
            v1.width = UDim.new(1, -68)
            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(props.width.Scale, props.width.Offset, 0, 44),
                    AnchorPoint = props.anchorPoint,
                    LayoutOrder = props.layoutOrder,
                    Position = props.position,
                },
                {
                    Slider = Roact.createElement(u12, v1),
                    TextInput = Roact.createElement(
                        SliderTextInput,
                        {
                            position = UDim2.new(1, 0, 0.5, 0),
                            anchorPoint = Vector2.new(1, 0.5),
                            value = props.value,
                            min = props.min,
                            max = props.max,
                            disabled = props.isDisabled,
                            stepInterval = props.stepInterval,
                            onValueChanged = props.onValueChanged,
                        }
                    ),
                }
            )
        end

        v1.width = props.width
        v1.position = props.position
        v1.anchorPoint = props.anchorPoint
        v1.layoutOrder = props.layoutOrder

        return Roact.createElement(u12, v1)
    end

    return wrapStyleAndRef(v1)
end