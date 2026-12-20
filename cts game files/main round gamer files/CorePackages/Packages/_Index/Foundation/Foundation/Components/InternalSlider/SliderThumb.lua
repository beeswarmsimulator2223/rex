-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.SliderThumb
-- Decompile time: 4.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local Knob = require(Foundation.Components.Knob)
local View = require(Foundation.Components.View)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(Foundation.Enums.InputSize)

local calculateSliderFraction = require(script.Parent.calculateSliderFraction)
local getGuiInputPosition = require(script.Parent.getGuiInputPosition)
local u48 = {colorNamespace = ColorNamespace.Inverse}

return function(a1)
    -- Line: 49
    -- upvalues: React (val), calculateSliderFraction (val), getGuiInputPosition (val), Knob (val), View (val)
    -- upvalues: withCommonProps (val), PresentationContext (val), u48 (val)
    local u7 = React.useRef(a1.fraction:getValue())
    local useCallback = React.useCallback
    local v1 = {a1.fraction, a1.onDragStarted}
    local v2 = useCallback(
        function() -- Line: 52; upvalues: u7 (val), a1 (val)
            u7.current = a1.fraction:getValue()

            if a1.onDragStarted then
                a1.onDragStarted()
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.trackRef, a1.isVertical, a1.getBounds, a1.onSeek}
    local v4 = useCallback_2(
        function(a1_2, a2)
            -- Line: 59
            -- upvalues: a1 (val), calculateSliderFraction (upval), getGuiInputPosition (upval), u7 (val)
            -- types: a1_2: userdata, a2: userdata
            local current = a1.trackRef.current

            if not current then
                return
            end

            local v1 = calculateSliderFraction(getGuiInputPosition(a2, current), current, a1.isVertical)
            local v2, v3 = a1.getBounds()
            local v4 = math.clamp(v1, v2, v3)

            if v4 ~= u7.current then
                u7.current = v4
                a1.onSeek(v4)
            end
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.onDragEnded}
    v1 = useCallback_3(
        function() -- Line: 73; upvalues: a1 (val)
            if a1.onDragEnded then
                a1.onDragEnded()
            end
        end,
        v5
    )
    v3 = a1.fraction:map(function(a1_2) -- Line: 79; upvalues: a1 (val); types: a1_2: number
        if a1.isVertical then
            return (UDim2.fromScale(0.5, 1 - a1_2))
        end

        return (UDim2.fromScale(a1_2, 0.5))
    end)
    v5 = if not a1.isContained then
        Vector2.new(0.5, 0.5)
    else
        a1.fraction:map(function(a1_2) -- Line: 83; upvalues: a1 (val); types: a1_2: number
            if a1.isVertical then
                return (Vector2.new(0.5, 1 - a1_2))
            end

            return (Vector2.new(a1_2, 0.5))
        end)
    local v6 = if not a1.knobAppearance then
        nil
    else
        React.createElement(
            Knob,
            {
                size = a1.knobAppearance.size,
                style = a1.knobAppearance.style,
                stroke = a1.knobAppearance.stroke,
                hasShadow = a1.knobAppearance.hasShadow,
                testId = ("%*--knob"):format(a1.testId),
            }
        )
    local v7 = {
        AnchorPoint = a1.AnchorPoint or v5,
        Position = a1.Position or v3,
        ZIndex = a1.ZIndex or 2,
        Visible = a1.Visible,
        LayoutOrder = a1.LayoutOrder,
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
        testId = a1.testId,
    }
    local createElement_2 = React.createElement
    local v8 = withCommonProps(
        v7,
        {tag = "size-0-0 auto-xy"}
    )
    local v9 = {
        DragTarget = React.createElement(
            View,
            {tag = "size-full", ZIndex = 2, testId = ("%*--drag-target"):format(a1.testId)},
            {
                DragDetector = if a1.isDragEnabled ~= false then
                    React.createElement(
                        "UIDragDetector",
                        {
                            DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                            [React.Event.DragStart] = v2,
                            [React.Event.DragContinue] = v4,
                            [React.Event.DragEnd] = v1,
                            ["Enabled"] = not a1.isDisabled,
                        }
                    )
                else
                    nil,
            }
        ),
    }
    local v10 = if not a1.knob then
        React.createElement(
            PresentationContext.Provider,
            {value = u48},
            {Knob = v6}
        )
    else
        React.createElement(
            View,
            {tag = "size-0-0 auto-xy", testId = ("%*--custom-knob"):format(a1.testId)},
            a1.knob
        )
    v9.Knob = v10

    return createElement_2(View, v8, v9)
end