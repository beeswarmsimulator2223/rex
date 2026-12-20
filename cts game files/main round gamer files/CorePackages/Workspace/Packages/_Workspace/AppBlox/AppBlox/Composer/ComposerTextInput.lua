-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.ComposerTextInput
-- Decompile time: 101.72 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local Parent_2 = (script:FindFirstAncestor("AppBlox")).Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SharedFlags = require(Parent_2.SharedFlags)
local FFlagAppBloxComposerLatestReturnHandler = SharedFlags.FFlagAppBloxComposerLatestReturnHandler
local FFlagComposerHeader = SharedFlags.FFlagComposerHeader
local u32 = game:DefineFastFlag("ComposerMultiLineCaretFix", false)
local u38 = game:DefineFastFlag("ComposerDraftTextBindingSync", false)
local Components = Foundation.Components
local Divider = require(Components.Divider)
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
local composerDebug = require(script.Parent.composerDebug)
local measureTextLineCount = require(script.Parent.measureTextLineCount)
local useComposerFocusLock = require(script.Parent.useComposerFocusLock)
local useComposerKeyboardConnections = require(script.Parent.useComposerKeyboardConnections)
local enterReturnNewline = require(script.Parent.enterReturnNewline)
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
local u173 = {
    numLines = 1,
    testId = "--foundation-internal-text-input",
    Selectable = true,
    size = InputSize.Large,
    variant = InputVariant.Standard,
}
local u180 = React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 158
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
        v2[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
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
        -- Line: 208
        -- upvalues: withDefaults (val), u173 (val), useTokens (val), FFlagComposerHeader (val), React (val)
        -- upvalues: getBindableValue (val), useTextInputVariants (val), InputVariant (val), useStyleTags (val)
        -- upvalues: usePreferredInput (val), useComposerFocusLock (val), getDisabledStyle (val)
        -- upvalues: getMultiLineTextHeight (val), composerDebug (val), measureTextLineCount (val)
        -- upvalues: normalizeFontFace (val), u32 (val), InputFocusBehavior (val)
        -- upvalues: FFlagAppBloxComposerLatestReturnHandler (val), u38 (val), enterReturnNewline (val)
        -- upvalues: useComposerKeyboardConnections (val), ControlState (val), Radius (val), truncateTextToCursor (val)
        -- upvalues: useBindable (val), ReactUtils (val), View (val), withCommonProps (val), blendTransparencies (val)
        -- upvalues: Constants (val), StateLayerAffordance (val), Divider (val), ScrollView (val), u180 (val)
        -- upvalues: mapBindable (val), Icon (val)
        local Small, u922, u923, v1, v2, v3, v4
        local v5 = a1

        if a1.Selectable == nil then
            v5 = table.clone(a1)
            v5.Selectable = true
        end

        local u13 = withDefaults(v5, u173)
        local u15 = useTokens()
        local u18 = u13.footerElement ~= nil
        local v6 = FFlagComposerHeader and u13.headerElement ~= nil
        local u27 = React.useRef(nil)
        local u31 = React.useRef(nil)
        local u35 = React.useRef(nil)
        local u39 = React.useRef(nil)
        local u43 = React.useRef("")
        local u50 = React.useRef(getBindableValue(u13.text))
        local u54 = React.useRef(nil)
        local u58 = React.useRef(Vector2.zero)
        local u62 = React.useRef(false)
        local u66 = React.useRef(0)
        local v7, u71 = React.useState(false)
        local u75, u76 = React.useState(false)
        local v8 = useTextInputVariants(u15, u13.size, u13.variant, u13.radius, u75, u13.hasError)
        local container = v8.container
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
        local Default = if not u75 then
            container.strokeStyle
        else
            if u13.variant ~= InputVariant.Standard then
                container.strokeStyle
            else
                if u13.hasError then container.strokeStyle else u15.Color.Stroke.Default
        local v9 = useStyleTags(v8.textBox.tag)
        local isDisabled = u13.isDisabled
        local u142 = React.useRef(isDisabled)
        u142.current = isDisabled
        local isDisabled_2 = u13.isDisabled

        if isDisabled_2 then
            isDisabled_2 = false

            if u13.trailingElement == nil then
                isDisabled_2 = not u18 and not v6
            end
        end

        local v10 = usePreferredInput()
        local u166, u167 = React.useState(false)
        local u170 = v10 == Enum.PreferredInput.Touch
        local v11 = {isDisabled}

        React.useEffect(
            function() -- Line: 261; upvalues: isDisabled (val), u167 (val), u76 (val)
                if isDisabled then
                    u167(false)
                    u76(false)
                end

                return function() -- Line: 266
                end
            end,
            v11
        )

        local Standard = u15.Stroke.Standard
        local u196 = math.ceil(Standard) * 2
        local v12 = math.ceil(u15.Stroke.Thick) * 2
        local v13 = {u27, u31}

        useComposerFocusLock(isDisabled == true, v13)

        local v14 = getDisabledStyle(u15.Color.Content.Emphasis, isDisabled)
        local fontStyle = v8.textBox.fontStyle
        local FontSize = fontStyle.FontSize
        local LineHeight = fontStyle.LineHeight
        local u247 = getMultiLineTextHeight(FontSize, 1, LineHeight)
        local v15, u252 = React.useState(1)
        local u256, u257 = React.useState(u247)
        local u263 = u13.maxLines ~= nil
        local v16, u269 = React.useState(function() -- Line: 285; upvalues: getBindableValue (upval), u13 (val)
            return getBindableValue(u13.text)
        end)
        local useEffect_2 = React.useEffect
        local v17 = {u13.composerDebug}

        useEffect_2(
            function() -- Line: 289; upvalues: composerDebug (upval), u13 (val)
                composerDebug.setEnabled(u13.composerDebug == true)
                return function() -- Line: 291
                end
            end,
            v17
        )

        local u282 = React.useCallback(
            function() -- Line: 294; upvalues: u27 (val), u31 (val)
                local current = u27.current or u31.current

                if current and 0 < current.AbsoluteSize.X then
                    return current.AbsoluteSize.X
                end

                return 0
            end,
            {}
        )
        local useCallback_2 = React.useCallback
        local v18 = {FontSize, LineHeight, fontStyle.Font, u13.maxLines, u282, u247}
        local u298 = useCallback_2(
            function(a1)
                -- Line: 303
                -- upvalues: measureTextLineCount (upval), u13 (val), u247 (val), u282 (val), normalizeFontFace (upval)
                -- upvalues: fontStyle (val), FontSize (val), u32 (upval), u257 (val), getMultiLineTextHeight (upval)
                -- upvalues: LineHeight (val)
                -- types: a1: string
                local v1 = measureTextLineCount({
                    text = a1,
                    maxLines = u13.maxLines,
                    singleLineHeight = u247,
                    layoutWidth = u282(),
                    font = normalizeFontFace(fontStyle.Font),
                    fontSize = FontSize,
                })

                if not u32 then
                    u257((math.max(if not v1.boundsY or not (0 < v1.boundsY) then u247 else math.ceil(v1.boundsY), v1.lineCount * u247)))
                else
                    u257(getMultiLineTextHeight(FontSize, v1.unclampedLineCount, LineHeight))
                end

                return v1.lineCount
            end,
            v18
        )
        local text = if not u263 then getBindableValue(u13.text) else u13.text
        v18 = math.max(1, (math.floor(u13.minLines or 1)))

        if u13.maxLines then
            v18 = math.min(v18, u13.maxLines)
        end

        local u331 = if not u13.maxLines then
            math.max(v18, u13.numLines)
        else
            math.max(v18, v15)
        local u338 = if not u13.alwaysMultiLine then u331 > 1 else true
        local v19 = React.useEffect
        local v20 = {u13.text, u298, u263}

        v19(
            function()
                -- Line: 346
                -- upvalues: u263 (val), getBindableValue (upval), u13 (val), u50 (val), composerDebug (upval)
                -- upvalues: u269 (val), u252 (val), u298 (val)
                if not u263 then
                    return function() -- Line: 348
                    end
                end

                local u5 = getBindableValue(u13.text)

                if u5 ~= u50.current then
                    composerDebug.log("syncFromParent", (("len=%*"):format(utf8.len(u5) or #u5)))

                    u50.current = u5
                    u269(u5)
                    u252(u298(u5))

                    task.defer(function() -- Line: 356; upvalues: u252 (upval), u298 (upval), u5 (val)
                        u252(u298(u5))
                    end)
                end

                return function() -- Line: 360
                end
            end,
            v20
        )

        local u399 = React.useCallback(
            function(a1) -- Line: 363; upvalues: u27 (val), u31 (val)
                if u27.current then
                    u27.current.SelectionStart = a1
                end

                if u31.current then
                    u31.current.SelectionStart = a1
                end
            end,
            {}
        )
        local u404 = React.useCallback(
            function(a1) -- Line: 372; upvalues: u27 (val), u31 (val)
                if u27.current then
                    u27.current.CursorPosition = a1
                end

                if u31.current then
                    u31.current.CursorPosition = a1
                end
            end,
            {}
        )
        local v21 = {u399, u404}
        local u411 = React.useCallback(
            function() -- Line: 381; upvalues: u27 (val), u31 (val), u399 (val), u404 (val)
                local current = u27.current or u31.current

                if current ~= nil and current.Parent ~= nil then
                    local v1 = utf8.len(current.Text)

                    if v1 then
                        u399(0)
                        u404(v1 + 1)
                    end
                end
            end,
            v21
        )
        local v22 = React.useCallback
        local v23 = {u411, u13.focusBehavior, u338, u170, u166}
        local u447 = v22(
            function()
                -- Line: 395
                -- upvalues: u338 (val), u170 (val), u166 (val), u27 (val), u43 (val), u167 (val), u31 (val), u13 (val)
                -- upvalues: InputFocusBehavior (upval), u411 (val)
                if u338 and u170 and not u166 then
                    if u27.current and u27.current.Parent then
                        u43.current = u27.current.Text
                    end

                    u167(true)

                    return
                end

                local current = u27.current or u31.current

                if current == nil then
                    return
                end

                current:CaptureFocus()

                if u13.focusBehavior == InputFocusBehavior.Highlight then
                    task.spawn(u411)
                end
            end,
            v23
        )
        local u458 = React.useCallback(
            function() -- Line: 424; upvalues: u27 (val), u31 (val), u167 (val), u76 (val)
                if u27.current then
                    u27.current:ReleaseFocus()
                end

                if u31.current then
                    u31.current:ReleaseFocus()
                end

                u167(false)
                u76(false)
            end,
            {}
        )
        local u463 = React.useCallback(
            function() -- Line: 435; upvalues: u27 (val), u31 (val)
                local current = u27.current or u31.current

                if current then
                    return (current:IsFocused())
                end

                return nil
            end,
            {}
        )
        local u468 = React.useCallback(
            function() -- Line: 443; upvalues: u27 (val), u31 (val)
                local current = u27.current or u31.current

                if current then
                    return current.SelectionStart
                end

                return nil
            end,
            {}
        )
        local u473 = React.useCallback(
            function() -- Line: 451; upvalues: u27 (val), u31 (val)
                local current = u27.current or u31.current

                if current then
                    return current.CursorPosition
                end

                return nil
            end,
            {}
        )
        local v24 = React.useCallback(
            function() -- Line: 459; upvalues: u27 (val), u31 (val)
                local current = u27.current or u31.current

                if current then
                    current.Text = ""
                end
            end,
            {}
        )
        local v25 = {u473, u463, u468, u447, u458, u404, u399}

        React.useImperativeHandle(
            a2,
            function()
                -- Line: 468
                -- upvalues: u463 (val), u447 (val), u458 (val), u71 (val), u468 (val), u473 (val), u404 (val)
                -- upvalues: u399 (val)
                return {
                    getIsFocused = u463,
                    focus = u447,
                    releaseFocus = u458,
                    setHover = u71,
                    getSelectionStart = u468,
                    getCursorPosition = u473,
                    setCursorPosition = u404,
                    setSelectionStart = u399,
                }
            end,
            v25
        )

        local v26 = if not FFlagAppBloxComposerLatestReturnHandler then
            {u13.onChanged, u338, u13.maxLines, u298, u263}
        else
            {
                u13.onChanged,
                u13.onReturnPressed,
                u170,
                u338,
                u13.maxLines,
                u298,
                u263,
            }
        local v27 = React.useCallback(
            function(a1)
                -- Line: 502
                -- upvalues: u43 (val), u142 (val), u38 (upval), u263 (val), u50 (val), u269 (val), u252 (val)
                -- upvalues: u298 (val), u62 (val), FFlagAppBloxComposerLatestReturnHandler (upval), u13 (val)
                -- upvalues: u170 (val), enterReturnNewline (upval), composerDebug (upval), u338 (val), u35 (val)
                -- types: a1: userdata?
                if a1 ~= nil and a1.Parent ~= nil and u43.current == "" then
                    if u142.current then
                        local Text_2 = a1.Text

                        if u38 and u263 and Text_2 ~= "" and Text_2 ~= u50.current then
                            u50.current = Text_2
                            u269(Text_2)
                            u252(u298(Text_2))
                        end

                        return
                    end

                    local Text = a1.Text

                    if u62.current and Text ~= "" then
                        return
                    end

                    if FFlagAppBloxComposerLatestReturnHandler
                        and u13.onReturnPressed ~= nil
                        and not u170
                        and enterReturnNewline.isPlainReturnHeld() then
                        local current = u50.current
                        local v1 = if typeof(current) ~= "string" then
                            nil
                        else
                            enterReturnNewline.findInsertedNewline(current, Text, a1.CursorPosition)

                        if v1 ~= nil then
                            composerDebug.log("returnNewline", "source=TextBox.Text plainEnter=true removed=true")

                            a1.Text = current
                            a1.CursorPosition = v1

                            return
                        end
                    end

                    if Text == u50.current then
                        return
                    end

                    u50.current = Text

                    if u338 and u35.current then
                        u35.current.Text = Text
                    end

                    if u263 then
                        u269(Text)
                    end

                    if u13.maxLines then
                        u252(u298(Text))

                        task.defer(function() -- Line: 564; upvalues: u252 (upval), u298 (upval), Text (val)
                            u252(u298(Text))
                        end)
                    end

                    u13.onChanged(Text)
                end
            end,
            v26
        )
        local u591 = React.useRef(false)
        v25 = React.useCallback(
            function(a1, a2) -- Line: 574; upvalues: u591 (val); types: a1: userdata, a2: userdata
                if a2.UserInputType == Enum.UserInputType.MouseMovement then
                    u591.current = false
                end
            end,
            {}
        )
        local v28 = {u399, u404, u411}
        local u607 = React.useCallback(
            function(a1, a2) -- Line: 581; upvalues: u591 (val), u411 (val); types: a1: userdata, a2: userdata
                if not u591.current then
                    return
                end

                u591.current = false

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                u411()
            end,
            v28
        )
        local v29 = React.useCallback
        local v30 = {u13.maxLines, u298, u13.onChanged, u263}
        local u616 = v29(
            function(a1)
                -- Line: 600
                -- upvalues: u50 (val), u263 (val), u269 (val), u13 (val), u252 (val), u298 (val)
                -- types: a1: string
                u50.current = a1

                if u263 then
                    u269(a1)
                end

                if u13.maxLines then
                    u252(u298(a1))
                end

                u13.onChanged(a1)
            end,
            v30
        )
        local u619 = false

        if u13.onReturnPressed ~= nil then
            u619 = not u170
        end

        v30 = React.useCallback
        local v31 = {u13.onReturnPressed}
        local u642 = v30(
            function(a1, a2)
                -- Line: 613
                -- upvalues: u13 (val), u66 (val), composerDebug (upval), u62 (val)
                -- types: a1: userdata, a2: string
                if u13.onReturnPressed == nil then
                    return
                end

                local v1 = os.clock()

                if v1 - u66.current < 0.15 then
                    composerDebug.log("returnSubmit", (("source=%* skipped=debounced"):format(a2)))
                    return
                end

                composerDebug.log("returnSubmit", (("source=%*"):format(a2)))

                u66.current = v1
                u62.current = true

                u13.onReturnPressed()

                task.delay(
                    0.15,
                    function() -- Line: 629; upvalues: u62 (upval)
                        u62.current = false
                    end
                )
            end,
            v31
        )
        local v32 = {u642, u616}
        v31 = useComposerKeyboardConnections({
            enabled = if u619 then true else false,
            onReturnPressed = React.useCallback(
                function(a1, a2)
                    -- Line: 634
                    -- upvalues: u27 (val), composerDebug (upval), u616 (val), u642 (val)
                    -- types: a1: boolean, a2: boolean
                    local current = u27.current

                    if current ~= nil and current:IsFocused() == true then
                        if not a2 then
                            u642(current, "UserInputService.InputBegan")
                            return
                        end

                        local Text = current.Text
                        task.defer(function()
                            -- Line: 642
                            -- upvalues: current (val), Text (val), composerDebug (upval), u616 (upval)
                            if current.Parent == nil then
                                return
                            end

                            local Text_2 = current.Text

                            if Text_2 ~= Text then
                                composerDebug.log("returnNewline", "source=UserInputService.InputBegan-shift engineInserted=true")
                                u616(Text_2)
                            end
                        end)
                    end
                end,
                v32
            ),
        })
        local connect = v31.connect
        local disconnect = v31.disconnect
        local v33 = React.useCallback
        local v34 = {u13.onFocus, isDisabled, u13.focusBehavior, u619, connect}
        v33 = v33(
            function()
                -- Line: 668
                -- upvalues: isDisabled (val), u76 (val), u13 (val), u619 (val), connect (val)
                -- upvalues: InputFocusBehavior (upval), u27 (val), u31 (val), u591 (val)
                if isDisabled then
                    return
                end

                u76(true)

                if u13.onFocus then
                    u13.onFocus()
                end

                if u619 then
                    connect()
                end

                local focusBehavior = u13.focusBehavior

                if focusBehavior ~= InputFocusBehavior.Clear then
                    if focusBehavior == InputFocusBehavior.Highlight then
                        u591.current = true
                    end

                    return
                end

                if u27.current then
                    u27.current.Text = ""
                end

                if not u31.current then
                    return
                end

                u31.current.Text = ""
            end,
            v34
        )
        local v35 = {u607}
        local v36 = React.useCallback(
            function(a1, a2) -- Line: 703; upvalues: u607 (val); types: a1: userdata, a2: userdata
                u607(a1, a2)
            end,
            v35
        )
        v34 = React.useCallback
        local v37 = {u338, u13.onFocusLost, u619, u642, disconnect}
        v34 = v34(
            function(a1, a2, a3)
                -- Line: 708
                -- upvalues: composerDebug (upval), u619 (val), disconnect (val), u76 (val), u591 (val), u338 (val)
                -- upvalues: u167 (val), u13 (val), u642 (val)
                -- types: a1: userdata, a2: boolean, a3: userdata
                composerDebug.log("textBox.FocusLost", (("enterPressed=%*"):format(a2)))

                if u619 then
                    disconnect()
                end

                u76(false)

                u591.current = false

                if u338 then
                    u167(false)
                end

                if u13.onFocusLost then
                    u13.onFocusLost(a3)
                end

                if a2 and u619 then
                    u642(a1, "TextBox.FocusLost")
                end
            end,
            v37
        )
        v35 = React.useCallback(
            function(a1) -- Line: 739; upvalues: u71 (val), ControlState (upval)
                u71(a1 == ControlState.Hover)
            end,
            {}
        )
        v37 = React.useCallback
        local v38 = {u13.onDragStarted}
        local u747 = v37(
            function(a1, a2) -- Line: 743; upvalues: u54 (val), u13 (val); types: a1: userdata, a2: userdata
                u54.current = a2

                if u13.onDragStarted then
                    u13.onDragStarted(a1, a2)
                end
            end,
            v38
        )
        local v39 = React.useCallback
        local v40 = {u13.onDrag}
        local u753 = v39(
            function(a1, a2) -- Line: 750; upvalues: u13 (val); types: a1: userdata, a2: userdata
                if u13.onDrag then
                    u13.onDrag(a1, a2)
                end
            end,
            v40
        )
        v38 = React.useCallback
        local v41 = {u13.onDragEnded, u447, u458}
        local u767 = v38(
            function(a1, a2)
                -- Line: 756
                -- upvalues: u54 (val), u447 (val), u458 (val), u76 (val), u13 (val)
                -- types: a1: userdata, a2: userdata
                if u54.current ~= a2 then
                    u458()
                    u76(false)
                else
                    u447()
                end

                u54.current = nil

                if u13.onDragEnded then
                    u13.onDragEnded(a1, a2)
                end
            end,
            v41
        )
        local u788 = if not u13.maxLines then
            nil
        else
            getMultiLineTextHeight(FontSize, u13.maxLines, LineHeight)
        local u801 = getMultiLineTextHeight(FontSize, v18, LineHeight)
        local v42 = React.useMemo
        local v43 = {u13.maxLines, u801, u256, u788, FontSize, u331, LineHeight}
        local u829 = v42(
            function()
                -- Line: 774
                -- upvalues: u13 (val), u801 (val), u256 (val), u788 (val), getMultiLineTextHeight (upval)
                -- upvalues: FontSize (val), u331 (val), LineHeight (val)
                if u13.maxLines then
                    return (math.clamp(math.max(u801, u256), u801, u788))
                end

                return getMultiLineTextHeight(FontSize, u331, LineHeight)
            end,
            v43
        )
        local v44 = React.useMemo
        local v45 = {container.minHeight, u196, FontSize, LineHeight}
        local u861 = v44(
            function()
                -- Line: 796
                -- upvalues: getMultiLineTextHeight (upval), FontSize (val), LineHeight (val), container (val)
                -- upvalues: u196 (val)
                local v1 = getMultiLineTextHeight(FontSize, 1, LineHeight)
                return UDim.new(0, (math.ceil((v1 + math.round((math.round((container.minHeight - u196 - v1) * 2)) / 2) + u196) / 2)))
            end,
            v45
        )
        v43 = React.useMemo
        local v46 = {u13.maxLines, u861, container.minHeight, u13.radius}
        local u870 = v43(
            function() -- Line: 805; upvalues: u13 (val), u861 (val), Radius (upval), container (val)
                if u13.maxLines then
                    return u861
                end

                if u13.radius == Radius.Circle then
                    return UDim.new(0, (math.ceil(container.minHeight / 2)))
                end

                return nil
            end,
            v46
        )
        v45 = React.useMemo
        local v47 = {u15, container.radius, u870}
        v45 = v45(
            function() -- Line: 815; upvalues: u870 (val), container (val), u15 (val)
                return {
                    radius = if not u870 then UDim.new(0, container.radius) else u870,
                    offset = u15.Stroke.Thick,
                    borderWidth = u15.Stroke.Thick,
                }
            end,
            v47
        )
        v46 = React.useMemo
        local v48 = {container.minHeight, u196, v12, FontSize, u829, LineHeight, u18, u15}
        u922, u923, v48 = v46(
            function()
                -- Line: 824
                -- upvalues: container (val), u196 (val), getMultiLineTextHeight (upval), FontSize (val)
                -- upvalues: LineHeight (val), u18 (val), u15 (val), u829 (val)
                local v1
                local v2 = math.round((container.minHeight - u196 - (getMultiLineTextHeight(FontSize, 1, LineHeight))) * 2)
                    / 2
                local v3 = UDim.new(0, (math.floor(v2 / 2)))
                local v4 = UDim.new(0, (math.ceil(v2 / 2)))

                if u18 then
                    v1 = math.min(u15.Size.Size_100, v4.Offset)
                    v3 = v3 + UDim.new(0, v1)
                    v4 = v4 - UDim.new(0, v1)
                end

                v1 = u829 + math.round(v2)
                local v5 = v1 + u196

                return {
                    top = v3,
                    bottom = v4,
                    left = UDim.new(0, 0),
                    right = UDim.new(0, 0),
                }, v5, v1
            end,
            v48
        )
        local v49 = u922.bottom.Offset + u922.top.Offset
        local v50 = u338

        if v50 then
            v50 = false

            if u13.maxLines ~= nil then
                v50 = not u166
            end
        end

        local v51 = u13.textPaddingOnParent == true and v50
        local v52 = v4 and not v51
        local v53 = if not v4 then u922 else nil
        local v54 = if not v4 then u829 + v49 else u829
        local v55 = if not v4 then u256 + v49 else u256
        local v56 = if not v50 then v54 else math.max(v54, v55)
        local v57 = if not v52 then v56 else v56 + v49
        local v58 = UDim2.new(1, 0, 0, v56)
        local v59 = UDim2.new(1, 0, 0, v54)
        local v60 = React.useEffect
        local v61 = {u331, u923, u13.maxLines}

        v60(
            function() -- Line: 884; upvalues: u13 (val), composerDebug (upval), u331 (val), u923 (val)
                if u13.maxLines then
                    composerDebug.log("layout", (("lineCount=%* borderFrameHeight=%*"):format(u331, u923)))
                end

                return function() -- Line: 888
                end
            end,
            v61
        )

        v60 = React.useMemo
        v61 = {u338, u13.maxLines}
        v60 = v60(
            function() -- Line: 891; upvalues: u338 (val), u13 (val)
                if u338 then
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
            v61
        )
        local v62 = {u338}
        local v63 = React.useMemo(
            function() -- Line: 902; upvalues: u338 (val)
                if u338 then
                    return {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                    }
                end

                return nil
            end,
            v62
        )
        local v64 = {u922}
        local u1110 = React.useCallback(
            function(a1)
                -- Line: 913
                -- upvalues: u39 (val), u35 (val), truncateTextToCursor (upval), u922 (val)
                -- types: a1: userdata
                local current = u39.current
                local current_2 = u35.current

                if current ~= nil and current_2 ~= nil then
                    local v1 = a1.TextSize * a1.LineHeight
                    local Y = current.CanvasPosition.Y
                    current_2.Text = truncateTextToCursor(a1)
                    local Y_2 = current_2.TextBounds.Y
                    local v2 = Y - u922.top.Offset + u922.bottom.Offset
                    local v3 = Y + current.AbsoluteSize.Y - u922.top.Offset
                        - u922.bottom.Offset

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
            v64
        )
        v62 = nil

        if u32 then
            v1 = {u1110}
            v62 = React.useCallback(
                function(a1) -- Line: 948; upvalues: u1110 (val); types: a1: userdata
                    if not a1:IsFocused() then
                        return
                    end

                    a1.CursorPosition = a1.CursorPosition
                    u1110(a1)
                end,
                v1
            )
        end

        v64 = React.useCallback(
            function(a1) -- Line: 959; upvalues: u39 (val), u58 (val); types: a1: userdata?
                if a1 == nil then
                    return
                end

                u39.current = a1
                a1.ClipsDescendants = true
                a1.CanvasPosition = u58.current
            end,
            {}
        )
        local v65 = React.useCallback(
            function(a1) -- Line: 969; upvalues: u43 (val); types: a1: userdata?
                if a1 then
                    a1.Text = u43.current
                    u43.current = ""

                    task.delay(
                        0,
                        function() -- Line: 973; upvalues: a1 (val)
                            if a1.Parent ~= nil then
                                a1:CaptureFocus()
                            end
                        end
                    )
                end
            end,
            {}
        )
        v1 = React.useCallback(
            function(a1) -- Line: 981; upvalues: u58 (val); types: a1: userdata
                u58.current = a1.CanvasPosition
            end,
            {}
        )
        local v66 = React.useMemo
        local v67 = {
            u747,
            u753,
            u767,
            u75,
            isDisabled,
            u13.onDragStarted,
            u13.onDrag,
            u13.onDragEnded,
        }
        v66 = v66(
            function()
                -- Line: 986
                -- upvalues: u13 (val), React (upval), u747 (val), u753 (val), u767 (val), u75 (val), isDisabled (val)
                if not u13.onDragStarted and not u13.onDrag and not u13.onDragEnded then
                    return nil
                end

                return React.createElement(
                    "UIDragDetector",
                    {
                        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                        [React.Event.DragStart] = u747,
                        [React.Event.DragContinue] = u753,
                        [React.Event.DragEnd] = u767,
                        ["Enabled"] = not u75 and not isDisabled,
                    }
                )
            end,
            v67
        )
        local v68 = useBindable(u13.horizontalPadding and u13.horizontalPadding.left or UDim.new(0, 0))
        v67 = useBindable(u13.horizontalPadding and u13.horizontalPadding.right or UDim.new(0, 0))
        local v69 = React.useMemo
        local v70 = {u13.hasClearButton, container.minHeight, u15.Stroke.Standard}
        v69 = v69(
            function() -- Line: 1017; upvalues: u13 (val), container (val), u15 (val)
                if u13.hasClearButton then
                    return (UDim2.fromOffset(0, (container.minHeight - u15.Stroke.Standard) / 2))
                end

                return nil
            end,
            v70
        )
        local v71 = ReactUtils.useComposedRef(u31, v65)
        v70 = if Small == nil then
            nil
        else
            {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, Small),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        local v72 = React.createElement
        local v73 = {
            tag = "col",
            Size = UDim2.new(1, 0, 0, u923),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v74 = {}
        local v75 = u13.Selectable and not isDisabled
        v74.Selectable = v75
        v74.NextSelectionUp = u13.NextSelectionUp
        v74.NextSelectionDown = u13.NextSelectionDown
        v74.NextSelectionLeft = u13.NextSelectionLeft
        v74.NextSelectionRight = u13.NextSelectionRight
        v73.selection = v74
        v73.cursor = v45

        if not Default or not container.strokeThickness then
            v74 = nil
        else
            v74 = {Color = Default.Color3}
            v75 = if not isDisabled then
                Default.Transparency
            else
                blendTransparencies(Default.Transparency, Constants.DISABLED_TRANSPARENCY)
            v74.Transparency = v75
            v74.Thickness = container.strokeThickness
            v74.BorderStrokePosition = if u75 then
                Enum.BorderStrokePosition.Center
            else
                if not v7 then
                    Enum.BorderStrokePosition.Inner
                else
                    Enum.BorderStrokePosition.Center
        end

        v73.stroke = v74
        v74 = u870
            or UDim.new(0, if not u13.radius then container.radius else u15.Radius[u13.radius])
        v73.cornerRadius = v74
        v73.padding = {
            left = UDim.new(0, Standard),
            right = UDim.new(0, Standard),
            top = UDim.new(0, Standard),
            bottom = UDim.new(0, Standard),
        }
        v73.onActivated = if isDisabled then nil else u447
        v73.onStateChanged = v35
        v73.isDisabled = isDisabled_2
        v73.backgroundStyle = if not container.bgStyle then
            nil
        else
            getDisabledStyle(
                {
                    Color3 = container.bgStyle.Color3,
                    Transparency = if not u13.backgroundGradient then container.bgStyle.Transparency else 0,
                },
                isDisabled_2
            )
        v73.stateLayer = {affordance = StateLayerAffordance.None}
        v73.layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        v73.testId = ("%*--outer-container"):format(u13.testId)
        local v76 = withCommonProps(u13, v73)
        local v77 = {DragDetector = v66, Background = u13.backgroundGradient}
        v77.Header = if not v6 then
            nil
        else
            React.createElement(
                React.Fragment,
                nil,
                {
                    Content = React.createElement(
                        View,
                        {
                            LayoutOrder = -1,
                            tag = "size-full-0 auto-y",
                            testId = ("%*--header"):format(u13.testId),
                        },
                        u13.headerElement
                    ),
                    Divider = React.createElement(
                        Divider,
                        {LayoutOrder = 0, testId = ("%*--header-divider"):format(u13.testId)}
                    ),
                }
            )
        v73 = React.createElement
        v75 = {LayoutOrder = 1}
        v75.Size = UDim2.new(1, 0, 0, v48)
        v75.layout = v70
        local v78 = {left = v68}
        v78.right = if u13.trailingElement ~= nil then
            v67
        else
            if not u13.hasClearButton then v67 else UDim.new(0, 0)
        v75.padding = v78
        v75.tag = tag_2
        v75.testId = ("%*--input-row"):format(u13.testId)
        v78 = {
            Leading = if not u13.leadingElement then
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
                ),
        }
        local v79 = React.createElement
        local v80 = {
            LayoutOrder = 2,
            tag = "fill size-full clip",
            testId = ("%*--viewport"):format(u13.testId),
        }
        v80.padding = if not v51 then nil else u922
        v80.selection = {Selectable = false}
        v80.scroll = v63
        v80.layout = v60
        v80.onCanvasPositionChanged = if not u338 then nil else v1
        v80.scrollingFrameRef = if not u338 then nil else v64
        local v81 = {}
        local v82 = React.createElement
        local v83 = {Size = if not v50 then nil else UDim2.new(1, 0, 0, v57)}
        v83.tag = {["fill size-full"] = not v50}
        v83.padding = if not v52 then nil else u922
        v83.selection = {Selectable = false}
        v83.onActivated = if isDisabled then nil else u447
        v83.stateLayer = {affordance = StateLayerAffordance.None}
        local v84 = {}

        if u166 then
            v2 = nil
        else
            local v85
            v2 = React.createElement
            v3 = {
                text = text,
                placeholder = u13.placeholder,
                textInputType = u13.textInputType,
                fontStyle = fontStyle,
                textStyle = v14,
                isMultiLine = u338,
                isDisabled = isDisabled,
                ref = u27,
            }
            v3.tag = ("%* data-testid=%*--textbox"):format(v9 or "", u13.testId)
            v3.Size = if not u338 then nil else v58
            v3.automaticSize = if u13.maxLines then
                nil
            else
                if not u263 then
                    mapBindable(
                        u13.text,
                        function(a1) -- Line: 1163; upvalues: u338 (val), u166 (val)
                            if u338 and not u166 and a1 ~= "" then
                                return Enum.AutomaticSize.Y
                            end

                            return nil
                        end
                    )
                else
                    if not u338 then
                        nil
                    else
                        if u166 then nil else if v16 == "" then nil else Enum.AutomaticSize.Y
            v3.padding = v53
            v3.onFocusGained = v33
            v3.onFocusLost = if not u338 then v34 else if not u170 then v34 else nil
            v3.onTextChanged = v27
            v3.onCursorPositionChanged = if not u338 then nil else u1110
            v3.onAbsoluteSizeChanged = if not u32 then nil else if not u338 then nil else v62
            v3.onInputChanged = v25
            v3.onInputEnded = v36
            v3.manualFocusRelease = if not u170 then nil else u13.manualFocusRelease
            v3.shouldEmitReturnEvents = if not u170 then
                nil
            else
                if u13.manualFocusRelease ~= true then
                    nil
                else
                    if u13.alwaysMultiLine ~= true then nil else true
            local v86 = {DragDetector = v66}

            if not u338 then
                v85 = nil
            else
                v85 = React.createElement
                local v87 = {isBoundsChecker = true, fontStyle = fontStyle, textStyle = v14}
                local v88 = if not v4 then UDim2.new(1, 0, 1, v49) else UDim2.fromScale(1, 1)
                v87.Size = v88
                v87.ref = u35
                v85 = v85(u180, v87)
            end

            v86.BoundsChecker = v85
            v2 = v2(u180, v3, v86)
        end

        v84.TextBox = v2
        v84.MobileFocusTarget = if not u338 or not u170 or u166 or isDisabled then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full",
                    ZIndex = 2,
                    onActivated = u447,
                    selection = {Selectable = false},
                    stateLayer = {affordance = StateLayerAffordance.None},
                    testId = ("%*--mobile-focus-target"):format(u13.testId),
                }
            )

        if not u338 or not u166 then
            v2 = nil
        else
            v2 = React.createElement
            v3 = {
                text = text,
                placeholder = u13.placeholder,
                textInputType = u13.textInputType,
                fontStyle = fontStyle,
                textStyle = v14,
                isMultiLine = u338,
                isDisabled = isDisabled,
                padding = v53,
                ref = v71,
            }
            v3.tag = ("%* data-testid=%*--mobile-textbox"):format(v9 or "", u13.testId)
            v3.Size = v59
            v3.onFocusGained = v33
            v3.onFocusLost = if not u338 then nil else if not u170 then nil else v34
            v3.onTextChanged = v27
            v3.onCursorPositionChanged = if not u338 then nil else u1110
            v3.onInputEnded = v36
            v3.manualFocusRelease = if not u170 then nil else u13.manualFocusRelease
            v3.shouldEmitReturnEvents = if not u170 then
                nil
            else
                if u13.manualFocusRelease ~= true then
                    nil
                else
                    if u13.alwaysMultiLine ~= true then nil else true
            v2 = v2(u180, v3)
        end

        v84.MobileTextBox = v2
        v81.TextContent = v82(View, v83, v84)
        v78.TextBoxWrapper = v79(if not u338 then View else ScrollView, v80, v81)
        v78.Clear = if not u13.hasClearButton then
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
                        function(a1) -- Line: 1259
                            return a1 ~= ""
                        end
                    ),
                    tag = v8.clearButton.tag,
                },
                {
                    ClearButton = React.createElement(
                        View,
                        {
                            tag = "anchor-center-left auto-xy",
                            onActivated = v24,
                            padding = UDim.new(0, v8.clearButton.padding),
                            Position = v69,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            testId = ("%*--clear-button"):format(u13.testId),
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {name = v8.clearButton.icon}
                            ),
                        }
                    ),
                }
            )
        v78.Trailing = if not u13.trailingElement then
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
        v77.InputRow = v73(View, v75, v78)
        v77.Footer = if not u18 then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y",
                    testId = ("%*--footer"):format(u13.testId),
                },
                u13.footerElement
            )

        return v72(View, v76, v77)
    end)
)