-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NumberInput.NumberInput
-- Decompile time: 43.54 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local ReactUtils = require(Parent.ReactUtils)
local Components = Foundation.Components
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.InputLabelSize)

local InputVariant = require(Foundation.Enums.InputVariant)
local NumberInputControlsVariant = require(Foundation.Enums.NumberInputControlsVariant)
local ScrubBehavior = require(Foundation.Enums.ScrubBehavior)
local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)
local Flags = require(Foundation.Utility.Flags)
local Icon = require(Components.Icon)
local InputField = require(Components.InputField)
local InternalTextInput = require(Components.InternalTextInput)
local Text = require(Components.Text)

require(Components.Types)

local View = require(Components.View)
local getBindableValue = require(Foundation.Utility.getBindableValue)
local getInputTextSize = require(Foundation.Utility.getInputTextSize)
local getMultiLineTextHeight = require(Foundation.Utility.getMultiLineTextHeight)
local isBuilderIcon = require(Foundation.Utility.isBuilderIcon)
local joinBindables = require(Foundation.Utility.joinBindables)
local mapBindable = require(Foundation.Utility.mapBindable)
local useIconSize = require(Foundation.Utility.useIconSize)
local useTextInputVariants = require(Components.TextInput.useTextInputVariants)
local useTextSize = require(Foundation.Utility.useTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local NumberInputControls = require(script.Parent.NumberInputControls)
local useNumberInputVariants = require(script.Parent.useNumberInputVariants)
local Constants = require(Foundation.Constants)
local calculateNumberInputValueFromPositions = require(script.Parent.calculateNumberInputValueFromPositions)

require(Foundation.Enums.InputFocusBehavior)

local function round(a1, a2) -- Line: 61; types: a1: number, a2: number?
    local v1 = 10 ^ (a2 or 0)
    return math.floor(a1 * v1 + 0.5) / v1
end

local u134 = {[ScrubBehavior.On] = 1, [ScrubBehavior.Off] = 0}
local u140 = {
    minimum = (-1 / 0),
    maximum = (1 / 0),
    step = 1,
    precision = 3,
    value = 0,
    isScrubbable = false,
    hasControls = false,
    testId = "--foundation-number-input",
    variant = InputVariant.Standard,
    size = InputSize.Large,
}

function u140.formatAsString(a1) -- Line: 140; types: a1: number
    return (tostring(a1))
end

u140.scrubBehavior = ScrubBehavior.Off

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 160
        -- upvalues: withDefaults (val), u140 (val), useTokens (val), useTextInputVariants (val)
        -- upvalues: useNumberInputVariants (val), React (val), ReactUtils (val), ScrubBehavior (val), u134 (val)
        -- upvalues: mapBindable (val), getBindableValue (val), InputSize (val), useTextSize (val), useIconSize (val)
        -- upvalues: isBuilderIcon (val), getMultiLineTextHeight (val), Constants (val), Flags (val)
        -- upvalues: OnChangeCallbackReason (val), NumberInputControlsVariant (val), NumberInputControls (val)
        -- upvalues: calculateNumberInputValueFromPositions (val), ReactIs (val), InputField (val)
        -- upvalues: withCommonProps (val), getInputTextSize (val), InternalTextInput (val), joinBindables (val)
        -- upvalues: View (val), Icon (val), Text (val)
        local On, suffix
        local u5 = withDefaults(a1, u140)
        local v1 = useTokens()
        local u12 = useTextInputVariants(v1, u5.size, u5.variant)
        local controls = useNumberInputVariants(v1, u5.size).controls
        local u21 = React.useRef(nil)
        local v2 = ReactUtils.useComposedRef(u21, u5.textBoxRef)
        local u30 = React.useRef(nil)
        local u34 = React.useRef(false)
        local u39 = React.useCallback(
            function() -- Line: 212; upvalues: u21 (val)
                if u21.current then
                    return (u21.current.getIsFocused())
                end

                return false
            end,
            {}
        )
        local v3, u44 = React.useState(false)
        local u46 = u5.hasError or v3
        local controlsVariant = u5.controlsVariant
        local u57 = if not u5.isScrubbable then u5.scrubBehavior else ScrubBehavior.On

        if u57 then
            u57 = On ~= ScrubBehavior.Off
        end

        local u60 = u134[On]
        local useCallback_2 = React.useCallback
        local v4 = {u5.minimum, u5.maximum}
        local u69 = useCallback_2(
            function(a1) -- Line: 223; upvalues: u5 (val); types: a1: number
                return (math.clamp(a1, u5.minimum, u5.maximum))
            end,
            v4
        )
        local useCallback_3 = React.useCallback
        local v5 = {u5.step}
        local u75 = useCallback_3(
            function(a1, a2) -- Line: 227; upvalues: u5 (val); types: a1: number, a2: function
                return (a2(a1 / u5.step)) * u5.step
            end,
            v5
        )
        local useMemo = React.useMemo
        local v6 = {u5.value, u5.step, u5.precision, u69, u75}
        local u85 = useMemo(
            function() -- Line: 231; upvalues: mapBindable (upval), u5 (val), u75 (val), u69 (val)
                return mapBindable(
                    u5.value,
                    function(a1) -- Line: 232; upvalues: u5 (upval), u75 (upval), u69 (upval)
                        local v1 = 10 ^ (u5.precision or 0)
                        local v2 = math.floor(a1 * v1 + 0.5) / v1
                        v1 = a1 + u5.step
                        local v3 = 10 ^ (u5.precision or 0)
                        local v4 = math.floor(v1 * v3 + 0.5) / v3
                        local v5 = u75(a1, math.ceil)
                        local v6 = 10 ^ (u5.precision or 0)
                        v1 = math.floor(v5 * v6 + 0.5) / v6

                        if v2 ~= v1 then
                            v4 = v1
                        end

                        return u69(v4)
                    end
                )
            end,
            v6
        )
        local useMemo_2 = React.useMemo
        local v7 = {u5.value, u5.step, u5.precision, u69, u75}
        local u95 = useMemo_2(
            function() -- Line: 243; upvalues: mapBindable (upval), u5 (val), u75 (val), u69 (val)
                return mapBindable(
                    u5.value,
                    function(a1) -- Line: 244; upvalues: u5 (upval), u75 (upval), u69 (upval)
                        local v1 = 10 ^ (u5.precision or 0)
                        local v2 = math.floor(a1 * v1 + 0.5) / v1
                        v1 = a1 - u5.step
                        local v3 = 10 ^ (u5.precision or 0)
                        local v4 = math.floor(v1 * v3 + 0.5) / v3
                        local v5 = u75(a1, math.floor)
                        local v6 = 10 ^ (u5.precision or 0)
                        v1 = math.floor(v5 * v6 + 0.5) / v6

                        if v2 ~= v1 then
                            v4 = v1
                        end

                        return u69(v4)
                    end
                )
            end,
            v7
        )
        local useMemo_3 = React.useMemo
        local v8 = {u5.isDisabled, u5.value, u5.maximum}
        local u103 = useMemo_3(
            function() -- Line: 255; upvalues: mapBindable (upval), u5 (val)
                return mapBindable(
                    u5.value,
                    function(a1) -- Line: 256; upvalues: u5 (upval)
                        return u5.isDisabled or a1 == u5.maximum
                    end
                )
            end,
            v8
        )
        local useMemo_4 = React.useMemo
        local v9 = {u5.isDisabled, u5.value, u5.minimum}
        local u111 = useMemo_4(
            function() -- Line: 261; upvalues: mapBindable (upval), u5 (val)
                return mapBindable(
                    u5.value,
                    function(a1) -- Line: 262; upvalues: u5 (upval)
                        return u5.isDisabled or a1 == u5.minimum
                    end
                )
            end,
            v9
        )
        local useCallback_4 = React.useCallback
        local v10 = {u5.minimum, u5.maximum, u5.precision}
        local u119 = useCallback_4(
            function(a1) -- Line: 267; upvalues: u5 (val); types: a1: number
                local v1 = math.clamp(a1, u5.minimum, u5.maximum)
                local v2 = 10 ^ (u5.precision or 0)

                return math.floor(v1 * v2 + 0.5) / v2
            end,
            v10
        )
        local u129, u130 = React.useBinding(u5.formatAsString(u119(getBindableValue(u5.value))))
        local Small = if u5.size ~= InputSize.XSmall then
            v1.Gap.Small
        else
            v1.Gap.Small - v1.Gap.XSmall / 2
        local fontStyle = u12.textBox.fontStyle
        local FontSize = fontStyle.FontSize

        if not u5.prefix then
            suffix = u5.suffix

            if suffix then
                suffix = u5.suffix ~= ""
            end
        else
            suffix = true

            if u5.prefix == "" then
                suffix = u5.suffix

                if suffix then
                    suffix = u5.suffix ~= ""
                end
            end
        end

        local v11 = {fontStyle, FontSize}
        local u182 = useTextSize(
            if not u5.prefix then nil else u5.prefix .. " ",
            (React.useMemo(
                function() -- Line: 287; upvalues: fontStyle (val), FontSize (val)
                    return {
                        Font = fontStyle.Font,
                        FontSize = math.floor(FontSize),
                        LineHeight = fontStyle.LineHeight,
                    }
                end,
                v11
            ))
        )
        v11 = useIconSize(u12.icon.size, isBuilderIcon(u5.leadingIcon))
        local v12 = useIconSize(u12.icon.size, isBuilderIcon(u5.trailingIcon))
        local Offset = if not u5.leadingIcon then 0 else v11.X.Offset
        local Offset_2 = if not u5.trailingIcon then 0 else v12.X.Offset
        local Small_2 = if u5.size ~= InputSize.XSmall then
            if u5.size ~= InputSize.Small then v1.Gap.Large else v1.Gap.Medium
        else
            v1.Gap.Small
        local u234 = if not u5.leadingIcon then 0 else Small_2
        local u239 = if not u5.trailingIcon then 0 else Small_2
        local useMemo_6 = React.useMemo
        local v13 = {u12.container.horizontalPadding, u234, u239, Offset, Offset_2}
        local u267 = useMemo_6(
            function() -- Line: 308; upvalues: u12 (val), Offset (val), u234 (val), Offset_2 (val), u239 (val)
                return {
                    left = UDim.new(0, u12.container.horizontalPadding.Offset + Offset + u234),
                    right = UDim.new(0, u12.container.horizontalPadding.Offset + Offset_2 + u239),
                }
            end,
            v13
        )
        local useMemo_7 = React.useMemo
        local v14 = {u12.container.minHeight, fontStyle, FontSize}
        local u286 = useMemo_7(
            function()
                -- Line: 329
                -- upvalues: getMultiLineTextHeight (upval), FontSize (val), fontStyle (val), u12 (val)
                local v1 = getMultiLineTextHeight(FontSize, 1, fontStyle.LineHeight)
                local v2 = math.round((u12.container.minHeight - 2 - v1) * 2) / 2

                return {
                    top = UDim.new(0, math.floor(v2 / 2) + 1),
                    bottom = UDim.new(0, math.ceil(v2 / 2) + 1),
                    left = UDim.new(),
                    right = UDim.new(),
                }
            end,
            v14
        )
        local width = if not u5.width then
            UDim.new(0, Constants.DEFAULT_NUMBER_INPUT_WIDTH)
        else
            u5.width
        local useCallback_5 = React.useCallback
        local v15 = {u5.onFocusGained, u5.value, u119}
        local u323 = useCallback_5(
            function()
                -- Line: 352
                -- upvalues: Flags (upval), u130 (val), u119 (val), getBindableValue (upval), u5 (val)
                if not Flags.FoundationNumberInputBetterFormatting then
                    u130((tostring((getBindableValue(u5.value)))))
                else
                    u130((tostring((u119((getBindableValue(u5.value)))))))
                end

                if u5.onFocusGained then
                    u5.onFocusGained()
                end
            end,
            v15
        )
        local useCallback_6 = React.useCallback
        local v16 = {u5.onChanged, u5.formatAsString, u119, u39}
        local u344 = useCallback_6(
            function(a1, a2) -- Line: 364; upvalues: u119 (val), u130 (val), u39 (val), u5 (val); types: a1: number
                local v1 = u119(a1)
                u130(if not u39() then u5.formatAsString(v1) else tostring(v1))
                u5.onChanged(v1, a2)
            end,
            v16
        )
        local useCallback_7 = React.useCallback
        local v17 = {u344, u5.onFocusLost, u5.value, u119}
        local u365 = useCallback_7(
            function(a1)
                -- Line: 370
                -- upvalues: u44 (val), u344 (val), getBindableValue (upval), u5 (val), OnChangeCallbackReason (upval)
                -- types: a1: userdata?
                u44(false)
                u344(getBindableValue(u5.value), OnChangeCallbackReason.FocusLost)

                if u5.onFocusLost then
                    u5.onFocusLost(a1)
                end
            end,
            v17
        )
        local useCallback_8 = React.useCallback
        local v18 = {u39, u5.onChanged, u5.onTextChanged}
        local u373 = useCallback_8(
            function(a1)
                -- Line: 379
                -- upvalues: u130 (val), u39 (val), u5 (val), u44 (val), OnChangeCallbackReason (upval)
                u130(a1)

                if not u39() then
                    return
                end

                local v1 = tonumber(a1)

                if u5.onTextChanged ~= nil then
                    u5.onTextChanged(a1)

                    if v1 ~= nil then
                        u44(false)
                        u5.onChanged(v1, OnChangeCallbackReason.Keyboard)
                    end

                    return
                end

                if v1 == nil then
                    u44(true)
                    return
                end

                if v1 ~= nil then
                    u44(false)
                    u5.onChanged(v1, OnChangeCallbackReason.Keyboard)
                end
            end,
            v18
        )
        local v19 = {u103, u85, u344}
        v17 = React.useCallback(
            function()
                -- Line: 399
                -- upvalues: getBindableValue (upval), u103 (val), u344 (val), u85 (val), OnChangeCallbackReason (upval)
                if getBindableValue(u103) then
                    return
                end

                u344(getBindableValue(u85), OnChangeCallbackReason.Activate)
            end,
            v19
        )
        local v20 = {u111, u95, u344}
        v18 = React.useCallback(
            function()
                -- Line: 406
                -- upvalues: getBindableValue (upval), u111 (val), u344 (val), u95 (val), OnChangeCallbackReason (upval)
                if getBindableValue(u111) then
                    return
                end

                u344(getBindableValue(u95), OnChangeCallbackReason.Activate)
            end,
            v20
        )
        local hasControls = u5.hasControls

        if hasControls then
            hasControls = false

            if controlsVariant ~= NumberInputControlsVariant.None then
                hasControls = controlsVariant ~= NumberInputControlsVariant.Stacked
            end
        end

        local u466 = if not hasControls then
            nil
        else
            React.createElement(
                NumberInputControls,
                {
                    variant = u5.variant,
                    size = u5.size,
                    increment = {isDisabled = u103, onClick = v17},
                    decrement = {isDisabled = u111, onClick = v18},
                    testId = u5.testId,
                }
            )
        local useMemo_8 = React.useMemo
        local v21 = {v1, controlsVariant, v1.Gap.XSmall, controls, Small, hasControls}
        local u513 = useMemo_8(
            function() -- Line: 434; upvalues: hasControls (val), controls (val), Small (val)
                if hasControls then
                    return UDim.new(0, controls.width + Small)
                end

                return UDim.new()
            end,
            v21
        )
        local useCallback_11 = React.useCallback
        local v22 = {u5.value}
        local u548 = useCallback_11(
            function(a1, a2)
                -- Line: 451
                -- upvalues: u5 (val), u34 (val), u30 (val), getBindableValue (upval)
                -- types: a2: userdata
                local value = u5.value
                u34.current = false

                if value then
                    u30.current = {position = a2.X, value = getBindableValue(value)}
                end
            end,
            v22
        )
        local useCallback_12 = React.useCallback
        local v23 = {u344, u5.step, u119, u5.onScrubStarted, u60}
        local u574 = useCallback_12(
            function(a1, a2)
                -- Line: 463
                -- upvalues: u30 (val), Flags (upval), u34 (val), u5 (val)
                -- upvalues: calculateNumberInputValueFromPositions (upval), u60 (val), u344 (val)
                -- upvalues: OnChangeCallbackReason (upval)
                -- types: a2: userdata
                if u30.current then
                    if not Flags.FoundationNumberInputScrubEndedAlone then
                        if u5.onScrubStarted and not u34.current then
                            u5.onScrubStarted()

                            u34.current = true
                        end
                    elseif not u34.current then
                        u34.current = true

                        if u5.onScrubStarted then
                            u5.onScrubStarted()
                        end
                    end

                    u344(calculateNumberInputValueFromPositions(u30.current.value, u30.current.position, a2.X, u5.step, u60), OnChangeCallbackReason.Drag)
                end
            end,
            v23
        )
        local useCallback_13 = React.useCallback
        local v24 = {u5.onScrubEnded}
        local u580 = useCallback_13(
            function() -- Line: 496; upvalues: u30 (val), u5 (val), u34 (val)
                if u30.current then
                    u30.current = nil

                    if u5.onScrubEnded and u34.current then
                        u5.onScrubEnded()
                    end
                end

                u34.current = false
            end,
            v24
        )
        local fgStyle = u12.container.fgStyle
        local bgStyle = u12.container.bgStyle
        local Color3 = if not bgStyle then
            v1.Color.Shift.Shift_100.Color3
        else
            if not bgStyle.Color3 then
                v1.Color.Shift.Shift_100.Color3
            else
                bgStyle.Color3
        local Transparency = if not fgStyle then
            v1.Color.None.Transparency
        else
            if not fgStyle.Transparency then
                v1.Color.None.Transparency
            else
                fgStyle.Transparency
        local Transparency_2 = if not bgStyle then
            v1.Color.None.Transparency
        else
            if not bgStyle.Transparency then
                v1.Color.None.Transparency
            else
                bgStyle.Transparency
        local u631 = false

        if (math.abs(u5.maximum)) < (1 / 0) then
            u631 = (math.abs(u5.minimum)) < (1 / 0)
        end

        local v25 = {Transparency, Transparency_2}
        local u644 = React.useMemo(
            function() -- Line: 517; upvalues: Transparency (val), Transparency_2 (val)
                return NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Transparency),
                    NumberSequenceKeypoint.new(0.499, Transparency),
                    NumberSequenceKeypoint.new(0.5, Transparency_2),
                    (NumberSequenceKeypoint.new(1, Transparency_2)),
                })
            end,
            v25
        )
        local useMemo_10 = React.useMemo
        local v26 = {u5.value, u69, u5.maximum, u5.minimum, u631}
        local u675 = useMemo_10(
            function() -- Line: 527; upvalues: mapBindable (upval), u5 (val), u631 (val), u69 (val)
                return mapBindable(
                    u5.value,
                    function(a1) -- Line: 528; upvalues: u631 (upval), u69 (upval), u5 (upval)
                        local v1 = 0

                        if a1 and u631 then
                            local v2 = u69(a1)
                            v1 = if u5.maximum ~= u5.minimum then
                                (v2 - u5.minimum) / (u5.maximum - u5.minimum)
                            else
                                1
                        end

                        if v1 <= 0 then
                            return Vector2.new(-1, 0)
                        end

                        if v1 >= 1 then
                            return Vector2.new(1, 0)
                        end

                        return Vector2.new(v1 - 0.5, 0)
                    end
                )
            end,
            v26
        )
        local useEffect = React.useEffect
        local v27 = {u5.value, u5.formatAsString, u119, u39}

        useEffect(
            function() -- Line: 559; upvalues: u39 (val), ReactIs (upval), u5 (val), u130 (val), u119 (val)
                if not u39() and not ReactIs.isBinding(u5.value) then
                    u130(u5.formatAsString(u119(u5.value)))
                end
            end,
            v27
        )

        return React.createElement(
            InputField,
            withCommonProps(
                u5,
                {
                    width = width,
                    ref = a2,
                    hasError = u46,
                    label = u5.label,
                    size = getInputTextSize(u5.size),
                    isRequired = u5.isRequired,
                    isDisabled = u5.isDisabled,
                    hint = u5.hint,
                    textBoxRef = v2,
                    input = function(a1_2)
                        -- Line: 578
                        -- upvalues: hasControls (val), u466 (val), React (upval), InternalTextInput (upval), u5 (val)
                        -- upvalues: joinBindables (upval), u129 (val), u39 (val), u119 (val), u46 (val), u12 (val)
                        -- upvalues: u182 (val), a1 (val), u373 (val), u365 (val), u323 (val), u57 (val), u548 (val)
                        -- upvalues: u574 (val), u580 (val), u631 (val), Color3 (val), u644 (val), u675 (val)
                        -- upvalues: View (upval), Icon (upval), suffix (val), Text (upval), u267 (val), u286 (val)
                        -- upvalues: width (val), u513 (val), Small (val)
                        local v1 = hasControls and u466
                        local createElement = React.createElement
                        local v2 = {inputRef = u5.inputRef}
                        v2.text = joinBindables(
                            {text = u129, value = u5.value},
                            function(a1) -- Line: 586; upvalues: u39 (upval), u5 (upval), u119 (upval)
                                if u39() then
                                    return a1.text
                                end

                                return u5.formatAsString(u119(a1.value))
                            end
                        )
                        v2.hasError = u46
                        v2.variant = u5.variant
                        v2.size = u5.size
                        v2.Selectable = u5.Selectable
                        v2.NextSelectionUp = u5.NextSelectionUp
                        v2.NextSelectionDown = u5.NextSelectionDown
                        v2.NextSelectionLeft = u5.NextSelectionLeft
                        v2.NextSelectionRight = u5.NextSelectionRight
                        local v3 = {
                            left = u12.container.horizontalPadding,
                            right = u12.container.horizontalPadding,
                        }
                        v3.innerLeft = if not u182 then
                            nil
                        else
                            if not (0 < u182.X) then nil else UDim.new(0, u182.X)
                        v2.horizontalPadding = v3
                        v2.focusBehavior = a1.focusBehavior
                        v2.onChanged = u373
                        v2.onFocusLost = u365
                        v2.onFocus = u323
                        v2.onDragStarted = if not u57 then nil else u548
                        v2.onDrag = if not u57 then nil else u574
                        v2.onDragEnded = if not u57 then nil else u580
                        v2.onReturnPressed = u5.onReturnPressed
                        v2.ref = a1_2
                        v2.backgroundGradient = if not u57 or not u631 then
                            nil
                        else
                            React.createElement(
                                "UIGradient",
                                {
                                    Color = ColorSequence.new(Color3),
                                    Transparency = u644,
                                    Offset = u675,
                                }
                            )
                        v2.trailingElement = if not u5.trailingIcon then
                            nil
                        else
                            React.createElement(
                                View,
                                {tag = "row align-y-center size-0-full auto-x"},
                                React.createElement(
                                    Icon,
                                    {
                                        name = u5.trailingIcon,
                                        style = u12.icon.style,
                                        size = u12.icon.size,
                                    }
                                )
                            )
                        v2.leadingElement = if not u5.leadingIcon then
                            nil
                        else
                            React.createElement(
                                View,
                                {tag = "row align-y-center size-0-full auto-x"},
                                React.createElement(
                                    Icon,
                                    {
                                        name = u5.leadingIcon,
                                        style = u12.icon.style,
                                        size = u12.icon.size,
                                    }
                                )
                            )
                        v2.isDisabled = u5.isDisabled
                        v2.LayoutOrder = if not v1 then nil else 0
                        v2.testId = ("%*--field"):format(u5.testId)
                        local v4 = createElement(InternalTextInput, v2)
                        local v5 = if not suffix then
                            nil
                        else
                            React.createElement(
                                Text,
                                {
                                    tag = "text-align-x-left text-align-y-center content-muted",
                                    RichText = true,
                                    ClipsDescendants = true,
                                    fontStyle = u12.textBox.fontStyle,
                                    Size = UDim2.new(1, -(u267.left.Offset + u267.right.Offset), 1, 0),
                                    Position = UDim2.fromOffset(u267.left.Offset, 0),
                                    Text = u129:map(function(a1) -- Line: 657; upvalues: u5 (upval)
                                        return (("%*<font transparency=\"1\">%*</font>%*"):format(if not u5.prefix then "" else u5.prefix .. " ", a1, if not u5.suffix then "" else " " .. u5.suffix))
                                    end),
                                    padding = u286,
                                    testId = ("%*--units"):format(u5.testId),
                                }
                            )
                        v4 = React.createElement(
                            View,
                            {tag = "size-full-0 auto-y"},
                            {Input = v4, Units = v5}
                        )

                        return React.createElement(
                            View,
                            {
                                tag = "row align-y-center auto-y",
                                Size = UDim2.new(width.Scale - u513.Scale, width.Offset - u513.Offset, 0, 0),
                                layout = {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    Padding = UDim.new(0, Small),
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                },
                            },
                            {InputField = v4, Controls = if not v1 then nil else u466}
                        )
                    end,
                }
            )
        )
    end)
)