-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalTextInput.InternalTextInput
-- Decompile time: 43.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Components = Foundation.Components
local Icon = require(Components.Icon)
local Padding = require(Components.Padding)
local ScrollView = require(Components.ScrollView)

require(Components.Types)

local View = require(Components.View)
local Constants = require(Foundation.Constants)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local getBindableValue = require(Foundation.Utility.getBindableValue)
local getDisabledStyle = require(Foundation.Utility.getDisabledStyle)
local getMultiLineTextHeight = require(Foundation.Utility.getMultiLineTextHeight)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local mapBindable = require(Foundation.Utility.mapBindable)
local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
local truncateTextToCursor = require(script.Parent.truncateTextToCursor)
local useBindable = require(Foundation.Utility.useBindable)
local usePreferredInput = require(Foundation.Utility.usePreferredInput)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local useTextInputVariants = require(Components.TextInput.useTextInputVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputFocusBehavior = require(Foundation.Enums.InputFocusBehavior)
local InputSize = require(Foundation.Enums.InputSize)
local InputVariant = require(Foundation.Enums.InputVariant)
local Radius = require(Foundation.Enums.Radius)

require(Foundation.Enums.ControlState)

local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local u118 = {
    numLines = 1,
    testId = "--foundation-internal-text-input",
    Selectable = true,
    size = InputSize.Large,
    variant = InputVariant.Standard,
}
local u125 = React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 132
        -- upvalues: React (val), normalizeFontFace (val), isPluginSecurity (val), Padding (val)
        -- types: a1: table
        local isBoundsChecker = a1.isBoundsChecker
        local v1 = a1.isMultiLine or isBoundsChecker
        local createElement = React.createElement
        local v2 = {
            ClearTextOnFocus = false,
            Selectable = false,
            Active = if not isBoundsChecker then nil else false,
            Visible = if not isBoundsChecker then nil else false,
            FontFace = normalizeFontFace(a1.fontStyle.Font),
            TextSize = a1.fontStyle.FontSize,
            LineHeight = a1.fontStyle.LineHeight,
            TextColor3 = if not a1.textStyle then nil else a1.textStyle.Color3,
            TextTransparency = if not a1.textStyle then nil else a1.textStyle.Transparency,
            MultiLine = v1,
            TextWrapped = v1,
            TextYAlignment = if not v1 then Enum.TextYAlignment.Center else Enum.TextYAlignment.Top,
            TextEditable = if not isBoundsChecker then not a1.isDisabled else false,
            Interactable = a1.Interactable,
            PlaceholderText = a1.placeholder,
            TextInputType = if not isPluginSecurity() then nil else a1.textInputType,
        }
        local Size = if a1.Size == nil then UDim2.fromScale(1, 1) else a1.Size
        v2.Size = Size
        v2.AutomaticSize = a1.automaticSize
        v2.Text = if not isBoundsChecker then a1.text else nil
        v2.ref = a2
        v2[React.Tag] = a1.tag
        v2[React.Change.Text] = a1.onTextChanged
        v2[React.Change.CursorPosition] = a1.onCursorPositionChanged
        v2[React.Event.Focused] = a1.onFocusGained
        v2[React.Event.FocusLost] = a1.onFocusLost
        v2[React.Event.InputChanged] = a1.onInputChanged
        v2[React.Event.InputEnded] = a1.onInputEnded

        return createElement(
            "TextBox",
            v2,
            if not a1.padding then
                nil
            else
                {
                    Padding = React.createElement(
                        Padding,
                        {value = a1.padding}
                    ),
                },
            a1.children
        )
    end)
)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 180
        -- upvalues: withDefaults (val), u118 (val), useTokens (val), React (val), getBindableValue (val)
        -- upvalues: useTextInputVariants (val), useStyleTags (val), usePreferredInput (val), getDisabledStyle (val)
        -- upvalues: InputFocusBehavior (val), getMultiLineTextHeight (val), truncateTextToCursor (val)
        -- upvalues: useBindable (val), ReactUtils (val), View (val), withCommonProps (val), blendTransparencies (val)
        -- upvalues: Constants (val), Radius (val), StateLayerAffordance (val), ScrollView (val), u125 (val)
        -- upvalues: mapBindable (val), Icon (val)
        local u283, v1, v2

        if a1.Selectable == nil then
            a1.Selectable = true
        end

        local u8 = withDefaults(a1, u118)
        local u10 = useTokens()
        local u14 = math.max(1, u8.numLines)
        local u17 = u14 > 1
        local u21 = React.useRef(nil)
        local u25 = React.useRef(nil)
        local u29 = React.useRef(nil)
        local u33 = React.useRef(nil)
        local u37 = React.useRef("")
        local u44 = React.useRef(getBindableValue(u8.text))
        local u48 = React.useRef(nil)
        local u52 = React.useRef(Vector2.zero)
        local u56, u57 = React.useState(false)
        local v3, u62 = React.useBinding(false)
        local u67 = React.useCallback(
            function(a1) -- Line: 204; upvalues: u62 (val), u57 (val); types: a1: boolean
                u62(a1)
                u57(a1)
            end,
            {}
        )
        local v4 = useTextInputVariants(u10, u8.size, u8.variant, u8.radius, u56, u8.hasError)
        local container = v4.container
        local v5 = useStyleTags(v4.textBox.tag)
        local v6 = usePreferredInput()
        local u87, u88 = React.useState(false)
        local u91 = v6 == Enum.PreferredInput.Touch
        local Standard = u10.Stroke.Standard
        local u98 = math.ceil(Standard) * 2
        local v7 = math.ceil(u10.Stroke.Thick) * 2
        local v8 = getDisabledStyle(u10.Color.Content.Emphasis, u8.isDisabled)
        local fontStyle = v4.textBox.fontStyle
        local FontSize = fontStyle.FontSize
        local LineHeight = fontStyle.LineHeight
        local u123 = React.useCallback(
            function(a1) -- Line: 228; upvalues: u21 (val), u25 (val)
                if u21.current then
                    u21.current.SelectionStart = a1
                end

                if u25.current then
                    u25.current.SelectionStart = a1
                end
            end,
            {}
        )
        local u128 = React.useCallback(
            function(a1) -- Line: 237; upvalues: u21 (val), u25 (val)
                if u21.current then
                    u21.current.CursorPosition = a1
                end

                if u25.current then
                    u25.current.CursorPosition = a1
                end
            end,
            {}
        )
        local v9 = {u123, u128}
        local u135 = React.useCallback(
            function() -- Line: 246; upvalues: u21 (val), u25 (val), u123 (val), u128 (val)
                local current = u21.current or u25.current

                if current ~= nil and current.Parent ~= nil then
                    local v1 = utf8.len(current.Text)

                    if v1 then
                        u123(0)
                        u128(v1 + 1)
                    end
                end
            end,
            v9
        )
        local useCallback_5 = React.useCallback
        local v10 = {u135, u8.focusBehavior}
        local u142 = useCallback_5(
            function() -- Line: 260; upvalues: u21 (val), u8 (val), InputFocusBehavior (upval), u135 (val)
                if u21.current == nil then
                    return
                end

                u21.current:CaptureFocus()

                if u8.focusBehavior == InputFocusBehavior.Highlight then
                    task.spawn(u135)
                end
            end,
            v10
        )
        local u147 = React.useCallback(
            function() -- Line: 277; upvalues: u21 (val)
                if u21.current then
                    u21.current:ReleaseFocus()
                end
            end,
            {}
        )
        local u152 = React.useCallback(
            function() -- Line: 283; upvalues: u21 (val)
                if u21.current then
                    return (u21.current:IsFocused())
                end

                return nil
            end,
            {}
        )
        local u157 = React.useCallback(
            function() -- Line: 290; upvalues: u21 (val)
                if u21.current then
                    return u21.current.SelectionStart
                end

                return nil
            end,
            {}
        )
        local u162 = React.useCallback(
            function() -- Line: 297; upvalues: u21 (val)
                if u21.current then
                    return u21.current.CursorPosition
                end

                return nil
            end,
            {}
        )
        local v11 = React.useCallback(
            function() -- Line: 304; upvalues: u21 (val)
                if u21.current then
                    u21.current.Text = ""
                end
            end,
            {}
        )
        local v12 = {u162, u152, u157, u142, u147, u128, u123}

        React.useImperativeHandle(
            a2,
            function()
                -- Line: 312
                -- upvalues: u152 (val), u142 (val), u147 (val), u157 (val), u162 (val), u128 (val), u123 (val)
                return {
                    getIsFocused = u152,
                    focus = u142,
                    releaseFocus = u147,
                    getSelectionStart = u157,
                    getCursorPosition = u162,
                    setCursorPosition = u128,
                    setSelectionStart = u123,
                }
            end,
            v12
        )

        local useCallback_11 = React.useCallback
        local v13 = {u8.onChanged, u17, u87}
        local v14 = useCallback_11(
            function(a1)
                -- Line: 334
                -- upvalues: u37 (val), u44 (val), u17 (val), u29 (val), u8 (val)
                -- types: a1: userdata?
                if a1 ~= nil and a1.Parent ~= nil and u37.current == "" then
                    local Text = a1.Text

                    if Text == u44.current then
                        return
                    end

                    u44.current = Text

                    if u17 and u29.current then
                        u29.current.Text = Text
                    end

                    u8.onChanged(Text)
                end
            end,
            v13
        )
        local u201 = React.useRef(false)
        local useCallback_12 = React.useCallback
        local v15 = {u8.onFocus, u8.isDisabled, u91, u17, u8.focusBehavior}
        v13 = useCallback_12(
            function()
                -- Line: 356
                -- upvalues: u8 (val), u17 (val), u91 (val), u21 (val), u37 (val), u88 (val), u67 (val)
                -- upvalues: InputFocusBehavior (upval), u25 (val), u201 (val)
                if u8.isDisabled then
                    return
                end

                if u17 and u91 then
                    if u21.current and u21.current.Parent then
                        u37.current = u21.current.Text
                    end

                    u88(true)
                end

                u67(true)

                if u8.onFocus then
                    u8.onFocus()
                end

                local focusBehavior = u8.focusBehavior

                if focusBehavior ~= InputFocusBehavior.Clear then
                    if focusBehavior == InputFocusBehavior.Highlight then
                        u201.current = true
                    end

                    return
                end

                u37.current = ""

                if u21.current then
                    u21.current.Text = ""
                end

                if not u25.current then
                    return
                end

                u25.current.Text = ""
            end,
            v15
        )
        v12 = React.useCallback(
            function(a1, a2) -- Line: 397; upvalues: u201 (val); types: a1: userdata, a2: userdata
                if a2.UserInputType == Enum.UserInputType.MouseMovement then
                    u201.current = false
                end
            end,
            {}
        )
        local v16 = {u123, u128, u135}
        v15 = React.useCallback(
            function(a1, a2) -- Line: 404; upvalues: u201 (val), u135 (val); types: a1: userdata, a2: userdata
                if not u201.current then
                    return
                end

                u201.current = false

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                u135()
            end,
            v16
        )
        local useCallback_15 = React.useCallback
        local v17 = {u8.onReturnPressed, u17, u8.onFocusLost}
        local v18 = useCallback_15(
            function(a1, a2, a3)
                -- Line: 424
                -- upvalues: u67 (val), u201 (val), u17 (val), u88 (val), u8 (val)
                -- types: a1: userdata, a2: boolean, a3: userdata
                u67(false)

                u201.current = false

                if u17 then
                    u88(false)
                end

                if u8.onFocusLost then
                    u8.onFocusLost(a3)
                end

                if a2 and u8.onReturnPressed then
                    u8.onReturnPressed()
                end
            end,
            v17
        )
        local useCallback_16 = React.useCallback
        local v19 = {u8.onDragStarted}
        local u242 = useCallback_16(
            function(a1, a2) -- Line: 443; upvalues: u48 (val), u8 (val); types: a1: userdata, a2: userdata
                u48.current = a2

                if u8.onDragStarted then
                    u8.onDragStarted(a1, a2)
                end
            end,
            v19
        )
        local useCallback_17 = React.useCallback
        local v20 = {u8.onDrag}
        local u248 = useCallback_17(
            function(a1, a2) -- Line: 450; upvalues: u8 (val); types: a1: userdata, a2: userdata
                if u8.onDrag then
                    u8.onDrag(a1, a2)
                end
            end,
            v20
        )
        local useCallback_18 = React.useCallback
        local v21 = {u8.onDragEnded}
        local u254 = useCallback_18(
            function(a1, a2)
                -- Line: 457
                -- upvalues: u48 (val), u142 (val), u147 (val), u67 (val), u8 (val)
                -- types: a1: userdata, a2: userdata
                if u48.current ~= a2 then
                    u147()
                    u67(false)
                else
                    u142()
                end

                u48.current = nil

                if u8.onDragEnded then
                    u8.onDragEnded(a1, a2)
                end
            end,
            v21
        )
        local useMemo = React.useMemo
        local v22 = {u10, container.radius}
        v20 = useMemo(
            function() -- Line: 470; upvalues: container (val), u10 (val)
                return {
                    radius = UDim.new(0, container.radius),
                    offset = u10.Stroke.Thick,
                    borderWidth = u10.Stroke.Thick,
                }
            end,
            v22
        )
        local v23 = {FontSize, u14, LineHeight}
        local u272 = React.useMemo(
            function()
                -- Line: 478
                -- upvalues: getMultiLineTextHeight (upval), FontSize (val), u14 (val), LineHeight (val)
                return getMultiLineTextHeight(FontSize, u14, LineHeight)
            end,
            v23
        )
        local useMemo_3 = React.useMemo
        local v24 = {container.minHeight, u98, v7, FontSize, u272, LineHeight}
        u283, v23 = useMemo_3(
            function()
                -- Line: 483
                -- upvalues: container (val), u98 (val), getMultiLineTextHeight (upval), FontSize (val)
                -- upvalues: LineHeight (val), u272 (val)
                local v1 = math.round((container.minHeight - u98 - (getMultiLineTextHeight(FontSize, 1, LineHeight))) * 2)
                    / 2
                local v2 = UDim.new(0, (math.floor(v1 / 2)))
                local v3 = UDim.new(0, (math.ceil(v1 / 2)))
                local v4 = u272 + math.round(v1) + u98

                return {
                    top = v2,
                    bottom = v3,
                    left = UDim.new(0, 0),
                    right = UDim.new(0, 0),
                }, v4
            end,
            v24
        )
        local useMemo_4 = React.useMemo
        local v25 = {u8.horizontalPadding}
        v24 = useMemo_4(
            function() -- Line: 512; upvalues: u8 (val)
                return {
                    left = if not u8.horizontalPadding then nil else u8.horizontalPadding.innerLeft,
                    right = if not u8.horizontalPadding then nil else u8.horizontalPadding.innerRight,
                }
            end,
            v25
        )
        local v26 = u283.bottom.Offset + u283.top.Offset
        v25 = UDim2.new(1, 0, 0, u272 + v26)
        local v27 = {u17}
        local v28 = React.useMemo(
            function() -- Line: 522; upvalues: u17 (val)
                if u17 then
                    return {
                        FillDirection = Enum.FillDirection.Vertical,
                        ItemLineAlignment = Enum.ItemLineAlignment.Center,
                    }
                end

                return nil
            end,
            v27
        )
        local v29 = {u17}
        local v30 = React.useMemo(
            function() -- Line: 531; upvalues: u17 (val)
                if u17 then
                    return {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                    }
                end

                return nil
            end,
            v29
        )
        local v31 = {u283}
        v27 = React.useCallback(
            function(a1)
                -- Line: 542
                -- upvalues: u33 (val), u29 (val), truncateTextToCursor (upval), u283 (val)
                -- types: a1: userdata
                local current = u33.current
                local current_2 = u29.current

                if current ~= nil and current_2 ~= nil then
                    local v1 = a1.TextSize * a1.LineHeight
                    local Y = current.CanvasPosition.Y
                    current_2.Text = truncateTextToCursor(a1)
                    local Y_2 = current_2.TextBounds.Y
                    local v2 = Y - u283.top.Offset + u283.bottom.Offset
                    local v3 = Y + current.AbsoluteSize.Y - u283.top.Offset
                        - u283.bottom.Offset

                    if Y_2 - v1 < v2 then
                        current.CanvasPosition = current.CanvasPosition
                            + Vector2.new(0, Y_2 - v1 - v2)
                    end

                    if v3 < Y_2 then
                        current.CanvasPosition = current.CanvasPosition
                            + Vector2.new(0, Y_2 - v3)
                    end
                end
            end,
            v31
        )
        v29 = React.useCallback(
            function(a1) -- Line: 575; upvalues: u33 (val), u52 (val); types: a1: userdata?
                if a1 == nil then
                    return
                end

                u33.current = a1
                a1.ClipsDescendants = true
                a1.CanvasPosition = u52.current
            end,
            {}
        )
        v31 = React.useCallback(
            function(a1) -- Line: 585; upvalues: u37 (val); types: a1: userdata?
                if a1 then
                    a1.Text = u37.current
                    u37.current = ""

                    task.delay(
                        0,
                        function() -- Line: 589; upvalues: a1 (val)
                            if a1.Parent ~= nil then
                                a1:CaptureFocus()
                            end
                        end
                    )
                end
            end,
            {}
        )
        local v32 = React.useCallback(
            function(a1) -- Line: 597; upvalues: u52 (val); types: a1: userdata
                u52.current = a1.CanvasPosition
            end,
            {}
        )
        local useMemo_7 = React.useMemo
        local v33 = {u242, u248, u254, u56, u8.isDisabled}
        local v34 = useMemo_7(
            function() -- Line: 602; upvalues: u8 (val), React (upval), u242 (val), u248 (val), u254 (val), u56 (val)
                if not u8.onDragStarted and not u8.onDrag and not u8.onDragEnded then
                    return nil
                end

                return React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                        [React.Event.DragStart] = u242,
                        [React.Event.DragContinue] = u248,
                        [React.Event.DragEnd] = u254,
                        ["Enabled"] = not u56 and not u8.isDisabled,
                    }
                )
            end,
            v33
        )
        local v35 = useBindable(u8.horizontalPadding and u8.horizontalPadding.left or UDim.new(0, 0))
        v33 = useBindable(u8.horizontalPadding and u8.horizontalPadding.right or UDim.new(0, 0))
        local useMemo_8 = React.useMemo
        local v36 = {u8.hasClearButton, container.minHeight, u10.Stroke.Standard}
        local v37 = useMemo_8(
            function() -- Line: 622; upvalues: u8 (val), container (val), u10 (val)
                if u8.hasClearButton then
                    return (UDim2.fromOffset(0, (container.minHeight - u10.Stroke.Standard) / 2))
                end

                return nil
            end,
            v36
        )
        local v38 = ReactUtils.useComposedRef(u25, v31)
        local createElement = React.createElement
        local v39 = {ref = u8.inputRef, Size = UDim2.new(1, 0, 0, v23)}
        local v40 = {}
        local Selectable = u8.Selectable and not u8.isDisabled
        v40.Selectable = Selectable
        v40.NextSelectionUp = u8.NextSelectionUp
        v40.NextSelectionDown = u8.NextSelectionDown
        v40.NextSelectionLeft = u8.NextSelectionLeft
        v40.NextSelectionRight = u8.NextSelectionRight
        v39.selection = v40
        v39.cursor = v20

        if not container.strokeStyle or not container.strokeThickness then
            v40 = nil
        else
            v40 = {Color = container.strokeStyle.Color3}
            local Transparency = if not u8.isDisabled then
                container.strokeStyle.Transparency
            else
                blendTransparencies(container.strokeStyle.Transparency, Constants.DISABLED_TRANSPARENCY)
            v40.Transparency = Transparency
            v40.Thickness = container.strokeThickness
            v40.BorderStrokePosition = if not u56 then
                Enum.BorderStrokePosition.Inner
            else
                Enum.BorderStrokePosition.Center
        end

        v39.stroke = v40
        v39.cornerRadius = if u8.radius ~= Radius.Circle then
            nil
        else
            UDim.new(0, (math.ceil(container.minHeight / 2)))
        v40 = {
            left = v35:map(function(a1) -- Line: 665; upvalues: Standard (val)
                return UDim.new(0, Standard) + a1
            end),
        }
        local v41 = if u8.trailingElement ~= nil then
            v33:map(function(a1) -- Line: 671; upvalues: Standard (val)
                return UDim.new(0, Standard) + a1
            end)
        else
            if not u8.hasClearButton then
                v33:map(function(a1) -- Line: 671; upvalues: Standard (val)
                    return UDim.new(0, Standard) + a1
                end)
            else
                UDim.new(0, Standard)
        v40.right = v41
        v40.top = UDim.new(0, Standard)
        v40.bottom = UDim.new(0, Standard)
        v39.padding = v40
        v39.onActivated = if u8.isDisabled then nil else u142
        v39.isDisabled = u8.isDisabled
        v39.backgroundStyle = if u8.backgroundGradient then
            getDisabledStyle(
                {Transparency = 0.001, Color3 = Color3.new(1, 1, 1)},
                u8.isDisabled
            )
        else
            if not container.bgStyle then
                nil
            else
                getDisabledStyle(
                    {
                        Color3 = container.bgStyle.Color3,
                        Transparency = container.bgStyle.Transparency,
                    },
                    u8.isDisabled
                )
        v39.stateLayer = {affordance = StateLayerAffordance.None}
        v39.tag = container.tag
        v39.testId = ("%*--outer-container"):format(u8.testId)
        local v42 = withCommonProps(u8, v39)
        local v43 = {DragDetector = v34, Background = u8.backgroundGradient}
        v43.Leading = if not u8.leadingElement then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "size-0-full auto-x",
                    GroupTransparency = if not u8.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    testId = ("%*--leading"):format(u8.testId),
                },
                u8.leadingElement
            )
        local createElement_3 = React.createElement
        v41 = {
            LayoutOrder = 2,
            tag = "fill size-full clip",
            selection = {Selectable = false},
            scroll = v30,
            layout = v28,
        }
        v41.onCanvasPositionChanged = if not u17 then nil else v32
        v41.scrollingFrameRef = if not u17 then nil else v29
        v41.padding = v24
        v41.testId = ("%*--textbox-wrapper"):format(u8.testId)
        local v44 = {}

        if u87 then
            v1 = nil
        else
            local createElement_4 = React.createElement
            v2 = {
                text = u8.text,
                placeholder = u8.placeholder,
                textInputType = u8.textInputType,
                fontStyle = fontStyle,
                textStyle = v8,
                isMultiLine = u17,
                isDisabled = u8.isDisabled,
                ref = u21,
            }
            v2.tag = ("%* data-testid=%*--textbox"):format(v5 or "", u8.testId)
            v2.Interactable = if v34 == nil then nil else v3
            v2.Size = if not u17 then nil else v25
            v2.automaticSize = mapBindable(
                u8.text,
                function(a1) -- Line: 733; upvalues: u17 (val), u87 (val)
                    if u17 and not u87 and a1 ~= "" then
                        return Enum.AutomaticSize.Y
                    end

                    return nil
                end
            )
            v2.padding = u283
            v2.onFocusGained = v13
            v2.onFocusLost = if not u17 then v18 else if not u91 then v18 else nil
            v2.onTextChanged = v14
            v2.onCursorPositionChanged = if not u17 then nil else v27
            v2.onInputChanged = v12
            v2.onInputEnded = v15
            v1 = createElement_4(
                u125,
                v2,
                {
                    BoundsChecker = if not u17 then
                        nil
                    else
                        React.createElement(
                            u125,
                            {
                                isBoundsChecker = true,
                                fontStyle = fontStyle,
                                textStyle = v8,
                                Size = UDim2.new(1, 0, 1, v26),
                                ref = u29,
                            }
                        ),
                }
            )
        end

        v44.TextBox = v1

        if not u17 or not u87 then
            v1 = nil
        else
            local createElement_6 = React.createElement
            v2 = {
                text = u8.text,
                placeholder = u8.placeholder,
                textInputType = u8.textInputType,
                fontStyle = fontStyle,
                textStyle = v8,
                isMultiLine = u17,
                isDisabled = u8.isDisabled,
                padding = u283,
                ref = v38,
            }
            v2.tag = ("%* data-testid=%*--mobile-textbox"):format(v5 or "", u8.testId)
            v2.Interactable = if v34 == nil then nil else v3
            v2.Size = v25
            v2.onFocusLost = if not u17 then nil else if not u91 then nil else v18
            v2.onTextChanged = v14
            v2.onCursorPositionChanged = if not u17 then nil else v27
            v1 = createElement_6(u125, v2)
        end

        v44.MobileTextBox = v1
        v43.TextBoxWrapper = createElement_3(if not u17 then View else ScrollView, v41, v44)
        v43.Clear = if not u8.hasClearButton then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    isDisabled = u8.isDisabled,
                    GroupTransparency = if not u8.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    Visible = mapBindable(
                        u8.text,
                        function(a1) -- Line: 788
                            return a1 ~= ""
                        end
                    ),
                    tag = v4.clearButton.tag,
                },
                {
                    ClearButton = React.createElement(
                        View,
                        {
                            tag = "anchor-center-left auto-xy",
                            onActivated = v11,
                            padding = UDim.new(0, v4.clearButton.padding),
                            Position = v37,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            testId = ("%*--clear-button"):format(u8.testId),
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {name = v4.clearButton.icon}
                            ),
                        }
                    ),
                }
            )
        v43.Trailing = if not u8.trailingElement then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 4,
                    tag = "size-0-full auto-x",
                    GroupTransparency = if not u8.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    testId = ("%*--trailing"):format(u8.testId),
                },
                u8.trailingElement
            )

        return createElement(View, v42, v43)
    end)
)