-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.InputSlider
-- Decompile time: 35.20 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Components = Foundation.Components
local InputLabel = require(Components.InputLabel)
local Text = require(Components.Text)

require(Components.Types)

local View = require(Components.View)
local getStateLayerStyle = require(Components.Interactable.getStateLayerStyle)
local useSliderDirectionalInput = require(Components.InternalSlider.useSliderDirectionalInput)
local Flags = require(Foundation.Utility.Flags)
local devAssert = require(Foundation.Utility.devAssert)
local getBindableValue = require(Foundation.Utility.getBindableValue)
local mapBindable = require(Foundation.Utility.mapBindable)
local useLastInputMode = require(Foundation.Utility.Input.useLastInputMode)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local ControlState = require(Foundation.Enums.ControlState)
local InputLabelSize = require(Foundation.Enums.InputLabelSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local InputMode = require(Foundation.Utility.Input.InputMode)
local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Providers.Style.Tokens)

local calculateInputSliderValue = require(script.Parent.calculateInputSliderValue)
local formatInputSliderValue = require(script.Parent.formatInputSliderValue)
local snapInputSliderValue = require(script.Parent.snapInputSliderValue)
local useInputSliderCapture = require(script.Parent.useInputSliderCapture)
local useInputSliderFill = require(script.Parent.useInputSliderFill)
local useInputSliderVariants = require(script.Parent.useInputSliderVariants)
local useTypedValueSteps = require(script.Parent.useTypedValueSteps)
local u142 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
}
local u147 = {sensitivity = 1, isDisabled = false, testId = "--foundation-input-slider"}
u147.variant = if not Flags.FoundationInputSliderVariant then nil else InputVariant.Standard

local function ScrubDragDetector(a1) -- Line: 124; upvalues: React (val); types: a1: table
    if not a1.isPresent then
        return nil
    end

    local createElement = React.createElement
    local v1 = {
        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
        SelectionModeDragSpeed = UDim2.new(),
        Enabled = a1.isEnabled,
    }
    v1[React.Tag] = (("data-testid=%*"):format(a1.testId))
    v1[React.Event.DragStart] = a1.onDragStart
    v1[React.Event.DragContinue] = a1.onDragContinue
    v1[React.Event.DragEnd] = a1.onDragEnd

    return createElement("UIDragDetector", v1)
end

local function isSelectedState(a1) -- Line: 140; upvalues: ControlState (val)
    local v1 = true

    if a1 ~= ControlState.Selected then
        v1 = a1 == ControlState.SelectedPressed
    end

    return v1
end

local function isHoveredState(a1) -- Line: 144; upvalues: ControlState (val)
    local v1 = true

    if a1 ~= ControlState.Hover then
        v1 = a1 == ControlState.Pressed
    end

    return v1
end

local function isPointerOver(a1, a2) -- Line: 148; upvalues: ControlState (val)
    local v1 = true

    if a1 ~= ControlState.Hover then
        v1 = a1 == ControlState.Pressed
    end

    if not v1 then
        v1 = true

        if a2 ~= ControlState.Hover then
            v1 = a2 == ControlState.Pressed
        end
    end

    return v1
end

local function getFieldStateLayerStyle(a1, a2, a3)
    -- Line: 154
    -- upvalues: getStateLayerStyle (val), ControlState (val)
    -- types: a3: boolean
    if a3 then
        return getStateLayerStyle(a1, nil, ControlState.Pressed)
    end

    local v1 = true

    if a2 ~= ControlState.Hover then
        v1 = a2 == ControlState.Pressed
    end

    if v1 then
        return getStateLayerStyle(a1, nil, a2)
    end

    return nil
end

local function resolveSensitivity(a1) -- Line: 167; upvalues: devAssert (val); types: a1: number
    local v1
    devAssert(a1 > 0, (("InputSlider: sensitivity must be positive, got %*."):format(a1)))

    if v1 then
        return a1
    end

    return 1
end

