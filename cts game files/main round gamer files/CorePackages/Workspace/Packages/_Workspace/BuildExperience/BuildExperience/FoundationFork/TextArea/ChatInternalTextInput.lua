-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.ChatInternalTextInput
-- Decompile time: 95.33 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Components = Foundation.Components
local Icon = require(Components.Icon)
local Padding = require(Components.Padding)
local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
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
local truncateTextToCursor = require(Foundation.Components.InternalTextInput.truncateTextToCursor)
local chatTextAreaDebug = require(script.Parent.chatTextAreaDebug)
local measureTextLineCount = require(script.Parent.measureTextLineCount)
local useComposerFocusLock = require(script.Parent.useComposerFocusLock)
local useComposerKeyboardConnections = require(script.Parent.useComposerKeyboardConnections)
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
local ControlState = require(Foundation.Enums.ControlState)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local u142 = {
    numLines = 1,
    testId = "--foundation-internal-text-input",
    Selectable = true,
    size = InputSize.Large,
    variant = InputVariant.Standard,
}
local u149 = React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 143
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
            PlaceholderText = a1.placeholder,
            TextInputType = if not isPluginSecurity() then nil else a1.textInputType,
            ManualFocusRelease = if not a1.manualFocusRelease then nil else true,
            ShouldEmitReturnEvents = if not a1.shouldEmitReturnEvents then nil else true,
            OverlayNativeInput = if not a1.overlayNativeInput then nil else true,
        }
        local Size = if a1.Size == nil then UDim2.fromScale(1, 1) else a1.Size
        v2.Size = Size
        v2.AutomaticSize = a1.automaticSize
        v2.Text = if not isBoundsChecker then
            if typeof(a1.text) ~= "string" then a1.text else a1.text
        else
            nil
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
        -- Line: 192
        -- upvalues: withDefaults (val), u142 (val), useTokens (val), React (val), getBindableValue (val)
        -- upvalues: useTextInputVariants (val), InputVariant (val), useStyleTags (val), usePreferredInput (val)
        -- upvalues: useComposerFocusLock (val), getDisabledStyle (val), getMultiLineTextHeight (val)
        -- upvalues: chatTextAreaDebug (val), measureTextLineCount (val), normalizeFontFace (val)
        -- upvalues: InputFocusBehavior (val), useComposerKeyboardConnections (val), ControlState (val), Radius (val)
        -- upvalues: truncateTextToCursor (val), useBindable (val), ReactUtils (val), View (val), withCommonProps (val)
        -- upvalues: blendTransparencies (val), Constants (val), StateLayerAffordance (val), ScrollView (val)
        -- upvalues: u149 (val), mapBindable (val), Icon (val)
        local Small, v1, v2, v3
        local v4 = a1

        if a1.Selectable == nil then
            v4 = table.clone(a1)
            v4.Selectable = true
        end

        local u13 = withDefaults(v4, u142)
        local u15 = useTokens()
        local u19 = React.useRef(nil)
        local u23 = React.useRef(nil)
        local u27 = React.useRef(nil)
        local u31 = React.useRef(nil)
        local u35 = React.useRef("")
        local u41 = React.useRef(getBindableValue(u13.text))
        local u45 = React.useRef(nil)
        local u49 = React.useRef(Vector2.zero)
        local u53 = React.useRef(false)
        local u57 = React.useRef(0)
        local v5, u62 = React.useState(false)
        local u66, u67 = React.useState(false)
        local v6 = useTextInputVariants(u15, u13.size, u13.variant, u13.radius, u66, u13.hasError)
        local container = v6.container
        local tag_2 = if (if u13.leadingElement == nil then
            if u13.trailingElement == nil then nil else u15.Gap.XSmall
        else
            u15.Gap.Small)
            ~= nil
            or not u13.trailingElement then
            container.tag
        else
            if typeof(container.tag) ~= "string" then
                container.tag
            else
                string.gsub(container.tag, "gap%-large", "gap-xsmall")
        local Default = if not u66 then
            container.strokeStyle
        else
            if u13.variant ~= InputVariant.Standard then
                container.strokeStyle
            else
                if u13.hasError then container.strokeStyle else u15.Color.Stroke.Default
        local v7 = useStyleTags(v6.textBox.tag)
        local isDisabled = u13.isDisabled
        local isDisabled_2 = u13.isDisabled and u13.trailingElement == nil
        local v8 = usePreferredInput()
        local u137, u138 = React.useState(false)
        local u141 = v8 == Enum.PreferredInput.Touch
        local Standard = u15.Stroke.Standard
        local u151 = math.ceil(Standard) * 2
        local v9 = math.ceil(u15.Stroke.Thick) * 2
        local v10 = {u19, u23}

        useComposerFocusLock(isDisabled == true, v10)

        local v11 = getDisabledStyle(u15.Color.Content.Emphasis, isDisabled)
        local fontStyle = v6.textBox.fontStyle
        local FontSize = fontStyle.FontSize
        local LineHeight = fontStyle.LineHeight
        local u204 = getMultiLineTextHeight(FontSize, 1, LineHeight)
        local v12, u209 = React.useState(1)
        local u213, u214 = React.useState(u204)
        local u220 = u13.maxLines ~= nil
        local v13, u226 = React.useState(function() -- Line: 258; upvalues: getBindableValue (upval), u13 (val)
            return getBindableValue(u13.text)
        end)
        local useEffect = React.useEffect
        local v14 = {u13.composerDebug}

        useEffect(
            function() -- Line: 262; upvalues: chatTextAreaDebug (upval), u13 (val)
                chatTextAreaDebug.setEnabled(u13.composerDebug == true)
                return function() -- Line: 264
                end
            end,
            v14
        )

        local u248 = React.useCallback(
            function() -- Line: 267; upvalues: u19 (val), u23 (val), u31 (val)
                local current = u19.current or u23.current

                if current and 0 < current.AbsoluteSize.X then
                    return current.AbsoluteSize.X
                end

                local current_2 = u31.current

                if current_2 and 0 < current_2.AbsoluteWindowSize.X then
                    return current_2.AbsoluteWindowSize.X
                end

                return 0
            end,
            {}
        )
        local useCallback_2 = React.useCallback
        local v15 = {FontSize, LineHeight, fontStyle.Font, u13.maxLines, u248, u204}
        local u264 = useCallback_2(
            function(a1)
                -- Line: 280
                -- upvalues: measureTextLineCount (upval), u13 (val), u204 (val), u248 (val), normalizeFontFace (upval)
                -- upvalues: fontStyle (val), FontSize (val), u214 (val)
                -- types: a1: string
                local v1 = measureTextLineCount({
                    text = a1,
                    maxLines = u13.maxLines,
                    singleLineHeight = u204,
                    layoutWidth = u248(),
                    font = normalizeFontFace(fontStyle.Font),
                    fontSize = FontSize,
                })
                u214((math.max(if not v1.boundsY or not (0 < v1.boundsY) then u204 else math.ceil(v1.boundsY), v1.lineCount * u204)))

                return v1.lineCount
            end,
            v15
        )
        local text = if not u220 then getBindableValue(u13.text) else u13.text
        local u278 = if not u13.maxLines then math.max(1, u13.numLines) else v12
        local u285 = if not u13.alwaysMultiLine then u278 > 1 else true
        local useEffect_2 = React.useEffect
        local v16 = {u13.text, u264, u220}

        useEffect_2(
            function()
                -- Line: 311
                -- upvalues: u220 (val), getBindableValue (upval), u13 (val), u226 (val), u209 (val), u264 (val)
                -- upvalues: React (upval), u41 (val), chatTextAreaDebug (upval)
                if not u220 then
                    return function() -- Line: 313
                    end
                end

                local u5 = getBindableValue(u13.text)
                u226(u5)
                u209(u264(u5))

                task.defer(function() -- Line: 318; upvalues: u209 (upval), u264 (upval), u5 (val)
                    u209(u264(u5))
                end)

                if typeof(u13.text) == "table" and u13.text.getValue ~= nil then
                    return React.__subscribeToBinding(
                        u13.text,
                        function(a1)
                            -- Line: 323
                            -- upvalues: u41 (upval), chatTextAreaDebug (upval), u226 (upval), u209 (upval)
                            -- upvalues: u264 (upval)
                            -- types: a1: string
                            if a1 == u41.current then
                                return
                            end

                            chatTextAreaDebug.log("syncFromParent", (("len=%*"):format(utf8.len(a1) or #a1)))

                            u41.current = a1
                            u226(a1)
                            u209(u264(a1))

                            task.defer(function() -- Line: 332; upvalues: u209 (upval), u264 (upval), a1 (val)
                                u209(u264(a1))
                            end)
                        end
                    )
                end

                return function() -- Line: 337
                end
            end,
            v16
        )

        local u330 = React.useCallback(
            function(a1) -- Line: 340; upvalues: u19 (val), u23 (val)
                if u19.current then
                    u19.current.SelectionStart = a1
                end

                if u23.current then
                    u23.current.SelectionStart = a1
                end
            end,
            {}
        )
        local u335 = React.useCallback(
            function(a1) -- Line: 349; upvalues: u19 (val), u23 (val)
                if u19.current then
                    u19.current.CursorPosition = a1
                end

                if u23.current then
                    u23.current.CursorPosition = a1
                end
            end,
            {}
        )
        local v17 = {u330, u335}
        local u342 = React.useCallback(
            function() -- Line: 358; upvalues: u19 (val), u23 (val), u330 (val), u335 (val)
                local current = u19.current or u23.current

                if current ~= nil and current.Parent ~= nil then
                    local v1 = utf8.len(current.Text)

                    if v1 then
                        u330(0)
                        u335(v1 + 1)
                    end
                end
            end,
            v17
        )
        local useCallback_6 = React.useCallback
        local v18 = {u342, u13.focusBehavior}
        local u349 = useCallback_6(
            function() -- Line: 372; upvalues: u19 (val), u13 (val), InputFocusBehavior (upval), u342 (val)
                if u19.current == nil then
                    return
                end

                u19.current:CaptureFocus()

                if u13.focusBehavior == InputFocusBehavior.Highlight then
                    task.spawn(u342)
                end
            end,
            v18
        )
        local u372 = React.useCallback(
            function() -- Line: 389; upvalues: u19 (val), u23 (val), u138 (val), u67 (val)
                if u19.current then
                    u19.current:ReleaseFocus()
                end

                if u23.current then
                    u23.current:ReleaseFocus()
                end

                u138(false)
                u67(false)
            end,
            {}
        )
        local u377 = React.useCallback(
            function() -- Line: 400; upvalues: u19 (val)
                if u19.current then
                    return (u19.current:IsFocused())
                end

                return nil
            end,
            {}
        )
        local u382 = React.useCallback(
            function() -- Line: 407; upvalues: u19 (val)
                if u19.current then
                    return u19.current.SelectionStart
                end

                return nil
            end,
            {}
        )
        local u387 = React.useCallback(
            function() -- Line: 414; upvalues: u19 (val)
                if u19.current then
                    return u19.current.CursorPosition
                end

                return nil
            end,
            {}
        )
        local v19 = React.useCallback(
            function() -- Line: 421; upvalues: u19 (val)
                if u19.current then
                    u19.current.Text = ""
                end
            end,
            {}
        )
        local v20 = {u387, u377, u382, u349, u372, u335, u330}

        React.useImperativeHandle(
            a2,
            function()
                -- Line: 429
                -- upvalues: u377 (val), u349 (val), u372 (val), u62 (val), u382 (val), u387 (val), u335 (val)
                -- upvalues: u330 (val)
                return {
                    getIsFocused = u377,
                    focus = u349,
                    releaseFocus = u372,
                    setHover = u62,
                    getSelectionStart = u382,
                    getCursorPosition = u387,
                    setCursorPosition = u335,
                    setSelectionStart = u330,
                }
            end,
            v20
        )

        local useCallback_12 = React.useCallback
        local v21 = {u13.onChanged, u285, u137, u13.maxLines, u264, u220}
        local v22 = useCallback_12(
            function(a1)
                -- Line: 453
                -- upvalues: u35 (val), u53 (val), u41 (val), u285 (val), u27 (val), u220 (val), u226 (val), u13 (val)
                -- upvalues: u209 (val), u264 (val)
                -- types: a1: userdata?
                if a1 ~= nil and a1.Parent ~= nil and u35.current == "" then
                    local Text = a1.Text

                    if u53.current and Text ~= "" then
                        return
                    end

                    if Text == u41.current then
                        return
                    end

                    u41.current = Text

                    if u285 and u27.current then
                        u27.current.Text = Text
                    end

                    if u220 then
                        u226(Text)
                    end

                    if u13.maxLines then
                        u209(u264(Text))

                        task.defer(function() -- Line: 479; upvalues: u209 (upval), u264 (upval), Text (val)
                            u209(u264(Text))
                        end)
                    end

                    u13.onChanged(Text)
                end
            end,
            v21
        )
        local u488 = React.useRef(false)
        v21 = React.useCallback(
            function(a1, a2) -- Line: 491; upvalues: u488 (val); types: a1: userdata, a2: userdata
                if a2.UserInputType == Enum.UserInputType.MouseMovement then
                    u488.current = false
                end
            end,
            {}
        )
        local v23 = {u330, u335, u342}
        local u501 = React.useCallback(
            function(a1, a2) -- Line: 498; upvalues: u488 (val), u342 (val); types: a1: userdata, a2: userdata
                if not u488.current then
                    return
                end

                u488.current = false

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                u342()
            end,
            v23
        )
        local useCallback_15 = React.useCallback
        local v24 = {u13.maxLines, u264, u13.onChanged, u220}
        local u510 = useCallback_15(
            function(a1)
                -- Line: 517
                -- upvalues: u41 (val), u220 (val), u226 (val), u13 (val), u209 (val), u264 (val)
                -- types: a1: string
                u41.current = a1

                if u220 then
                    u226(a1)
                end

                if u13.maxLines then
                    u209(u264(a1))
                end

                u13.onChanged(a1)
            end,
            v24
        )
        local u519 = false

        if u13.onReturnPressed ~= nil then
            u519 = not u141
        end

        local useCallback_16 = React.useCallback
        local v25 = {u13.onReturnPressed}
        local u540 = useCallback_16(
            function(a1, a2)
                -- Line: 530
                -- upvalues: u13 (val), u57 (val), chatTextAreaDebug (upval), u53 (val)
                -- types: a1: userdata, a2: string
                if u13.onReturnPressed == nil then
                    return
                end

                local v1 = os.clock()

                if v1 - u57.current < 0.15 then
                    chatTextAreaDebug.log("returnSubmit", (("source=%* skipped=debounced"):format(a2)))
                    return
                end

                chatTextAreaDebug.log("returnSubmit", (("source=%*"):format(a2)))

                u57.current = v1
                u53.current = true

                u13.onReturnPressed()

                task.delay(
                    0.15,
                    function() -- Line: 546; upvalues: u53 (upval)
                        u53.current = false
                    end
                )
            end,
            v25
        )
        local v26 = {u540, u510}
        v25 = useComposerKeyboardConnections({
            enabled = if u519 then true else false,
            onReturnPressed = React.useCallback(
                function(a1, a2)
                    -- Line: 551
                    -- upvalues: u19 (val), chatTextAreaDebug (upval), u510 (val), u540 (val)
                    -- types: a1: boolean, a2: boolean
                    local current = u19.current

                    if current ~= nil and current:IsFocused() == true then
                        if not a2 then
                            u540(current, "UserInputService.InputBegan")
                            return
                        end

                        local Text = current.Text
                        task.defer(function()
                            -- Line: 559
                            -- upvalues: current (val), Text (val), chatTextAreaDebug (upval), u510 (upval)
                            if current.Parent == nil then
                                return
                            end

                            local Text_2 = current.Text

                            if Text_2 ~= Text then
                                chatTextAreaDebug.log("returnNewline", "source=UserInputService.InputBegan-shift engineInserted=true")
                                u510(Text_2)
                            end
                        end)
                    end
                end,
                v26
            ),
        })
        local connect = v25.connect
        local disconnect = v25.disconnect
        local useCallback_18 = React.useCallback
        local v27 = {u13.onFocus, isDisabled, u141, u285, u13.focusBehavior, u519, connect}
        local v28 = useCallback_18(
            function()
                -- Line: 588
                -- upvalues: isDisabled (val), u285 (val), u141 (val), u19 (val), u35 (val), u138 (val), u67 (val)
                -- upvalues: u13 (val), u519 (val), connect (val), InputFocusBehavior (upval), u23 (val), u488 (val)
                if isDisabled then
                    return
                end

                if u285 and u141 then
                    if u19.current and u19.current.Parent then
                        u35.current = u19.current.Text
                    end

                    u138(true)
                end

                u67(true)

                if u13.onFocus then
                    u13.onFocus()
                end

                if u519 then
                    connect()
                end

                local focusBehavior = u13.focusBehavior

                if focusBehavior ~= InputFocusBehavior.Clear then
                    if focusBehavior == InputFocusBehavior.Highlight then
                        u488.current = true
                    end

                    return
                end

                u35.current = ""

                if u19.current then
                    u19.current.Text = ""
                end

                if not u23.current then
                    return
                end

                u23.current.Text = ""
            end,
            v27
        )
        local v29 = {u501}
        local v30 = React.useCallback(
            function(a1, a2) -- Line: 636; upvalues: u501 (val); types: a1: userdata, a2: userdata
                u501(a1, a2)
            end,
            v29
        )
        v27 = React.useCallback
        local v31 = {u285, u13.onFocusLost, u519, u540, disconnect}
        v27 = v27(
            function(a1, a2, a3)
                -- Line: 641
                -- upvalues: chatTextAreaDebug (upval), u519 (val), disconnect (val), u67 (val), u488 (val), u285 (val)
                -- upvalues: u138 (val), u13 (val), u540 (val)
                -- types: a1: userdata, a2: boolean, a3: userdata
                chatTextAreaDebug.log("textBox.FocusLost", (("enterPressed=%*"):format(a2)))

                if u519 then
                    disconnect()
                end

                u67(false)

                u488.current = false

                if u285 then
                    u138(false)
                end

                if u13.onFocusLost then
                    u13.onFocusLost(a3)
                end

                if a2 and u519 then
                    u540(a1, "TextBox.FocusLost")
                end
            end,
            v31
        )
        v29 = React.useCallback(
            function(a1) -- Line: 672; upvalues: u62 (val), ControlState (upval)
                u62(a1 == ControlState.Hover)
            end,
            {}
        )
        v31 = React.useCallback
        local v32 = {u13.onDragStarted}
        local u642 = v31(
            function(a1, a2) -- Line: 676; upvalues: u45 (val), u13 (val); types: a1: userdata, a2: userdata
                u45.current = a2

                if u13.onDragStarted then
                    u13.onDragStarted(a1, a2)
                end
            end,
            v32
        )
        local v33 = React.useCallback
        local v34 = {u13.onDrag}
        local u648 = v33(
            function(a1, a2) -- Line: 683; upvalues: u13 (val); types: a1: userdata, a2: userdata
                if u13.onDrag then
                    u13.onDrag(a1, a2)
                end
            end,
            v34
        )
        v32 = React.useCallback
        local v35 = {u13.onDragEnded, u349, u372}
        local u660 = v32(
            function(a1, a2)
                -- Line: 689
                -- upvalues: u45 (val), u349 (val), u372 (val), u67 (val), u13 (val)
                -- types: a1: userdata, a2: userdata
                if u45.current ~= a2 then
                    u372()
                    u67(false)
                else
                    u349()
                end

                u45.current = nil

                if u13.onDragEnded then
                    u13.onDragEnded(a1, a2)
                end
            end,
            v35
        )
        local u677 = if not u13.maxLines then
            nil
        else
            getMultiLineTextHeight(FontSize, u13.maxLines, LineHeight)
        v35 = React.useMemo
        local v36 = {u13.maxLines, u204, u213, u677, FontSize, u278, LineHeight}
        local u710 = v35(
            function()
                -- Line: 706
                -- upvalues: u13 (val), u204 (val), u213 (val), u677 (val), getMultiLineTextHeight (upval)
                -- upvalues: FontSize (val), u278 (val), LineHeight (val)
                if u13.maxLines then
                    return (math.clamp(math.max(u204, u213), u204, u677))
                end

                return getMultiLineTextHeight(FontSize, u278, LineHeight)
            end,
            v36
        )
        local v37 = React.useMemo
        local v38 = {container.minHeight, u151, FontSize, LineHeight}
        local u738 = v37(
            function()
                -- Line: 728
                -- upvalues: getMultiLineTextHeight (upval), FontSize (val), LineHeight (val), container (val)
                -- upvalues: u151 (val)
                local v1 = getMultiLineTextHeight(FontSize, 1, LineHeight)
                return UDim.new(0, (math.ceil((v1 + math.round((math.round((container.minHeight - u151 - v1) * 2)) / 2) + u151) / 2)))
            end,
            v38
        )
        v36 = React.useMemo
        local v39 = {u13.maxLines, u738, container.minHeight, u13.radius}
        local u747 = v36(
            function() -- Line: 737; upvalues: u13 (val), u738 (val), Radius (upval), container (val)
                if u13.maxLines then
                    return u738
                end

                if u13.radius == Radius.Circle then
                    return UDim.new(0, (math.ceil(container.minHeight / 2)))
                end

                return nil
            end,
            v39
        )
        v38 = React.useMemo
        local v40 = {u15, container.radius, u747}
        v38 = v38(
            function() -- Line: 747; upvalues: u747 (val), container (val), u15 (val)
                return {
                    radius = if not u747 then UDim.new(0, container.radius) else u747,
                    offset = u15.Stroke.Thick,
                    borderWidth = u15.Stroke.Thick,
                }
            end,
            v40
        )
        v39 = React.useMemo
        local v41 = {container.minHeight, u151, v9, FontSize, u710, LineHeight}
        local u781, u782 = v39(
            function()
                -- Line: 756
                -- upvalues: container (val), u151 (val), getMultiLineTextHeight (upval), FontSize (val)
                -- upvalues: LineHeight (val), u710 (val)
                local v1 = math.round((container.minHeight - u151 - (getMultiLineTextHeight(FontSize, 1, LineHeight))) * 2)
                    / 2
                local v2 = UDim.new(0, (math.floor(v1 / 2)))
                local v3 = UDim.new(0, (math.ceil(v1 / 2)))
                local v4 = u710 + math.round(v1) + u151

                return {
                    top = v2,
                    bottom = v3,
                    left = UDim.new(0, 0),
                    right = UDim.new(0, 0),
                }, v4
            end,
            v41
        )
        v41 = u781.bottom.Offset + u781.top.Offset
        local v42 = if not (u13.textPaddingOnParent == true) then u781 else nil
        local v43 = if not v3 then u710 + v41 else u710
        local v44 = u285

        if v44 then
            v44 = false

            if u13.maxLines ~= nil then
                v44 = not u137
            end
        end

        local v45 = if not v3 then u213 + v41 else u213
        local v46 = if not v44 then v43 else math.max(v43, v45)
        local v47 = if not v3 then v46 else v46 + v41
        local v48 = UDim2.new(1, 0, 0, v46)
        local v49 = UDim2.new(1, 0, 0, v43)
        local v50 = React.useEffect
        local v51 = {u278, u782, u13.maxLines}

        v50(
            function() -- Line: 804; upvalues: u13 (val), chatTextAreaDebug (upval), u278 (val), u782 (val)
                if u13.maxLines then
                    chatTextAreaDebug.log("layout", (("lineCount=%* borderFrameHeight=%*"):format(u278, u782)))
                end

                return function() -- Line: 808
                end
            end,
            v51
        )

        v50 = React.useMemo
        v51 = {u285, u13.maxLines}
        v50 = v50(
            function() -- Line: 811; upvalues: u285 (val), u13 (val)
                if u285 then
                    return {
                        FillDirection = Enum.FillDirection.Vertical,
                        ItemLineAlignment = if u13.maxLines == nil then
                            Enum.ItemLineAlignment.Center
                        else
                            Enum.ItemLineAlignment.Start,
                    }
                end

                return nil
            end,
            v51
        )
        local v52 = {u285}
        local v53 = React.useMemo(
            function() -- Line: 822; upvalues: u285 (val)
                if u285 then
                    return {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                    }
                end

                return nil
            end,
            v52
        )
        local v54 = {u781}
        v51 = React.useCallback(
            function(a1)
                -- Line: 833
                -- upvalues: u31 (val), u27 (val), truncateTextToCursor (upval), u781 (val)
                -- types: a1: userdata
                local current = u31.current
                local current_2 = u27.current

                if current ~= nil and current_2 ~= nil then
                    local v1 = a1.TextSize * a1.LineHeight
                    local Y = current.CanvasPosition.Y
                    current_2.Text = truncateTextToCursor(a1)
                    local Y_2 = current_2.TextBounds.Y
                    local v2 = Y - u781.top.Offset + u781.bottom.Offset
                    local v3 = Y + current.AbsoluteSize.Y - u781.top.Offset
                        - u781.bottom.Offset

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
            v54
        )
        v52 = React.useCallback(
            function(a1) -- Line: 866; upvalues: u31 (val), u49 (val); types: a1: userdata?
                if a1 == nil then
                    return
                end

                u31.current = a1
                a1.ClipsDescendants = true
                a1.CanvasPosition = u49.current
            end,
            {}
        )
        v54 = React.useCallback(
            function(a1) -- Line: 876; upvalues: u35 (val); types: a1: userdata?
                if a1 then
                    a1.Text = u35.current
                    u35.current = ""

                    task.delay(
                        0,
                        function() -- Line: 880; upvalues: a1 (val)
                            if a1.Parent ~= nil then
                                a1:CaptureFocus()
                            end
                        end
                    )
                end
            end,
            {}
        )
        local v55 = React.useCallback(
            function(a1) -- Line: 888; upvalues: u49 (val); types: a1: userdata
                u49.current = a1.CanvasPosition
            end,
            {}
        )
        local v56 = React.useMemo
        local v57 = {
            u642,
            u648,
            u660,
            u66,
            isDisabled,
            u13.onDragStarted,
            u13.onDrag,
            u13.onDragEnded,
        }
        v56 = v56(
            function()
                -- Line: 893
                -- upvalues: u13 (val), React (upval), u642 (val), u648 (val), u660 (val), u66 (val), isDisabled (val)
                if not u13.onDragStarted and not u13.onDrag and not u13.onDragEnded then
                    return nil
                end

                return React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                        [React.Event.DragStart] = u642,
                        [React.Event.DragContinue] = u648,
                        [React.Event.DragEnd] = u660,
                        ["Enabled"] = not u66 and not isDisabled,
                    }
                )
            end,
            v57
        )
        local v58 = useBindable(u13.horizontalPadding and u13.horizontalPadding.left or UDim.new(0, 0))
        v57 = useBindable(u13.horizontalPadding and u13.horizontalPadding.right or UDim.new(0, 0))
        local v59 = React.useMemo
        local v60 = {u13.hasClearButton, container.minHeight, u15.Stroke.Standard}
        v59 = v59(
            function() -- Line: 924; upvalues: u13 (val), container (val), u15 (val)
                if u13.hasClearButton then
                    return (UDim2.fromOffset(0, (container.minHeight - u15.Stroke.Standard) / 2))
                end

                return nil
            end,
            v60
        )
        local v61 = ReactUtils.useComposedRef(u23, v54)
        v60 = React.createElement
        local v62 = {Size = UDim2.new(1, 0, 0, u782)}
        local v63 = {}
        local v64 = u13.Selectable and not isDisabled
        v63.Selectable = v64
        v63.NextSelectionUp = u13.NextSelectionUp
        v63.NextSelectionDown = u13.NextSelectionDown
        v63.NextSelectionLeft = u13.NextSelectionLeft
        v63.NextSelectionRight = u13.NextSelectionRight
        v62.selection = v63
        v62.cursor = v38

        if not Default or not container.strokeThickness then
            v63 = nil
        else
            v63 = {Color = Default.Color3}
            v64 = if not isDisabled then
                Default.Transparency
            else
                blendTransparencies(Default.Transparency, Constants.DISABLED_TRANSPARENCY)
            v63.Transparency = v64
            v63.Thickness = container.strokeThickness
            v63.BorderStrokePosition = if u66 then
                Enum.BorderStrokePosition.Center
            else
                if not v5 then
                    Enum.BorderStrokePosition.Inner
                else
                    Enum.BorderStrokePosition.Center
        end

        v62.stroke = v63
        v62.cornerRadius = u747
        v63 = {}
        v63.left = v58:map(function(a1) -- Line: 961; upvalues: Standard (val)
            return UDim.new(0, Standard) + a1
        end)
        v64 = if u13.trailingElement ~= nil then
            v57:map(function(a1) -- Line: 967; upvalues: Standard (val)
                return UDim.new(0, Standard) + a1
            end)
        else
            if not u13.hasClearButton then
                v57:map(function(a1) -- Line: 967; upvalues: Standard (val)
                    return UDim.new(0, Standard) + a1
                end)
            else
                UDim.new(0, Standard)
        v63.right = v64
        v63.top = UDim.new(0, Standard)
        v63.bottom = UDim.new(0, Standard)
        v62.padding = v63
        v62.onActivated = if isDisabled then nil else u349
        v62.onStateChanged = v29
        v62.isDisabled = isDisabled_2
        v62.backgroundStyle = if not container.bgStyle then
            nil
        else
            getDisabledStyle(
                {
                    Color3 = container.bgStyle.Color3,
                    Transparency = if not u13.backgroundGradient then container.bgStyle.Transparency else 0,
                },
                isDisabled_2
            )
        v62.stateLayer = {affordance = StateLayerAffordance.None}
        v62.layout = if Small == nil then
            nil
        else
            {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, Small),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        v62.tag = tag_2
        v62.testId = ("%*--outer-container"):format(u13.testId)
        local v65 = withCommonProps(u13, v62)
        local v66 = {DragDetector = v56, Background = u13.backgroundGradient}
        v66.Leading = if not u13.leadingElement then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col align-y-bottom self-stretch size-0-full auto-x",
                    GroupTransparency = if not isDisabled_2 then nil else Constants.DISABLED_TRANSPARENCY,
                    testId = ("%*--leading"):format(u13.testId),
                },
                u13.leadingElement
            )
        v62 = React.createElement
        v64 = {
            LayoutOrder = 2,
            tag = "fill size-full clip",
            selection = {Selectable = false},
            scroll = v53,
            layout = v50,
        }
        v64.onCanvasPositionChanged = if not u285 then nil else v55
        v64.scrollingFrameRef = if not u285 then nil else v52
        local v67 = {}
        local v68 = React.createElement
        local v69 = {Size = if not v44 then nil else UDim2.new(1, 0, 0, v47)}
        v69.tag = {["fill size-full"] = not v44}
        v69.padding = if not v3 then nil else u781
        v69.selection = {Selectable = false}
        v69.onActivated = if isDisabled then nil else u349
        v69.stateLayer = {affordance = StateLayerAffordance.None}
        local v70 = {}

        if u137 then
            v1 = nil
        else
            local v71
            v1 = React.createElement
            v2 = {
                text = text,
                placeholder = u13.placeholder,
                textInputType = u13.textInputType,
                fontStyle = fontStyle,
                textStyle = v11,
                isMultiLine = u285,
                isDisabled = isDisabled,
                ref = u19,
            }
            v2.tag = ("%* data-testid=%*--textbox"):format(v7 or "", u13.testId)
            v2.Size = if not u285 then nil else v48
            v2.automaticSize = if u13.maxLines then
                nil
            else
                if not u220 then
                    mapBindable(
                        u13.text,
                        function(a1) -- Line: 1044; upvalues: u285 (val), u137 (val)
                            if u285 and not u137 and a1 ~= "" then
                                return Enum.AutomaticSize.Y
                            end

                            return nil
                        end
                    )
                else
                    if not u285 then
                        nil
                    else
                        if u137 then nil else if v13 == "" then nil else Enum.AutomaticSize.Y
            v2.padding = v42
            v2.onFocusGained = v28
            v2.onFocusLost = if not u285 then v27 else if not u141 then v27 else nil
            v2.onTextChanged = v22
            v2.onCursorPositionChanged = if not u285 then nil else v51
            v2.onInputChanged = v21
            v2.onInputEnded = v30
            v2.manualFocusRelease = if not u141 then nil else u13.manualFocusRelease
            v2.shouldEmitReturnEvents = if not u141 then
                nil
            else
                if u13.manualFocusRelease ~= true then
                    nil
                else
                    if u13.alwaysMultiLine ~= true then nil else true
            local v72 = {DragDetector = v56}

            if not u285 then
                v71 = nil
            else
                v71 = React.createElement
                local v73 = {isBoundsChecker = true, fontStyle = fontStyle, textStyle = v11}
                local v74 = if not v3 then UDim2.new(1, 0, 1, v41) else UDim2.fromScale(1, 1)
                v73.Size = v74
                v73.ref = u27
                v71 = v71(u149, v73)
            end

            v72.BoundsChecker = v71
            v1 = v1(u149, v2, v72)
        end

        v70.TextBox = v1

        if not u285 or not u137 then
            v1 = nil
        else
            v1 = React.createElement
            v2 = {
                text = text,
                placeholder = u13.placeholder,
                textInputType = u13.textInputType,
                fontStyle = fontStyle,
                textStyle = v11,
                isMultiLine = u285,
                isDisabled = isDisabled,
                padding = v42,
                ref = v61,
            }
            v2.tag = ("%* data-testid=%*--mobile-textbox"):format(v7 or "", u13.testId)
            v2.Size = v49
            v2.onFocusLost = if not u285 then nil else if not u141 then nil else v27
            v2.onTextChanged = v22
            v2.onCursorPositionChanged = if not u285 then nil else v51
            v2.onInputEnded = v30
            v2.manualFocusRelease = if not u141 then nil else u13.manualFocusRelease
            v2.shouldEmitReturnEvents = if not u141 then
                nil
            else
                if u13.manualFocusRelease ~= true then
                    nil
                else
                    if u13.alwaysMultiLine ~= true then nil else true
            v1 = v1(u149, v2)
        end

        v70.MobileTextBox = v1
        v67.TextContent = v68(View, v69, v70)
        v66.TextBoxWrapper = v62(if not u285 then View else ScrollView, v64, v67)
        v66.Clear = if not u13.hasClearButton then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    isDisabled = isDisabled,
                    GroupTransparency = if not isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
                    Visible = mapBindable(
                        u13.text,
                        function(a1) -- Line: 1117
                            return a1 ~= ""
                        end
                    ),
                    tag = v6.clearButton.tag,
                },
                {
                    ClearButton = React.createElement(
                        View,
                        {
                            tag = "anchor-center-left auto-xy",
                            onActivated = v19,
                            padding = UDim.new(0, v6.clearButton.padding),
                            Position = v59,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            testId = ("%*--clear-button"):format(u13.testId),
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {name = v6.clearButton.icon}
                            ),
                        }
                    ),
                }
            )
        v66.Trailing = if not u13.trailingElement then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 4,
                    GroupTransparency = if not isDisabled_2 then nil else Constants.DISABLED_TRANSPARENCY,
                    tag = {
                        ["col align-y-bottom self-stretch size-0-full auto-x"] = u13.trailingAlignBottom == true,
                        ["row align-y-center size-0-full auto-x"] = u13.trailingAlignBottom ~= true,
                    },
                    testId = ("%*--trailing"):format(u13.testId),
                },
                u13.trailingElement
            )

        return v60(View, v65, v66)
    end)
)