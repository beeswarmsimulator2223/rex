-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Slider.Slider
-- Decompile time: 92.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Constants = require(Foundation.Constants)
local GuiService = require(Foundation.Utility.Wrappers.Services).GuiService
local InputMode = require(Foundation.Utility.Input.InputMode)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useBindable = require(Foundation.Utility.useBindable)
local useLastInputMode = require(Foundation.Utility.Input.useLastInputMode)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local calculateSliderFraction = require(Foundation.Components.InternalSlider.calculateSliderFraction)
local calculateSliderStepValue = require(Foundation.Components.InternalSlider.calculateSliderStepValue)
local calculateSliderValueFraction = require(Foundation.Components.InternalSlider.calculateSliderValueFraction)
local getGuiInputPosition = require(Foundation.Components.InternalSlider.getGuiInputPosition)
local getSelectionEntryDirection = require(Foundation.Components.InternalSlider.getSelectionEntryDirection)
local useSliderCaptureKeys = require(Foundation.Components.InternalSlider.useSliderCaptureKeys)
local useSliderDirectionalInput = require(script.Parent.useSliderDirectionalInput)
local InputSize = require(Foundation.Enums.InputSize)
local Visibility = require(Foundation.Enums.Visibility)
local Orientation = require(Foundation.Enums.Orientation)
local SliderVariant = require(Foundation.Enums.SliderVariant)
local SliderType = require(Foundation.Enums.SliderType)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local ControlState = require(Foundation.Enums.ControlState)
local CursorType = require(Foundation.Enums.CursorType)
local InternalSlider = require(Foundation.Components.InternalSlider)
local SizeAnchor = require(Foundation.Components.InternalSlider.SizeAnchor)
local SliderKnob = require(Foundation.Components.InternalSlider.SliderKnob)
local SliderThumb = require(Foundation.Components.InternalSlider.SliderThumb)
local SliderTrack = require(Foundation.Components.InternalSlider.SliderTrack)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useSliderValue = require(Foundation.Components.InternalSlider.useSliderValue)
local CursorComponent = require(Foundation.Providers.Cursor.CursorComponent)
local Flags = require(Foundation.Utility.Flags)
local Knob = require(Foundation.Components.Knob)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local usePresentationContext = PresentationContext.usePresentationContext
local useSliderVariants = require(Foundation.Components.InternalSlider.useSliderVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u189 = {isDisabled = false, isContained = false, testId = "--foundation-slider"}
u189.range = NumberRange.new(0, 1)
u189.size = InputSize.Medium
u189.width = UDim.new(1, 0)
u189.orientation = Orientation.Horizontal
u189.variant = SliderVariant.Standard
u189.knobVisibility = Visibility.Auto
local u202 = {colorNamespace = ColorNamespace.Inverse}
local u204 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
}
local u209 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Escape,
    SelectionBehaviorRight = Enum.SelectionBehavior.Escape,
    SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
    SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
}
local u214 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
}