local function resolveStep(a1) -- Line: 173; upvalues: devAssert (val); types: a1: number?
    local v1

    if a1 == nil then
        return nil
    end

    devAssert(a1 > 0, (("InputSlider: step must be positive, got %*."):format(a1)))

    if v1 then
        return a1
    end

    return nil
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 183
        -- upvalues: withDefaults (val), u147 (val), useTokens (val), usePlugin (val), useLastInputMode (val)
        -- upvalues: devAssert (val), React (val), Flags (val), ControlState (val), getBindableValue (val)
        -- upvalues: calculateInputSliderValue (val), OnChangeCallbackReason (val), formatInputSliderValue (val)
        -- upvalues: snapInputSliderValue (val), useTypedValueSteps (val), useInputSliderCapture (val)
        -- upvalues: useSliderDirectionalInput (val), InputMode (val), useInputSliderVariants (val)
        -- upvalues: useInputSliderFill (val), mapBindable (val), InputVariant (val), getStateLayerStyle (val)
        -- upvalues: useStyleTags (val), View (val), withCommonProps (val), u142 (val), StateLayerAffordance (val)
        -- upvalues: InputLabel (val), InputLabelSize (val), ScrubDragDetector (val), Dash (val), Text (val)
        local startCapture, u126, u29, u351, v1, v2, v3, v4, v5, v6, v7
        local u5 = withDefaults(a1, u147)
        local v8 = useTokens()
        local u9 = usePlugin()
        local u11 = useLastInputMode()
        local range = u5.range
        local step = u5.step

        if step ~= nil then
            local v9
            devAssert(step > 0, (("InputSlider: step must be positive, got %*."):format(step)))

            u29 = if not v9 then nil else step
        else
            u29 = nil
        end

        local sensitivity = u5.sensitivity
        devAssert(sensitivity > 0, (("InputSlider: sensitivity must be positive, got %*."):format(sensitivity)))

        local u47 = if not v1 then 1 else sensitivity
        local isDisabled = u5.isDisabled
        local u54 = React.useRef(nil)
        local u58 = React.useRef(nil)
        local u62 = React.useRef(false)
        local u69 = if not Flags.FoundationSliderSharedCapture then React.useRef(0) else nil
        local u73 = React.useRef(false)
        local u77, u78 = React.useState(false)
        local v10, u83 = React.useState(false)
        local v11, u88 = React.useState(false)
        local isCaptured = false
        local u99 = nil

        if not Flags.FoundationSliderSharedCapture then
            v2, v3 = React.useState(false)
            isCaptured = v2
            u99 = v3
        end

        v2, v3 = React.useState(ControlState.Initialize)
        local v12, v13 = React.useState(ControlState.Initialize)
        local u115, u116 = React.useBinding("")

        if not Flags.FoundationSliderSharedCapture then
            u126 = true

            if v2 ~= ControlState.Selected then
                u126 = v2 == ControlState.SelectedPressed
            end
        else
            u126 = nil
        end

        local useCallback = React.useCallback
        local v14 = {u5.value, range}
        local u143 = useCallback(
            function() -- Line: 213; upvalues: getBindableValue (upval), u5 (val), range (val)
                return (math.clamp(getBindableValue(u5.value), range.Min, range.Max))
            end,
            v14
        )
        local useCallback_2 = React.useCallback
        local v15 = {u5.onValueChanged, u143}
        local u150 = useCallback_2(
            function(a1, a2) -- Line: 217; upvalues: u143 (val), u5 (val); types: a1: number
                if a1 ~= u143() then
                    u5.onValueChanged(a1, a2)
                end
            end,
            v15
        )
        local v16 = {isDisabled}
        local u162 = React.useCallback(
            function() -- Line: 223; upvalues: u54 (val), isDisabled (val)
                local current = u54.current

                if current ~= nil and not isDisabled then
                    current:CaptureFocus()

                    task.defer(function() -- Line: 231; upvalues: current (val)
                        if current.Parent ~= nil and current:IsFocused() then
                            current.SelectionStart = 1
                            current.CursorPosition = utf8.len(current.Text) + 1
                        end
                    end)
                end
            end,
            v16
        )
        local v17 = {isDisabled, u143}
        v15 = React.useCallback(
            function(a1, a2)
                -- Line: 239
                -- upvalues: isDisabled (val), u88 (val), u58 (val), u143 (val)
                -- types: a1: userdata, a2: userdata
                if isDisabled then
                    return
                end

                u88(true)

                u58.current = {
                    hasStarted = false,
                    pressX = a2.X,
                    originX = a2.X,
                    startValue = u143(),
                }
            end,
            v17
        )
        local useCallback_5 = React.useCallback
        local v18 = {u5.onDragStarted, u150, u47, u29, range}
        v16 = useCallback_5(
            function(a1, a2)
                -- Line: 252
                -- upvalues: u58 (val), u73 (val), u83 (val), u5 (val), u150 (val), calculateInputSliderValue (upval)
                -- upvalues: u47 (val), u29 (val), range (val), OnChangeCallbackReason (upval)
                -- types: a1: userdata, a2: userdata
                local current = u58.current

                if current == nil then
                    return
                end

                if not current.hasStarted then
                    if (math.abs(a2.X - current.pressX)) < 3 then
                        return
                    end

                    current.hasStarted = true
                    current.originX = a2.X
                    u73.current = false

                    u83(true)

                    if u5.onDragStarted then
                        u5.onDragStarted()
                    end
                end

                u150(calculateInputSliderValue(current.startValue, a2.X - current.originX, u47 * 0.25, u29, range), OnChangeCallbackReason.Drag)
            end,
            v18
        )
        local useCallback_6 = React.useCallback
        local v19 = {u5.onDragEnded, u162}
        v17 = useCallback_6(
            function() -- Line: 284; upvalues: u88 (val), u58 (val), u83 (val), u5 (val), u162 (val)
                u88(false)

                local current = u58.current
                u58.current = nil

                if current == nil then
                    return
                end

                if not current.hasStarted then
                    u162()
                    return
                end

                u83(false)

                if not u5.onDragEnded then
                    return
                end

                u5.onDragEnded()
            end,
            v19
        )
        local u209 = React.useRef(u5.onDragEnded)
        u209.current = u5.onDragEnded
        local u215 = React.useCallback(
            function() -- Line: 308; upvalues: u58 (val), u83 (val), u209 (val)
                local current = u58.current
                u58.current = nil

                if current ~= nil and current.hasStarted then
                    u83(false)

                    if u209.current then
                        u209.current()
                    end
                end
            end,
            {}
        )

        React.useEffect(
            function() -- Line: 321; upvalues: u58 (val), u209 (val)
                return function() -- Line: 322; upvalues: u58 (upval), u209 (upval)
                    local current = u58.current
                    u58.current = nil

                    if current ~= nil and current.hasStarted and u209.current then
                        u209.current()
                    end
                end
            end,
            {}
        )

        local v20 = {u143}
        local v21 = React.useCallback(
            function(a1)
                -- Line: 332
                -- upvalues: formatInputSliderValue (upval), u143 (val), u62 (val), u116 (val), u78 (val)
                -- types: a1: userdata
                local v1 = formatInputSliderValue(u143())
                u62.current = false

                u116(v1)

                a1.Text = v1
                u78(true)
            end,
            v20
        )
        local v22 = {u143, u150, range, u29}
        local v23 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 341
                -- upvalues: u78 (val), u62 (val), formatInputSliderValue (upval), u143 (val)
                -- upvalues: snapInputSliderValue (upval), u29 (val), range (val), u73 (val), u150 (val)
                -- upvalues: OnChangeCallbackReason (upval)
                -- types: a1: userdata, a2: boolean, a3: userdata?
                u78(false)

                local v1 = false

                if a3 ~= nil then
                    v1 = a3.KeyCode == Enum.KeyCode.Escape
                end

                if not u62.current and not v1 then
                    local v2 = tonumber(a1.Text)
                    local v3 = v2 ~= v2

                    if v2 ~= nil and not v3 and a1.Text ~= formatInputSliderValue(u143()) then
                        local v4 = snapInputSliderValue(v2, u29, range)

                        if v4 ~= u143() then
                            u73.current = true
                        end

                        u150(v4, if not a2 then OnChangeCallbackReason.FocusLost else OnChangeCallbackReason.Keyboard)

                        return
                    end

                    return
                end

                u62.current = false
            end,
            v22
        )
        v20 = React.useCallback(
            function(a1) -- Line: 373; upvalues: u116 (val); types: a1: userdata
                u116(a1.Text)
            end,
            {}
        )
        local u251 = React.useCallback(
            function() -- Line: 377; upvalues: u54 (val), u62 (val)
                local current = u54.current

                if current and current:IsFocused() then
                    u62.current = true
                    current:ReleaseFocus()
                end
            end,
            {}
        )

        if Flags.FoundationInputSliderTypedValueSteps then
            useTypedValueSteps({
                defaultStep = 1,
                isTyping = u77,
                isDisabled = isDisabled,
                textBoxRef = u54,
                step = u29,
                range = range,
                getValue = u143,
                changeValue = u150,
            })
        end

        local v24 = if not Flags.FoundationSliderSharedCapture then
            nil
        else
            useInputSliderCapture({
                getValue = u143,
                changeValue = u150,
                range = range,
                step = u29,
                isDisabled = isDisabled,
                isFocused = u77,
                lastInputMode = u11,
            })

        if Flags.FoundationSliderSharedCapture then
            isCaptured = v24.isCaptured
        end

        if not Flags.FoundationSliderSharedCapture then
            local v25 = {u143}
            startCapture = React.useCallback(
                function() -- Line: 416; upvalues: u69 (val), u143 (val), u99 (ref)
                    u69.current = u143()
                    u99(true)
                end,
                v25
            )
        else
            startCapture = v24.startCapture
        end

        local commitCapture = if not Flags.FoundationSliderSharedCapture then
            React.useCallback(
                function() -- Line: 423; upvalues: u99 (ref)
                    u99(false)
                end,
                {}
            )
        else
            v24.commitCapture

        if not Flags.FoundationSliderSharedCapture then
            v5 = {u150}
            u351 = React.useCallback(
                function() -- Line: 429; upvalues: u150 (val), u69 (val), OnChangeCallbackReason (upval), u99 (ref)
                    u150(u69.current, OnChangeCallbackReason.Keyboard)
                    u99(false)
                end,
                v5
            )
        else
            u351 = nil
        end

        if not Flags.FoundationSliderSharedCapture then
            local v26 = {u143, u150, u351, u29, range}
            v4 = React.useMemo(
                function()
                    -- Line: 436
                    -- upvalues: u143 (val), u29 (val), range (val), u150 (val), OnChangeCallbackReason (upval)
                    -- upvalues: u351 (val)
                    return {
                        getValue = u143,
                        onStep = function(a1)
                            -- Line: 439
                            -- upvalues: u29 (upval), u143 (upval), range (upval), u150 (upval)
                            -- upvalues: OnChangeCallbackReason (upval)
                            -- types: a1: number
                            if u29 == nil then
                                local v1 = u143()
                                a1 = math.clamp(v1 + math.sign(a1 - v1) * 1, range.Min, range.Max)
                            end

                            u150(a1, OnChangeCallbackReason.Keyboard)
                        end,
                        onExit = u351,
                    }
                end,
                v26
            )
        else
            v4 = nil
        end

        if not Flags.FoundationSliderSharedCapture then
            useSliderDirectionalInput(isCaptured and not isDisabled, u29 or 1, range, false, v4)

            v6 = {isCaptured, u126, u77, u11}
            React.useEffect(
                function()
                    -- Line: 464
                    -- upvalues: u11 (val), InputMode (upval), isCaptured (ref), u126 (val), u77 (val), u99 (ref)
                    local v1 = false

                    if u11 ~= nil then
                        v1 = u11 ~= InputMode.Directional
                    end

                    if isCaptured then
                        if not u126 or u77 or v1 then
                            u99(false)
                        end
                    end
                end,
                v6
            )
        end

        v6 = {isCaptured, commitCapture, u162, startCapture}
        v5 = React.useCallback(
            function(a1, a2)
                -- Line: 474
                -- upvalues: isCaptured (ref), commitCapture (val), u162 (val), startCapture (val)
                -- types: a1: userdata, a2: userdata
                local v1 = true

                if a2.KeyCode ~= Enum.KeyCode.Return then
                    v1 = a2.KeyCode == Enum.KeyCode.KeypadEnter
                end

                if not v1 and a2.KeyCode ~= Enum.KeyCode.ButtonA then
                    return
                end

                if isCaptured then
                    commitCapture()
                    return
                end

                if v1 then
                    u162()
                    return
                end

                startCapture()
            end,
            v6
        )
        local v27 = {isDisabled, u215}

        React.useEffect(
            function() -- Line: 489; upvalues: isDisabled (val), Flags (upval), u99 (ref), u251 (val), u215 (val)
                if isDisabled then
                    if not Flags.FoundationSliderSharedCapture then
                        u99(false)
                    end

                    u251()
                    u215()
                end
            end,
            v27
        )

        local u558 = not isDisabled

        if u558 then
            u558 = not u77

            if u558 then
                u558 = v10

                if not u558 then
                    u558 = true

                    if v2 ~= ControlState.Hover then
                        u558 = v2 == ControlState.Pressed
                    end

                    if not u558 then
                        u558 = true

                        if v12 ~= ControlState.Hover then
                            u558 = v12 == ControlState.Pressed
                        end
                    end
                end
            end
        end

        local v28 = {u9, u558}
        React.useEffect(
            function() -- Line: 503; upvalues: u9 (val), u558 (val)
                if u9 ~= nil and u558 then
                    local Mouse = u9:GetMouse()
                    local Icon = Mouse.Icon
                    Mouse.Icon = "rbxasset://SystemCursors/SizeEW"

                    return function() -- Line: 511; upvalues: Mouse (val), Icon (val)
                        Mouse.Icon = Icon
                    end
                end
            end,
            v28
        )

        v6 = useInputSliderVariants(v8, u77 or v10 or isCaptured, isDisabled, u5.variant, u558 or isCaptured)
        v27 = useInputSliderFill(u5.value, range, v6.fill.filledStyle, v6.fill.unfilledStyle, u73)
        local useMemo_2 = React.useMemo
        local v29 = {u77, u115, u5.value, range}
        v28 = useMemo_2(
            function()
                -- Line: 531
                -- upvalues: u77 (val), u115 (val), mapBindable (upval), u5 (val), formatInputSliderValue (upval)
                -- upvalues: range (val)
                if u77 then
                    return u115
                end

                return mapBindable(
                    u5.value,
                    function(a1)
                        -- Line: 535
                        -- upvalues: formatInputSliderValue (upval), range (upval)
                        -- types: a1: number
                        return formatInputSliderValue((math.clamp(a1, range.Min, range.Max)))
                    end
                )
            end,
            v29
        )
        local FoundationInputSliderVariant = Flags.FoundationInputSliderVariant
            and u5.variant == InputVariant.Utility

        if isDisabled or u77 or isCaptured or FoundationInputSliderVariant then
            v29 = nil
        elseif not v10 then
            v7 = true

            if v2 ~= ControlState.Hover then
                v7 = v2 == ControlState.Pressed
            end

            v29 = if not v7 then nil else getStateLayerStyle(v8, nil, v2)
        else
            v29 = getStateLayerStyle(v8, nil, ControlState.Pressed)
        end

        v7 = useStyleTags(v6.textBox.tag)
        local v30 = {isPresent = v10 or v11 or u11 ~= InputMode.Directional}
        v30.isEnabled = not u77 and (not isDisabled or v11)
        v30.onDragStart = v15
        v30.onDragContinue = v16
        v30.onDragEnd = v17
        local createElement = React.createElement
        local v31 = withCommonProps(
            u5,
            {
                Size = UDim2.new(u5.width or UDim.new(1, 0), UDim.new()),
                tag = v6.container.tag,
                selectionGroup = if not isCaptured then nil else u142,
                ref = a2,
            }
        )
        local v32 = {
            Label = if not u5.label or u5.label == "" then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "auto-xy",
                        LayoutOrder = 1,
                        onStateChanged = v13,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        selection = {Selectable = false},
                        isDisabled = isDisabled,
                        testId = ("%*--label"):format(u5.testId),
                    },
                    {
                        Text = React.createElement(
                            InputLabel,
                            {
                                Text = u5.label,
                                size = InputLabelSize.XSmall,
                                isDisabled = isDisabled,
                                testId = ("%*--label-text"):format(u5.testId),
                            }
                        ),
                        DragDetector = React.createElement(
                            ScrubDragDetector,
                            Dash.join(
                                v30,
                                {testId = ("%*--label--drag-detector"):format(u5.testId)}
                            )
                        ),
                    }
                ),
        }
        local createElement_5 = React.createElement
        local v33 = {
            LayoutOrder = 2,
            tag = v6.field.tag,
            stateLayer = {affordance = StateLayerAffordance.None},
            backgroundStyle = v6.field.backgroundStyle,
            cursor = v6.field.cursor,
            onStateChanged = v3,
            onActivated = v5,
            isDisabled = isDisabled,
            ref = if not Flags.FoundationSliderSharedCapture then nil else v24.fieldRef,
            testId = ("%*--field"):format(u5.testId),
        }
        local v34 = {}
        local createElement_6 = React.createElement
        local v35 = {Color = v27.color, Transparency = v27.transparency, Offset = v27.offset}
        v35[React.Tag] = (("data-testid=%*--fill"):format(u5.testId))
        v34.Fill = createElement_6("UIGradient", v35)
        v34.DragDetector = React.createElement(
            ScrubDragDetector,
            Dash.join(
                v30,
                {testId = ("%*--field--drag-detector"):format(u5.testId)}
            )
        )
        v34.StateLayer = if not v29 then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full radius-small",
                    ZIndex = 2,
                    backgroundStyle = v29,
                    testId = ("%*--state-layer"):format(u5.testId),
                }
            )
        local createElement_9 = React.createElement
        local v36 = {}
        local createElement_10 = React.createElement
        local v37 = {
            Text = v28,
            ClearTextOnFocus = false,
            TextEditable = not isDisabled,
            Interactable = u77,
            Selectable = false,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromScale(0, 1),
            TextColor3 = v6.textBox.TextColor3,
            TextTransparency = v6.textBox.TextTransparency,
            LayoutOrder = 1,
            ref = u54,
        }
        v37[React.Tag] = (("%* data-testid=%*--textbox"):format(v7, u5.testId))
        v37[React.Event.Focused] = v21
        v37[React.Event.FocusLost] = v23
        v37[React.Change.Text] = v20
        v36.Value = createElement_10("TextBox", v37)
        v36.Suffix = if not u5.suffix then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = u5.suffix,
                    tag = v6.suffix.tag,
                    textStyle = v6.suffix.textStyle,
                    testId = ("%*--suffix"):format(u5.testId),
                }
            )
        v34.Content = createElement_9(
            View,
            {tag = "row align-y-center gap-xxsmall size-full padding-x-small", ZIndex = 3},
            v36
        )
        v32.Field = createElement_5(View, v33, v34)

        return (createElement(View, v31, v32))
    end)
)