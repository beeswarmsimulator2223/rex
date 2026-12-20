-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Slider.makeAppSlider
-- Decompile time: 7.79 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Otter = require(Parent_3.Otter)
local Colors = require(Parent.Style.Colors)
local GenericSlider = require(Parent_2.Core.Slider.GenericSlider)
local Images = require(Parent.ImageSet.Images)
local u24 = {frequency = 5}
local divideTransparency = require(Parent_2.Utility.divideTransparency)
local lerp = require(Parent_2.Utility.lerp)

return function(a1, a2)
    -- Line: 21
    -- upvalues: Roact (val), divideTransparency (val), Colors (val), lerp (val), Otter (val), u24 (val), Images (val)
    -- upvalues: GenericSlider (val)
    local v1 = Roact.PureComponent:extend("AppSliderFor" .. a1)
    v1.defaultProps = {
        textInputEnabled = false,
        stepInterval = 1,
        customPressedKnobShadowTransparencyLower = 1,
        width = UDim.new(1, 0),
    }

    function v1.init(a1_2)
        -- Line: 32
        -- upvalues: Roact (upval), divideTransparency (upval), a1 (val), Colors (upval), lerp (upval), Otter (upval)
        -- upvalues: u24 (upval)
        local v1, v2 = Roact.createBinding(0)
        a1_2.pressedProgressLower = v1
        local v3 = v2
        v1, v2 = Roact.createBinding(0)
        a1_2.pressedProgressUpper = v1
        local v4 = v2
        v1, v2 = Roact.createBinding(a1_2.props.isDisabled)
        a1_2.disabled = v1
        a1_2.setDisabled = v2
        v1, v2 = Roact.createBinding(a1_2.props.style)
        a1_2.style = v1
        a1_2.setStyle = v2
        a1_2.wasUnmounted = false
        v1 = Roact.joinBindings({
            disabled = a1_2.disabled,
            pressedProgressLower = a1_2.pressedProgressLower,
            pressedProgressUpper = a1_2.pressedProgressUpper,
            style = a1_2.style,
        })
        a1_2.trackColor = v1:map(function(a1) -- Line: 48
            return a1.style.Theme.UIMuted.Color
        end)
        a1_2.trackTransparency = v1:map(function(a1) -- Line: 52; upvalues: divideTransparency (upval)
            return divideTransparency(a1.style.Theme.UIMuted.Transparency, if not a1.disabled then 1 else 2)
        end)
        a1_2.trackFillColor = v1:map(function(a1_2) -- Line: 56; upvalues: a1 (upval)
            return a1_2.style.Theme[a1].Color
        end)
        a1_2.trackFillTransparency = v1:map(function(a1_2)
            -- Line: 60
            -- upvalues: divideTransparency (upval), a1 (upval)
            return divideTransparency(a1_2.style.Theme[a1].Transparency, if not a1_2.disabled then 1 else 2)
        end)
        a1_2.knobColorLower = v1:map(function(a1_2) -- Line: 64; upvalues: Colors (upval), a1 (upval)
            if a1_2.disabled then
                return Colors.Pumice
            end

            local v1 = Color3.new(1, 1, 1)
            local Pumice = Colors.Pumice

            if a1 ~= "SystemPrimaryDefault" then
                Pumice = a1_2.style.Theme[a1].Color
            end

            return v1:lerp(Pumice, a1_2.pressedProgressLower)
        end)
        a1_2.knobColorUpper = v1:map(function(a1_2) -- Line: 79; upvalues: Colors (upval), a1 (upval)
            if a1_2.disabled then
                return Colors.Pumice
            end

            local v1 = Color3.new(1, 1, 1)
            local Pumice = Colors.Pumice

            if a1 ~= "SystemPrimaryDefault" then
                Pumice = a1_2.style.Theme[a1].Color
            end

            return v1:lerp(Pumice, a1_2.pressedProgressUpper)
        end)
        a1_2.knobTransparency = v1:map(function(a1_2) -- Line: 94; upvalues: divideTransparency (upval), a1 (upval)
            return divideTransparency(a1_2.style.Theme[a1].Transparency, if not a1_2.disabled then 1 else 2)
        end)
        a1_2.knobShadowTransparencyLower = v1:map(function(a1) -- Line: 98; upvalues: a1_2 (val), lerp (upval)
            if a1.disabled then
                return 1
            end

            return lerp(a1.style.Theme.DropShadow.Transparency, a1_2.props.customPressedKnobShadowTransparencyLower, a1.pressedProgressLower)
        end)
        a1_2.knobShadowTransparencyUpper = v1:map(function(a1) -- Line: 107; upvalues: lerp (upval)
            if a1.disabled then
                return 1
            end

            return lerp(a1.style.Theme.DropShadow.Transparency, 1, a1.pressedProgressUpper)
        end)
        a1_2.pressedMotorLower = Otter.createSingleMotor(0)

        a1_2.pressedMotorLower:onStep(v3)

        a1_2.pressedMotorUpper = Otter.createSingleMotor(0)
        a1_2.pressedMotorUpper:onStep(v4)

        function a1_2.onDragStartLower() -- Line: 121; upvalues: a1_2 (val), Otter (upval), u24 (upval)
            if a1_2.props.onDragStartLower then
                a1_2.props.onDragStartLower()
            end

            if not a1_2.wasUnmounted then
                local v1 = u24
                a1_2.pressedMotorLower:setGoal((Otter.spring(1, v1)))
            end
        end

        function a1_2.onDragStartUpper() -- Line: 131; upvalues: a1_2 (val), Otter (upval), u24 (upval)
            if a1_2.props.onDragStartUpper then
                a1_2.props.onDragStartUpper()
            end

            if not a1_2.wasUnmounted then
                local v1 = u24
                a1_2.pressedMotorUpper:setGoal((Otter.spring(1, v1)))
            end
        end

        function a1_2.onDragEnd() -- Line: 141; upvalues: a1_2 (val), Otter (upval), u24 (upval)
            if a1_2.props.onDragEnd then
                a1_2.props.onDragEnd()
            end

            if not a1_2.wasUnmounted then
                local v1 = u24
                a1_2.pressedMotorLower:setGoal((Otter.spring(0, v1)))

                v1 = u24
                a1_2.pressedMotorUpper:setGoal((Otter.spring(0, v1)))
            end
        end
    end

    function v1.render(a1) -- Line: 153; upvalues: Images (upval), Roact (upval), a2 (val), GenericSlider (upval)
        local props = a1.props
        local customKnobColorLower = props.customKnobColorLower or a1.knobColorLower
        local v1 = {
            min = props.min,
            max = props.max,
            stepInterval = props.stepInterval,
            isDisabled = props.isDisabled,
            width = props.width,
            position = props.position,
            anchorPoint = props.anchorPoint,
            layoutOrder = props.layoutOrder,
            onValueChanged = props.onValueChanged,
            onDragStartLower = a1.onDragStartLower,
            onDragStartUpper = a1.onDragStartUpper,
            onDragEnd = a1.onDragEnd,
            trackImage = Images["component_assets/circle_16"],
            trackColor = a1.trackColor,
            trackTransparency = a1.trackTransparency,
            trackSliceCenter = Rect.new(8, 8, 8, 8),
            trackFillImage = Images["component_assets/circle_16"],
            trackFillColor = a1.trackFillColor,
            trackFillTransparency = a1.trackFillTransparency,
            trackFillSliceCenter = Rect.new(8, 8, 8, 8),
            knobImage = Images["component_assets/circle_28_padding_10"],
            knobColorLower = customKnobColorLower,
            knobColorUpper = a1.knobColorUpper,
            knobTransparency = a1.knobTransparency,
            knobImagePadding = 10,
            knobShadowImage = Images["component_assets/dropshadow_28"],
            knobShadowTransparencyLower = a1.knobShadowTransparencyLower,
            knobShadowTransparencyUpper = a1.knobShadowTransparencyUpper,
        }
        v1[Roact.Ref] = props.forwardedRef
        v1.NextSelectionUp = props.NextSelectionUp
        v1.NextSelectionDown = props.NextSelectionDown
        v1.focusController = props.focusController
        v1.customTrack = props.customTrack
        v1.customKnobHeight = props.customKnobHeight
        v1.customKnobBorderSize = props.customKnobBorderSize
        v1.customKnobBorderColor = props.customKnobBorderColor
        v1.containerRef = props.containerRef

        if not a2 then
            v1.lowerValue = props.value
        else
            v1.upperValue = props.upperValue
            v1.lowerValue = props.lowerValue
        end

        return Roact.createElement(GenericSlider, v1)
    end

    function v1.didMount(a1) -- Line: 217
        a1.pressedMotorLower:start()
        a1.pressedMotorUpper:start()
    end

    function v1.didUpdate(a1, a2) -- Line: 222; upvalues: Otter (upval), u24 (upval)
        if a2.style ~= a1.props.style then
            a1.setStyle(a1.props.style)
        end

        if a2.isDisabled ~= a1.props.isDisabled then
            a1.setDisabled(a1.props.isDisabled)

            if a1.props.isDisabled then
                local v1 = u24
                a1.pressedMotorLower:setGoal((Otter.spring(0, v1)))

                v1 = u24
                a1.pressedMotorUpper:setGoal((Otter.spring(0, v1)))
            end
        end
    end

    function v1.willUnmount(a1) -- Line: 237
        a1.wasUnmounted = true
        a1.pressedMotorLower:destroy()
        a1.pressedMotorUpper:destroy()
    end

    return v1
end