return React.forwardRef(function(a1, a2)
    -- Line: 162
    -- upvalues: Flags (val), withDefaults (val), u189 (val), Orientation (val), SliderType (val), useTokens (val)
    -- upvalues: useSliderVariants (val), useSliderValue (val), React (val), View (val), SliderKnob (val)
    -- upvalues: SliderTrack (val), InternalSlider (val), withCommonProps (val), useBindable (val)
    -- upvalues: PresentationContext (val), u202 (val), Knob (val), blendTransparencies (val), SizeAnchor (val)
    -- upvalues: calculateSliderValueFraction (val), ControlState (val), useLastInputMode (val), ReactUtils (val)
    -- upvalues: useSliderCaptureKeys (val), GuiService (val), Visibility (val), calculateSliderStepValue (val)
    -- upvalues: InputMode (val), calculateSliderFraction (val), getGuiInputPosition (val)
    -- upvalues: useSliderDirectionalInput (val), getSelectionEntryDirection (val), usePresentationContext (val)
    -- upvalues: getKnobSize (val), SliderThumb (val), u214 (val), CursorType (val), CursorComponent (val)
    -- upvalues: Constants (val), u204 (val), u209 (val), StateLayerAffordance (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

    if Flags.FoundationSliderRebuild then
        local u7 = withDefaults(a1, u189)
        local u12 = u7.orientation == Orientation.Vertical
        local u18 = a1.type == SliderType.Range
        local u30 = useSliderVariants(useTokens(), u7.size, u7.variant, u12)

        if Flags.FoundationSliderSharedPieces then
            local u38 = useSliderValue(a1, u7.range, u7.testId)
            return React.createElement(
                InternalSlider,
                withCommonProps(
                    u7,
                    {
                        thumbs = u38.thumbs,
                        onValueChanged = u38.onValueChanged,
                        renderThumb = React.useCallback(
                            function(a1, a2)
                                -- Line: 174
                                -- upvalues: u7 (val), u18 (val), React (upval), View (upval), SliderKnob (upval)
                                -- upvalues: u30 (val), u38 (val)
                                -- types: a1: number
                                if u7.knob then
                                    if u18 then
                                        return u7.knob
                                    end

                                    return React.createElement(
                                        View,
                                        {
                                            tag = "size-0-0 auto-xy",
                                            Visible = a2.isVisible,
                                            testId = ("%*--custom-knob"):format(u7.testId),
                                        },
                                        u7.knob
                                    )
                                end

                                local createElement_2 = React.createElement
                                local v1 = SliderKnob
                                local v2 = {
                                    size = u7.size,
                                    variant = u30.knob,
                                    isVisible = a2.isVisible,
                                    isDragging = a2.isDragging,
                                }
                                local v3 = if not u18 then
                                    ("%*--knob"):format(u7.testId)
                                else
                                    ("%*--knob"):format(u38.thumbs[a1].testId)
                                v2.testId = v3

                                return createElement_2(v1, v2)
                            end,
                            {
                                u7.knob,
                                u7.size,
                                u7.testId,
                                u18,
                                u30,
                                u38.thumbs,
                            }
                        ),
                        renderTrack = React.useCallback(
                            function(a1)
                                -- Line: 200
                                -- upvalues: React (upval), SliderTrack (upval), u30 (val), u18 (val), u38 (val)
                                -- upvalues: u7 (val), u12 (val)
                                return React.createElement(
                                    SliderTrack,
                                    {
                                        bar = u30.bar,
                                        fill = u30.fill,
                                        isRange = u18,
                                        thumbSpan = a1,
                                        singleValue = u38.singleValue,
                                        range = u7.range,
                                        isVertical = u12,
                                        testId = u7.testId,
                                    }
                                )
                            end,
                            {
                                u7.range,
                                u7.testId,
                                u18,
                                u12,
                                u38.singleValue,
                                u30,
                            }
                        ),
                        range = u7.range,
                        step = u7.step,
                        size = u7.size,
                        width = u7.width,
                        orientation = u7.orientation,
                        isDisabled = u7.isDisabled,
                        isContained = u7.isContained,
                        knobVisibility = u7.knobVisibility,
                        onDragStarted = u7.onDragStarted,
                        onDragEnded = u7.onDragEnded,
                        ref = a2,
                    }
                )
            )
        end

        local u92 = useBindable(if a1.type ~= SliderType.Range then a1.value else 0)
        local u104 = useBindable(if a1.type ~= SliderType.Range then NumberRange.new(0) else a1.value)
        local useMemo = React.useMemo
        local v11 = {u18, u104, u92, u7.range.Min, u7.range.Max, u7.testId}
        local u122 = useMemo(
            function() -- Line: 241; upvalues: u18 (val), u104 (val), u7 (val), u92 (val)
                if not u18 then
                    return {
                        {
                            value = u92:map(function(a1) -- Line: 260; upvalues: u7 (upval); types: a1: number
                                return (math.clamp(a1, u7.range.Min, u7.range.Max))
                            end),
                            testId = ("%*--thumb"):format(u7.testId),
                        },
                    }
                end

                return {
                    {
                        value = u104:map(function(a1) -- Line: 245; types: a1: userdata
                            return a1.Min
                        end),
                        testId = ("%*--min"):format(u7.testId),
                    },
                    {
                        value = u104:map(function(a1) -- Line: 251; types: a1: userdata
                            return a1.Max
                        end),
                        testId = ("%*--max"):format(u7.testId),
                    },
                }
            end,
            v11
        )

        return React.createElement(
            InternalSlider,
            withCommonProps(
                u7,
                {
                    thumbs = u122,
                    onValueChanged = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 268
                            -- upvalues: a1 (val), SliderType (upval), u104 (val)
                            -- types: a1_2: number, a2: number
                            if a1.type ~= SliderType.Range then
                                if a1.onValueChanged then
                                    a1.onValueChanged(a2)
                                end

                                return
                            end

                            if not a1.onValueChanged then
                                return
                            end

                            local v1 = u104:getValue()
                            a1.onValueChanged(if a1_2 ~= 1 then NumberRange.new(v1.Min, a2) else NumberRange.new(a2, v1.Max))
                        end,
                        {a1.type, a1.onValueChanged, u104}
                    ),
                    renderThumb = React.useCallback(
                        function(a1, a2)
                            -- Line: 284
                            -- upvalues: u7 (val), u18 (val), React (upval), View (upval), PresentationContext (upval)
                            -- upvalues: u202 (upval), Knob (upval), u30 (val), blendTransparencies (upval), u122 (val)
                            -- types: a1: number
                            local v1

                            if u7.knob then
                                if u18 then
                                    return u7.knob
                                end

                                return React.createElement(
                                    View,
                                    {
                                        tag = "size-0-0 auto-xy",
                                        Visible = a2.isVisible,
                                        testId = ("%*--custom-knob"):format(u7.testId),
                                    },
                                    u7.knob
                                )
                            end

                            local createElement_2 = React.createElement
                            local Provider = PresentationContext.Provider
                            local v2 = {}
                            local createElement_3 = React.createElement
                            local v3 = {size = u7.size}
                            v3.style = if a2.isVisible then
                                if not a2.isDragging then
                                    u30.knob.style
                                else
                                    u30.knob.dragStyle
                            else
                                {Transparency = 1, Color3 = u30.knob.style.Color3}

                            if not u30.knob.stroke then
                                v1 = nil
                            else
                                v1 = {
                                    Color = u30.knob.stroke.Color,
                                    Thickness = u30.knob.stroke.Thickness,
                                }
                                v1.Transparency = blendTransparencies(if typeof(u30.knob.stroke.Transparency) ~= "number" then nil else u30.knob.stroke.Transparency, if not a2.isVisible then 1 else 0)
                            end

                            v3.stroke = v1
                            v3.hasShadow = u30.knob.hasShadow
                            v1 = if not u18 then
                                ("%*--knob"):format(u7.testId)
                            else
                                ("%*--knob"):format(u122[a1].testId)
                            v3.testId = v1
                            v2.Knob = createElement_3(Knob, v3)

                            return createElement_2(
                                Provider,
                                {value = u202},
                                v2
                            )
                        end,
                        {u7.knob, u7.size, u7.testId, u18, u30, u122}
                    ),
                    renderTrack = React.useCallback(
                        function(a1)
                            -- Line: 324
                            -- upvalues: u18 (val), React (upval), View (upval), u30 (val), u7 (val), Flags (upval)
                            -- upvalues: SizeAnchor (upval), u12 (val), u92 (val), calculateSliderValueFraction (upval)
                            local v1, v2, v3

                            if not u18 then
                                local createElement_2 = React.createElement
                                v2 = {
                                    tag = u30.fill.tag,
                                    AnchorPoint = if not u12 then nil else Vector2.new(0, 1),
                                    Position = if not u12 then nil else UDim2.fromScale(0, 1),
                                    Size = u92:map(function(a1)
                                        -- Line: 342
                                        -- upvalues: calculateSliderValueFraction (upval), u7 (upval), u12 (upval)
                                        -- types: a1: number
                                        local v1 = calculateSliderValueFraction(a1, u7.range)

                                        if u12 then
                                            return (UDim2.fromScale(1, v1))
                                        end

                                        return (UDim2.fromScale(v1, 1))
                                    end),
                                    testId = ("%*--fill"):format(u7.testId),
                                }
                                v3 = {
                                    SizeAnchor = if not Flags.FoundationSliderAutoSizeFix then
                                        nil
                                    else
                                        React.createElement(SizeAnchor),
                                }
                                v1 = createElement_2(View, v2, v3)
                            else
                                local createElement = React.createElement
                                v2 = {
                                    tag = u30.fill.tag,
                                    Position = a1:map(function(a1) -- Line: 328
                                        return a1.Position
                                    end),
                                    Size = a1:map(function(a1) -- Line: 331
                                        return a1.Size
                                    end),
                                    testId = ("%*--fill"):format(u7.testId),
                                }
                                v3 = {
                                    SizeAnchor = if not Flags.FoundationSliderAutoSizeFix then
                                        nil
                                    else
                                        React.createElement(SizeAnchor),
                                }
                                v1 = createElement(View, v2, v3)
                            end

                            local createElement_3 = React.createElement
                            v2 = View
                            v3 = {tag = u30.bar.tag}
                            local v4 = if not u12 then
                                UDim2.new(1, 0, 0, u30.bar.height)
                            else
                                UDim2.new(0, u30.bar.height, 1, 0)
                            v3.Size = v4
                            v3.testId = ("%*--bar"):format(u7.testId)

                            return createElement_3(
                                v2,
                                v3,
                                {Fill = v1}
                            )
                        end,
                        {u7.range, u7.testId, u18, u12, u92, u30}
                    ),
                    range = u7.range,
                    step = u7.step,
                    size = u7.size,
                    width = u7.width,
                    orientation = u7.orientation,
                    isDisabled = u7.isDisabled,
                    isContained = u7.isContained,
                    knobVisibility = u7.knobVisibility,
                    onDragStarted = u7.onDragStarted,
                    onDragEnded = u7.onDragEnded,
                    ref = a2,
                }
            )
        )
    end

    local u181 = withDefaults(a1, u189)
    local u186 = u181.orientation == Orientation.Vertical
    local u192 = a1.type == SliderType.Range
    local value_3 = if a1.type ~= SliderType.Range then a1.value else 0
    local onValueChanged = if a1.type ~= SliderType.Range then a1.onValueChanged else nil
    local onValueChanged_2 = if a1.type ~= SliderType.Range then nil else a1.onValueChanged
    local v12 = useTokens()
    local u217, u218 = React.useState(ControlState.Initialize)
    local u222, u223 = React.useState(false)
    local u227, u228 = React.useState(false)
    local u238 = nil
    local u239 = nil

    if Flags.FoundationSliderCapture then
        local v13, v14 = React.useState(false)
        u238 = v13
        u239 = v14
    end

    local u249 = nil
    local u250 = nil

    if Flags.FoundationSliderCapture then
        local v15, v16 = React.useState(false)
        u249 = v15
        u250 = v16
    end

    local u257 = if not Flags.FoundationSliderCapture then nil else React.useRef(nil)
    local u264 = if not Flags.FoundationSliderCapture then nil else React.useRef(nil)
    local u271 = if not Flags.FoundationSliderCapture then nil else React.useRef(false)
    local u275 = React.useRef(false)
    local u279, u280 = React.useState(false)
    local u305 = (useBindable(value_3)):map(function(a1) -- Line: 408; upvalues: u181 (val)
        return (math.clamp(a1, u181.range.Min, u181.range.Max))
    end)
    local u322 = useBindable(if a1.type ~= SliderType.Range then NumberRange.new(0) else a1.value)
    local u326 = React.useRef(nil)
    local u330 = React.useRef(0)
    local v17, u336 = React.useBinding(UDim2.new())
    local v18, u342 = React.useBinding(UDim2.new())
    local v19 = {u186}
    local u359 = React.useCallback(
        function(a1) -- Line: 419; upvalues: u186 (val), u336 (val), u342 (val); types: a1: number
            if u186 then
                u336(UDim2.fromScale(0, a1 - 1))
                u342(UDim2.fromScale(0, a1))

                return
            end

            u336(UDim2.fromScale(-a1, 0))
            u342(UDim2.fromScale(1 - a1, 0))
        end,
        v19
    )
    local u363 = React.useRef(0)
    local u365 = useLastInputMode()
    local u369 = React.useRef(nil)

    React.useImperativeHandle(
        a2,
        function() -- Line: 433; upvalues: u369 (val)
            return u369.current
        end,
        {}
    )

    local v20, v21 = React.useBinding(nil)
    local v22 = ReactUtils.useComposedRef(u369, v21)
    local u409 = useSliderVariants(v12, u181.size, u181.variant, u186)
    local v23 = {u409, u227, u222, u192}
    local u440 = React.useMemo(
        function() -- Line: 442; upvalues: u227 (val), u409 (val), u222 (val), u192 (val)
            if not u227 then
                return {Transparency = 1, Color3 = u409.knob.style.Color3}
            end

            if u222 and not u192 then
                return u409.knob.dragStyle
            end

            return u409.knob.style
        end,
        v23
    )
    local u461 = true

    if u217 ~= ControlState.Selected then
        u461 = true

        if u217 ~= ControlState.SelectedPressed then
            u461 = Flags.FoundationSliderCapture and u238
        end
    end

    if not Flags.FoundationSliderCapture then
        v23 = nil
    else
        local v24 = {u238, u192, u249}
        v23 = React.useCallback(
            function() -- Line: 455; upvalues: u238 (ref), u192 (val), u250 (ref), u249 (ref), u239 (ref)
                if not u238 then
                    u239(true)
                    return
                end

                if not u192 then
                    return
                end

                u250(not u249)
            end,
            v24
        )
    end

    if Flags.FoundationSliderCapture then
        useSliderCaptureKeys(u461 and not u181.isDisabled, v23)
    end

    if Flags.FoundationSliderCapture then
        local useEffect = React.useEffect
        v1 = {u181.isDisabled}

        useEffect(
            function() -- Line: 470; upvalues: u181 (val), u239 (ref)
                if u181.isDisabled then
                    u239(false)
                end
            end,
            v1
        )

        React.useEffect(
            function() -- Line: 476; upvalues: GuiService (upval), u369 (val), u257 (val), u264 (val)
                local SelectedObject = GuiService.SelectedObject
                local v1 = true

                if SelectedObject ~= u369.current then
                    v1 = false

                    if SelectedObject ~= nil then
                        v1 = false

                        if u369.current ~= nil then
                            v1 = SelectedObject:IsDescendantOf(u369.current)

                            if v1 then
                                v1 = false

                                if SelectedObject ~= u257.current then
                                    v1 = SelectedObject ~= u264.current
                                end
                            end
                        end
                    end
                end

                if v1 then
                    GuiService.SelectedObject = u257.current
                end

                local u36 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                    -- Line: 477
                    -- upvalues: GuiService (upval), u369 (upval), u257 (upval), u264 (upval)
                    local SelectedObject = GuiService.SelectedObject
                    local v1 = true

                    if SelectedObject ~= u369.current then
                        v1 = false

                        if SelectedObject ~= nil then
                            v1 = false

                            if u369.current ~= nil then
                                v1 = SelectedObject:IsDescendantOf(u369.current)

                                if v1 then
                                    v1 = false

                                    if SelectedObject ~= u257.current then
                                        v1 = SelectedObject ~= u264.current
                                    end
                                end
                            end
                        end
                    end

                    if v1 then
                        GuiService.SelectedObject = u257.current
                    end
                end)

                return function() -- Line: 495; upvalues: u36 (val)
                    u36:Disconnect()
                end
            end,
            {}
        )

        v1 = {u238}
        React.useEffect(
            function() -- Line: 500; upvalues: u238 (ref), GuiService (upval), u264 (val), u239 (ref)
                if not u238 then
                    return
                end

                GuiService.SelectedObject = u264.current
                local u12 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                    -- Line: 506
                    -- upvalues: GuiService (upval), u264 (upval), u239 (upval)
                    if GuiService.SelectedObject ~= u264.current then
                        u239(false)
                    end
                end)

                return function() -- Line: 511; upvalues: u12 (val)
                    u12:Disconnect()
                end
            end,
            v1
        )
    end

    local useEffect_4 = React.useEffect
    v1 = {u181.knobVisibility, u217, u222, u181.isDisabled, u461}

    useEffect_4(
        function()
            -- Line: 518
            -- upvalues: u181 (val), u228 (val), Visibility (upval), u461 (val), u222 (val), u217 (val)
            -- upvalues: ControlState (upval)
            if u181.isDisabled then
                u228(false)
                return
            end

            if u181.knobVisibility == Visibility.None then
                u228(u461)
                return
            end

            if u181.knobVisibility == Visibility.Always then
                u228(true)
                return
            end

            local v1 = u222

            if not v1 then
                v1 = true

                if u217 ~= ControlState.Hover then
                    v1 = true

                    if u217 ~= ControlState.Selected then
                        v1 = u217 == ControlState.Pressed
                    end
                end
            end

            u228(v1)
        end,
        v1
    )

    v1 = {u305, onValueChanged}
    local u616 = React.useCallback(
        function(a1) -- Line: 543; upvalues: u305 (val), onValueChanged (val); types: a1: number
            if a1 ~= u305:getValue() and onValueChanged then
                onValueChanged(a1)
            end
        end,
        v1
    )
    local v25 = {u322, onValueChanged_2}
    local u640 = React.useCallback(
        function(a1) -- Line: 551; upvalues: u322 (val), onValueChanged_2 (val); types: a1: userdata
            local v1 = u322:getValue()

            if onValueChanged_2 then
                if typeof(v1) ~= "NumberRange"
                    or a1.Min ~= v1.Min
                    or a1.Max ~= v1.Max then
                    onValueChanged_2(a1)
                end
            end
        end,
        v25
    )
    local useCallback_10 = React.useCallback
    local v26 = {u181.onDragStarted}
    local u667 = useCallback_10(
        function(a1)
            -- Line: 561
            -- upvalues: u280 (val), Flags (upval), u250 (ref), u223 (val), u181 (val)
            -- types: a1: boolean
            u280(a1)

            if Flags.FoundationSliderCapture then
                u250(a1)
            end

            u223(true)

            if u181.onDragStarted then
                u181.onDragStarted()
            end
        end,
        v26
    )
    local useCallback_11 = React.useCallback
    local v27 = {u181.onDragEnded}
    local u673 = useCallback_11(
        function() -- Line: 572; upvalues: u223 (val), u181 (val)
            u223(false)

            if u181.onDragEnded then
                u181.onDragEnded()
            end
        end,
        v27
    )
    local v28 = {u667}
    v26 = React.useCallback(
        function() -- Line: 579; upvalues: u667 (val)
            u667(false)
        end,
        v28
    )
    local v29 = {u667}
    v27 = React.useCallback(
        function() -- Line: 582; upvalues: u667 (val)
            u667(true)
        end,
        v29
    )
    local useCallback_14 = React.useCallback
    local v30 = {u181.range.Min, u181.range.Max}
    local u694 = useCallback_14(
        function(a1) -- Line: 586; upvalues: u181 (val); types: a1: number
            return (math.clamp((a1 - u181.range.Min) / (u181.range.Max - u181.range.Min), 0, 1))
        end,
        v30
    )
    local useCallback_15 = React.useCallback
    local v31 = {u181.range.Min, u181.range.Max}
    local u703 = useCallback_15(
        function(a1) -- Line: 589; upvalues: u181 (val); types: a1: number
            return u181.range.Min + a1 * (u181.range.Max - u181.range.Min)
        end,
        v31
    )
    local useCallback_16 = React.useCallback
    local v32 = {u703, u181.step, u181.range}
    local u711 = useCallback_16(
        function(a1)
            -- Line: 592
            -- upvalues: u703 (val), u181 (val), calculateSliderStepValue (upval)
            -- types: a1: number
            local v1 = u703(a1)

            if u181.step then
                return (calculateSliderStepValue(v1, u181.step, u181.range))
            end

            return v1
        end,
        v32
    )
    local useCallback_17 = React.useCallback
    local v33 = {u322, u694, u181.step, u703, u181.range.Min}
    local u722 = useCallback_17(
        function() -- Line: 598; upvalues: u694 (val), u322 (val), u181 (val), u703 (val)
            local v1 = u694(u322:getValue().Max)

            if u181.step and 0 < u181.step then
                v1 = u694(u181.range.Min + (math.floor((u703(v1) - u181.range.Min) / u181.step + 0.5)) * u181.step)
            end

            return 0, v1
        end,
        v33
    )
    local useCallback_18 = React.useCallback
    local v34 = {u322, u694, u181.step, u703, u181.range.Min}
    local u733 = useCallback_18(
        function() -- Line: 616; upvalues: u694 (val), u322 (val), u181 (val), u703 (val)
            local v1 = u694(u322:getValue().Min)

            if u181.step and 0 < u181.step then
                v1 = u694(u181.range.Min + (math.floor((u703(v1) - u181.range.Min) / u181.step + 0.5)) * u181.step)
            end

            return v1, 1
        end,
        v34
    )
    local v35 = {u322, u640, u711}
    local u741 = React.useCallback(
        function(a1) -- Line: 633; upvalues: u322 (val), u640 (val), u711 (val); types: a1: number
            local v1 = u322:getValue()
            u640(NumberRange.new(math.min(u711(a1), v1.Max), v1.Max))
        end,
        v35
    )
    local v36 = {u322, u640, u711}
    local u749 = React.useCallback(
        function(a1) -- Line: 637; upvalues: u322 (val), u640 (val), u711 (val); types: a1: number
            local v1 = u322:getValue()
            u640(NumberRange.new(v1.Min, (math.max(u711(a1), v1.Min))))
        end,
        v36
    )
    local v37 = {u733, u722, u749, u741}
    local u758 = React.useCallback(
        function(a1, a2)
            -- Line: 642
            -- upvalues: u733 (val), u749 (val), u722 (val), u741 (val)
            -- types: a1: number, a2: boolean
            local v1, v2

            if a2 then
                v1, v2 = u733()
                u749((math.clamp(a1, v1, v2)))

                return
            end

            v1, v2 = u722()
            u741((math.clamp(a1, v1, v2)))
        end,
        v37
    )
    local v38 = {u192, u365, u186, u322, u667, u758, u694}
    v36 = React.useCallback(
        function(a1, a2)
            -- Line: 653
            -- upvalues: u192 (val), u365 (val), InputMode (upval), u369 (val), calculateSliderFraction (upval)
            -- upvalues: getGuiInputPosition (upval), u186 (val), u322 (val), u694 (val), u275 (val), Flags (upval)
            -- upvalues: u250 (ref), u667 (val), u758 (val)
            -- types: a1: userdata, a2: userdata
            if u192 and u365 ~= InputMode.Directional and u369.current then
                local v1 = calculateSliderFraction(getGuiInputPosition(a2, u369.current), u369.current, u186)
                local v2 = u322:getValue()
                local v3 = u694(v2.Min)
                local v4 = u694(v2.Max)
                local v5 = true

                if not ((math.abs(v4 - v1)) < math.abs(v1 - v3)) then
                    v5 = false

                    if v3 == v4 then
                        v5 = v4 < v1
                    end
                end

                u275.current = v5

                if Flags.FoundationSliderCapture then
                    u250(v5)
                end

                u667(v5)
                u758(v1, v5)
            end
        end,
        v38
    )
    local v39 = {u192, u365, u186, u758}
    v37 = React.useCallback(
        function(a1, a2)
            -- Line: 684
            -- upvalues: u192 (val), u365 (val), InputMode (upval), u369 (val), getGuiInputPosition (upval), u758 (val)
            -- upvalues: calculateSliderFraction (upval), u186 (val), u275 (val)
            -- types: a1: userdata, a2: userdata
            if u192 and u365 ~= InputMode.Directional and u369.current then
                local v1 = getGuiInputPosition(a2, u369.current)
                u758(calculateSliderFraction(v1, u369.current, u186), u275.current)
            end
        end,
        v39
    )
    local v40 = {u192, u673}
    v38 = React.useCallback(
        function() -- Line: 696; upvalues: u192 (val), u673 (val)
            if not u192 then
                return
            end

            u673()
        end,
        v40
    )
    local u817 = if not Flags.FoundationSliderCapture then
        nil
    else
        React.useCallback(
            function() -- Line: 704; upvalues: u239 (ref), GuiService (upval), u257 (val)
                u239(false)

                GuiService.SelectedObject = u257.current
            end,
            {}
        )
    local useMemo_3 = React.useMemo
    local v41 = {}
    local step = u181.step
    local range = u181.range
    local v42 = if not Flags.FoundationSliderCapture then nil else u192
    local v43 = if not Flags.FoundationSliderCapture then nil else u322
    local v44 = if not Flags.FoundationSliderCapture then nil else u249
    local v45 = if not Flags.FoundationSliderCapture then nil else u640
    local v46 = if not Flags.FoundationSliderCapture then nil else u817
    v41[1] = u305
    v41[2] = u616
    v41[3] = step
    v41[4] = range
    v41[5] = v42
    v41[6] = v43
    v41[7] = v44
    v41[8] = v45
    v41[9] = v46
    v40 = useMemo_3(
        function()
            -- Line: 711
            -- upvalues: Flags (upval), u192 (val), u322 (val), u249 (ref), u305 (val), u640 (val), u616 (val)
            -- upvalues: u181 (val), calculateSliderStepValue (upval), u817 (val)
            return {
                getValue = function()
                    -- Line: 713
                    -- upvalues: Flags (upval), u192 (upval), u322 (upval), u249 (upval), u305 (upval)
                    if Flags.FoundationSliderCapture and u192 then
                        local v1 = u322:getValue()

                        if u249 then
                            return v1.Max
                        end

                        return v1.Min
                    end

                    return u305:getValue()
                end,
                onStep = if not Flags.FoundationSliderCapture then
                    function(a1)
                        -- Line: 733
                        -- upvalues: u181 (upval), calculateSliderStepValue (upval), u616 (upval)
                        -- types: a1: number
                        local v1 = if not u181.step then
                            a1
                        else
                            calculateSliderStepValue(a1, u181.step, u181.range)
                        u616(v1)
                    end
                else
                    function(a1)
                        -- Line: 721
                        -- upvalues: u192 (upval), u322 (upval), u249 (upval), u640 (upval), u616 (upval)
                        -- types: a1: number
                        if not u192 then
                            u616(a1)
                            return
                        end

                        local v1 = u322:getValue()

                        if u249 then
                            u640(NumberRange.new(v1.Min, (math.max(a1, v1.Min))))
                            return
                        end

                        u640(NumberRange.new(math.min(a1, v1.Max), v1.Max))
                    end,
                onExit = if not Flags.FoundationSliderCapture then nil else u817,
            }
        end,
        v41
    )
    local v47 = u461 and not u181.isDisabled
    v47 = if not Flags.FoundationSliderCapture then v47 and not u192 else v47 and u238

    useSliderDirectionalInput(v47, u181.step, u181.range, u186, v40)

    local useCallback_26 = React.useCallback
    local v48 = {u181.step, u181.range, u365, u305, u616, u186, u359}
    v41 = useCallback_26(
        function(a1, a2)
            -- Line: 771
            -- upvalues: u326 (val), u181 (val), u186 (val), u365 (val), InputMode (upval), u363 (val), u330 (val)
            -- upvalues: u305 (val), u359 (val), u616 (val), calculateSliderStepValue (upval)
            -- types: a1: userdata, a2: userdata
            local current = u326.current

            if not current then
                return
            end

            local v1 = u181.range.Max - u181.range.Min
            local Scale = if not u186 then
                current.DragUDim2.X.Scale
            else
                -current.DragUDim2.Y.Scale

            if u365 == InputMode.Directional and 0.01 < (math.abs(Scale - u363.current)) then
                u330.current = ((u305:getValue()) - u181.range.Min) / v1 - Scale
                u363.current = Scale

                u359(u330.current)

                return
            end

            u363.current = Scale
            local v2 = u181.range.Min
                + (math.clamp(u330.current + Scale, 0, 1)) * v1

            u616(if not u181.step then v2 else calculateSliderStepValue(v2, u181.step, u181.range))
        end,
        v48
    )
    local useCallback_27 = React.useCallback
    local v49 = {
        u181.onDragStarted,
        u181.step,
        u181.range,
        u365,
        u305,
        u616,
        u186,
        u359,
    }
    local v50 = useCallback_27(
        function(a1, a2)
            -- Line: 816
            -- upvalues: u223 (val), u181 (val), u363 (val), u365 (val), InputMode (upval), u330 (val), u305 (val)
            -- upvalues: u359 (val), u369 (val), calculateSliderFraction (upval), getGuiInputPosition (upval)
            -- upvalues: u186 (val), u616 (val), calculateSliderStepValue (upval)
            -- types: a1: userdata, a2: userdata
            u223(true)

            if u181.onDragStarted then
                u181.onDragStarted()
            end

            u363.current = 0
            local v1 = u181.range.Max - u181.range.Min

            if u365 == InputMode.Directional then
                u330.current = ((u305:getValue()) - u181.range.Min) / v1
                u359(u330.current)

                return
            end

            local Min_2 = if not u369.current then
                u181.range.Min
            else
                u181.range.Min
                    + calculateSliderFraction(getGuiInputPosition(a2, u369.current), u369.current, u186)
                        * v1
            u330.current = (Min_2 - u181.range.Min) / v1

            u616(if not u181.step then Min_2 else calculateSliderStepValue(Min_2, u181.step, u181.range))
            u359(u330.current)
        end,
        v49
    )
    local useCallback_28 = React.useCallback
    local v51 = {u181.onDragEnded}
    v48 = useCallback_28(
        function(a1, a2) -- Line: 864; upvalues: u223 (val), u181 (val); types: a1: userdata, a2: userdata
            u223(false)

            if u181.onDragEnded then
                u181.onDragEnded()
            end
        end,
        v51
    )
    v42 = {u192, u186}
    v49 = React.useCallback(
        function(a1)
            -- Line: 872
            -- upvalues: u218 (val), Flags (upval), ControlState (upval), u192 (val), u271 (val), u250 (ref)
            -- upvalues: getSelectionEntryDirection (upval), u186 (val)
            u218(a1)

            if Flags.FoundationSliderCapture then
                local v1 = true

                if a1 ~= ControlState.Selected then
                    v1 = a1 == ControlState.SelectedPressed
                end

                if u192 and v1 and not u271.current then
                    u250((getSelectionEntryDirection(u186)) < 0)
                end

                u271.current = v1
            end
        end,
        v42
    )
    v51 = usePresentationContext()

    React.useEffect(
        function() -- Line: 885; upvalues: u326 (val), u369 (val)
            local current = u326.current

            if not current then
                return
            end

            current.ReferenceUIInstance = u369.current
        end,
        {}
    )

    v42 = if not u186 then UDim2.fromScale(1, 0.5) else UDim2.fromScale(0.5, 0)
    v43 = if not u181.isContained then
        Vector2.new(0.5, 0.5)
    else
        u305:map(function(a1) -- Line: 895; upvalues: u181 (val), u186 (val); types: a1: number
            local v1 = (a1 - u181.range.Min) / (u181.range.Max - u181.range.Min)

            if u186 then
                return (Vector2.new(0.5, 1 - v1))
            end

            return (Vector2.new(v1, 0.5))
        end)
    v44 = UDim.new(0, getKnobSize(v12, u181.size).X.Offset)
    v45 = if not u186 then
        UDim2.new(u181.width, v44)
    else
        UDim2.new(v44, u181.width)
    local v52 = {u409, u227}
    local u1264 = React.useMemo(
        function() -- Line: 906; upvalues: u409 (val), blendTransparencies (upval), u227 (val)
            local stroke = u409.knob.stroke

            if stroke == nil then
                return nil
            end

            local v1 = {Color = stroke.Color, Thickness = stroke.Thickness}
            local v2 = if not u227 then 1 else 0
            v1.Transparency = blendTransparencies(if typeof(stroke.Transparency) ~= "number" then nil else stroke.Transparency, v2)

            return v1
        end,
        v52
    )
    local v53, u1269 = React.useBinding(Vector2.zero)
    local v54 = React.useCallback(
        function(a1) -- Line: 922; upvalues: u1269 (val); types: a1: userdata
            u1269(a1.AbsoluteSize)
        end,
        {}
    )
    local v55 = React.useMemo
    local v56 = {
        u181.size,
        u227,
        u222,
        u279,
        u409.knob.dragStyle,
        u440,
        u1264,
        u409.knob.hasShadow,
    }
    v55 = v55(
        function()
            -- Line: 926
            -- upvalues: u181 (val), u227 (val), u222 (val), u279 (val), u409 (val), u440 (val), u1264 (val)
            local v1 = {size = u181.size}
            v1.style = if not u227 then
                u440
            else
                if not u222 then u440 else if u279 then u440 else u409.knob.dragStyle
            v1.stroke = u1264
            v1.hasShadow = u409.knob.hasShadow

            return v1
        end,
        v56
    )
    local v57 = React.useMemo
    local v58 = {
        u181.size,
        u227,
        u222,
        u279,
        u409.knob.dragStyle,
        u440,
        u1264,
        u409.knob.hasShadow,
    }
    v57 = v57(
        function()
            -- Line: 950
            -- upvalues: u181 (val), u227 (val), u222 (val), u279 (val), u409 (val), u440 (val), u1264 (val)
            local v1 = {size = u181.size}
            v1.style = if not u227 then
                u440
            else
                if not u222 then u440 else if not u279 then u440 else u409.knob.dragStyle
            v1.stroke = u1264
            v1.hasShadow = u409.knob.hasShadow

            return v1
        end,
        v58
    )
    v56 = u322:map(function(a1) -- Line: 974; upvalues: u694 (val); types: a1: userdata
        return u694(a1.Min)
    end)
    v58 = u322:map(function(a1) -- Line: 977; upvalues: u694 (val); types: a1: userdata
        return u694(a1.Max)
    end)
    local v59 = u461 and (not Flags.FoundationSliderCapture or u238)
    local v60 = if not Flags.FoundationSliderCapture then
        nil
    else
        if not u192 then nil else if not u249 then v56 else v58
    local v61 = if not Flags.FoundationSliderCapture then
        nil
    else
        if not u192 then
            nil
        else
            if not u181.isContained then
                Vector2.new(0.5, 0.5)
            else
                v60:map(function(a1) -- Line: 986; upvalues: u186 (val); types: a1: number
                    if u186 then
                        return (Vector2.new(0.5, 1 - a1))
                    end

                    return (Vector2.new(a1, 0.5))
                end)
    local v62 = if not Flags.FoundationSliderCapture then
        nil
    else
        if not u192 then
            nil
        else
            if not u181.knob then
                getKnobSize(v12, u181.size)
            else
                v53:map(function(a1) -- Line: 993; types: a1: userdata
                    return UDim2.fromOffset(a1.X, a1.Y)
                end)
    local v63 = if not Flags.FoundationSliderCapture then
        nil
    else
        React.useCallback(
            function(a1) -- Line: 999
            end,
            {}
        )
    local v64 = Flags.FoundationSliderCapture

    if v64 then
        v64 = false

        if u365 == InputMode.Directional then
            v64 = u461
        end
    end

    if v64 then
        v2 = nil
    elseif not u192 then
        v2 = React.createElement
        v4 = {
            ref = u326,
            ReferenceUIInstance = v20,
            DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
        }
        v5 = if not u186 then Vector2.new(1, 0) else Vector2.new(0, 1)
        v4.DragAxis = v5
        v4.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale
        v4.DragRelativity = Enum.UIDragDetectorDragRelativity.Absolute
        v4.MinDragTranslation = v17
        v4.MaxDragTranslation = v18
        v4[React.Event.DragStart] = v50
        v4[React.Event.DragContinue] = v41
        v4[React.Event.DragEnd] = v48
        v4.SelectionModeDragSpeed = UDim2.new()
        v4.Enabled = not u181.isDisabled
        v2 = v2("UIDragDetector", v4)
    else
        v2 = React.createElement(
            "UIDragDetector",
            {
                DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                [React.Event.DragStart] = v36,
                [React.Event.DragContinue] = v37,
                [React.Event.DragEnd] = v38,
                ["SelectionModeDragSpeed"] = UDim2.new(),
                ["Enabled"] = not u181.isDisabled,
            }
        )
    end

    if not u192 then
        local v65
        v3 = {}
        v4 = React.createElement
        v6 = {tag = u409.fill.tag}
        v6.AnchorPoint = if not u186 then nil else Vector2.new(0, 1)
        v6.Position = if not u186 then nil else UDim2.fromScale(0, 1)
        v6.Size = u305:map(function(a1) -- Line: 1122; upvalues: u181 (val), u186 (val); types: a1: number
            local v1 = (a1 - u181.range.Min) / (u181.range.Max - u181.range.Min)

            if u186 then
                return (UDim2.fromScale(1, v1))
            end

            return (UDim2.fromScale(v1, 1))
        end)
        v6.testId = ("%*--fill"):format(u181.testId)
        v7 = {}

        if not v59 then
            v65 = nil
        else
            v65 = React.createElement
            v9 = {}
            v10 = if not u181.knob then
                getKnobSize(v12, u181.size)
            else
                v53:map(function(a1) -- Line: 1133; types: a1: userdata
                    return UDim2.fromOffset(a1.X, a1.Y)
                end)
            v9.Size = v10
            v9.AnchorPoint = v43
            v9.Position = v42
            v9.selection = if not Flags.FoundationSliderCapture then nil else {Selectable = true}
            v9.selectionGroup = if not Flags.FoundationSliderCapture then nil else u214
            v9.cursor = if not Flags.FoundationSliderCapture then nil else CursorType.Invisible
            v9.onStateChanged = v63
            v9.ref = u264
            v9.testId = ("%*--selection-cursor"):format(u181.testId)
            v10 = {
                Cursor = React.createElement(
                    CursorComponent,
                    {
                        isVisible = true,
                        cornerRadius = UDim.new(0.5, 0),
                        offset = v12.Padding.XSmall,
                        borderWidth = v12.Stroke.Thicker,
                        colorNamespace = v51.colorNamespace,
                    }
                ),
            }
            v65 = v65(View, v9, v10)
        end

        v7.SelectionCursor = v65

        if not u181.knob then
            v65 = React.createElement
            v8 = PresentationContext.Provider
            v10 = {
                Knob = React.createElement(
                    Knob,
                    {
                        AnchorPoint = v43,
                        Position = v42,
                        size = u181.size,
                        style = u440,
                        stroke = u1264,
                        hasShadow = u409.knob.hasShadow,
                        testId = ("%*--knob"):format(u181.testId),
                    }
                ),
            }
            v65 = v65(
                v8,
                {value = u202},
                v10
            )
        else
            v65 = React.createElement(
                View,
                {
                    tag = "size-0-0 auto-xy",
                    AnchorPoint = v43,
                    Position = v42,
                    Visible = u227,
                    onAbsoluteSizeChanged = v54,
                    testId = ("%*--custom-knob"):format(u181.testId),
                },
                u181.knob
            )
        end

        v7.Knob = v65
        v3.Fill = v4(View, v6, v7)
    else
        v3 = {}
        v4 = React.createElement
        v6 = {tag = u409.fill.tag, AnchorPoint = Vector2.new(0, 0)}
        v7 = if not u186 then
            v56:map(function(a1) -- Line: 1041; types: a1: number
                return UDim2.fromScale(a1, 0)
            end)
        else
            v58:map(function(a1) -- Line: 1038; types: a1: number
                return UDim2.fromScale(0, 1 - a1)
            end)
        v6.Position = v7
        v6.Size = u322:map(function(a1) -- Line: 1044; upvalues: u694 (val), u186 (val); types: a1: userdata
            local v1 = (u694(a1.Max)) - u694(a1.Min)

            if u186 then
                return (UDim2.fromScale(1, v1))
            end

            return (UDim2.fromScale(v1, 1))
        end)
        v6.testId = ("%*--fill"):format(u181.testId)
        v3.Fill = v4(View, v6)
        v3.MinKnob = React.createElement(
            SliderThumb,
            {
                LayoutOrder = 1,
                trackRef = u369,
                fraction = v56,
                isVertical = u186,
                isDisabled = u181.isDisabled,
                isDragEnabled = not v64,
                knobAppearance = v55,
                knob = u181.knob,
                isContained = u181.isContained,
                onSeek = u741,
                getBounds = u722,
                onDragStarted = v26,
                onDragEnded = u673,
                Visible = u227,
                onAbsoluteSizeChanged = if not Flags.FoundationSliderCapture then nil else v54,
                testId = ("%*--min"):format(u181.testId),
            }
        )
        v3.MaxKnob = React.createElement(
            SliderThumb,
            {
                LayoutOrder = 2,
                trackRef = u369,
                fraction = v58,
                isVertical = u186,
                isDisabled = u181.isDisabled,
                isDragEnabled = not v64,
                knobAppearance = v57,
                knob = u181.knob,
                isContained = u181.isContained,
                onSeek = u749,
                getBounds = u733,
                onDragStarted = v27,
                onDragEnded = u673,
                Visible = u227,
                onAbsoluteSizeChanged = if not Flags.FoundationSliderCapture then nil else v54,
                testId = ("%*--max"):format(u181.testId),
            }
        )
        v3.SelectionCursor = if not Flags.FoundationSliderCapture or not v59 then
            nil
        else
            React.createElement(
                View,
                {
                    ZIndex = 3,
                    Size = v62,
                    AnchorPoint = v61,
                    Position = v60:map(function(a1) -- Line: 1092; upvalues: u186 (val); types: a1: number
                        if u186 then
                            return (UDim2.fromScale(0.5, 1 - a1))
                        end

                        return (UDim2.fromScale(a1, 0.5))
                    end),
                    selection = {Selectable = true},
                    selectionGroup = u214,
                    cursor = CursorType.Invisible,
                    onStateChanged = v63,
                    ref = u264,
                    testId = ("%*--selection-cursor"):format(u181.testId),
                },
                {
                    Cursor = React.createElement(
                        CursorComponent,
                        {
                            isVisible = true,
                            cornerRadius = UDim.new(0.5, 0),
                            offset = v12.Padding.XSmall,
                            borderWidth = v12.Stroke.Thicker,
                            colorNamespace = v51.colorNamespace,
                        }
                    ),
                }
            )
    end

    v4 = if not u186 then
        UDim2.new(1, 0, 0, u409.bar.height)
    else
        UDim2.new(0, u409.bar.height, 1, 0)
    v5 = React.createElement
    v6 = View
    v7 = {tag = u409.bar.tag, Size = v4, testId = ("%*--bar"):format(u181.testId)}
    v5 = v5(v6, v7, v3)
    v6 = {DragDetector = v2, Bar = v5}

    if not Flags.FoundationSliderCapture then
        v7 = React.createElement
        v8 = withCommonProps(
            u181,
            {
                Size = v45,
                GroupTransparency = if not u181.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                stateLayer = {affordance = StateLayerAffordance.None},
                selectionGroup = if not u192 then u409.selectionGroup else nil,
                cursor = CursorType.Invisible,
                onStateChanged = v49,
                isDisabled = u181.isDisabled,
                ref = if not u192 then v22 else u369,
            }
        )
        v7 = v7(View, v8, v6)

        return v7
    end

    v7 = React.createElement
    v8 = withCommonProps(
        u181,
        {
            Size = v45,
            GroupTransparency = if not u181.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
            selectionGroup = if not u238 then u209 else u204,
            ref = if not u192 then v22 else u369,
        }
    )
    v9 = {}
    v10 = React.createElement
    local v66 = {
        ZIndex = 0,
        Size = UDim2.fromScale(1, 1),
        stateLayer = {affordance = StateLayerAffordance.None},
        cursor = if not u238 then nil else CursorType.Invisible,
        onStateChanged = v49,
        isDisabled = u181.isDisabled,
        ref = u257,
        testId = ("%*--focus-target"):format(u181.testId),
    }
    v9.FocusTarget = v10(
        View,
        v66,
        {DragDetector = v2}
    )
    v9.Bar = v5
    v7 = v7(View, v8, v9)

    return v7
end)