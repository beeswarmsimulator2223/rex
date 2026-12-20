-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Slider.makeAppTwoKnobSlider
-- Decompile time: 2.91 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local makeAppSlider = require(Parent_4.makeAppSlider)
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
    -- upvalues: Roact (val), makeAppSlider (val), t (val), validateStyle (val), wrapStyleAndRef (val)
    local v1 = Roact.PureComponent:extend("TwoKnobAppSliderFor" .. a1)
    local u12 = makeAppSlider(a1, true)
    v1.validateProps = t.intersection(
        t.strictInterface({
            lowerValue = t.number,
            upperValue = t.number,
            min = t.number,
            max = t.number,
            stepInterval = t.optional(t.numberPositive),
            onValueChanged = t.callback,
            onDragStartLower = t.optional(t.callback),
            onDragStartUpper = t.optional(t.callback),
            onDragEnd = t.optional(t.callback),
            isDisabled = t.optional(t.boolean),
            width = t.optional(t.UDim),
            position = t.optional(t.UDim2),
            anchorPoint = t.optional(t.Vector2),
            layoutOrder = t.optional(t.integer),
            forwardedRef = t.optional(t.table),
            NextSelectionUp = t.optional(t.table),
            NextSelectionDown = t.optional(t.table),
            focusController = t.optional(t.table),
            style = validateStyle,
        }),
        function(a1) -- Line: 76
            if a1.upperValue < a1.lowerValue then
                return false, "The upper value must be greater than or equal to the lower"
            end

            return true
        end
    )
    v1.defaultProps = {stepInterval = 1, width = UDim.new(1, 0)}

    function v1.render(a1) -- Line: 91; upvalues: Roact (upval), u12 (val)
        return Roact.createElement(u12, a1.props)
    end

    return wrapStyleAndRef(v1)
end