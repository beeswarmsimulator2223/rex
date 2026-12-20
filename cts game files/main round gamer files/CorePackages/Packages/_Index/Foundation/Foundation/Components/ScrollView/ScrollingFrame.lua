-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ScrollView.ScrollingFrame
-- Decompile time: 5.20 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

require(Foundation.Components.Types)

local withDefaults = require(Foundation.Utility.withDefaults)
local withGuiObjectProps = require(Foundation.Utility.withGuiObjectProps)
local useCursor = require(Foundation.Providers.Cursor.useCursor)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Visibility = require(Foundation.Enums.Visibility)
local ControlState = require(Foundation.Enums.ControlState)
local u47 = {frequency = 2}
local u48 = {scrollBarVisibility = "Auto"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 52
        -- upvalues: withDefaults (val), u48 (val), withGuiObjectProps (val), useTokens (val), useStyleTags (val)
        -- upvalues: React (val), Visibility (val), useCursor (val), ReactOtter (val), u47 (val), ControlState (val)
        -- types: a1: table
        local u5 = withDefaults(a1, u48)
        local v1 = withGuiObjectProps(
            {selection = u5.selection},
            {}
        )
        local u12 = useTokens()
        local v2 = useStyleTags(a1.tag)
        local Shift_400 = u12.Color.Shift.Shift_400
        local useMemo = React.useMemo
        local v3 = {u5.scrollBarVisibility}
        local v4 = useMemo(
            function() -- Line: 59; upvalues: u5 (val), Visibility (upval), u12 (val)
                if u5.scrollBarVisibility == Visibility.None then
                    return 0
                end

                return u12.Size.Size_150
            end,
            v3
        )
        local v5 = useCursor()
        local u30 = React.useRef(nil)
        local v6, u35 = ReactOtter.useAnimatedBinding(1)
        local v7 = {Shift_400}
        local u41 = React.useCallback(
            function(a1, a2)
                -- Line: 70
                -- upvalues: u30 (val), u35 (val), ReactOtter (upval), Shift_400 (val), u47 (upval)
                -- types: a1: boolean, a2: number?
                if u30.current then
                    task.cancel(u30.current)
                end

                if a1 then
                    u35(ReactOtter.spring(Shift_400.Transparency, u47))
                end

                if a2 ~= nil then
                    u30.current = task.delay(
                        a2,
                        function() -- Line: 80; upvalues: u35 (upval), ReactOtter (upval), u47 (upval)
                            u35(ReactOtter.spring(1, u47))
                        end
                    )
                end
            end,
            v7
        )
        local useEffect = React.useEffect
        local v8 = {u5.scrollBarVisibility, u5.controlState}

        useEffect(
            function() -- Line: 87; upvalues: u5 (val), u41 (val), ControlState (upval)
                if u5.scrollBarVisibility == "None" then
                    u41(false, 0)
                    return
                end

                if u5.scrollBarVisibility == "Always" then
                    u41(true)
                    return
                end

                local v1 = true

                if u5.controlState ~= ControlState.Hover then
                    v1 = true

                    if u5.controlState ~= ControlState.Selected then
                        v1 = u5.controlState == ControlState.Pressed
                    end
                end

                u41(v1, if u5.controlState ~= ControlState.Default then nil else 0)
            end,
            v8
        )

        local createElement = React.createElement
        v8 = {
            AutomaticCanvasSize = u5.AutomaticCanvasSize,
            CanvasSize = u5.CanvasSize,
            ClipsDescendants = u5.ClipsDescendants,
            ScrollingDirection = u5.ScrollingDirection,
            ScrollingEnabled = u5.ScrollingEnabled,
            ScrollBarImageColor3 = Shift_400.Color3,
            ScrollBarImageTransparency = v6,
            ScrollBarThickness = v4,
            VerticalScrollBarInset = u5.VerticalScrollBarInset,
            HorizontalScrollBarInset = u5.HorizontalScrollBarInset,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = u5.AutomaticSize,
            Size = UDim2.fromScale(1, 1),
            Selectable = v1.Selectable,
            NextSelectionUp = v1.NextSelectionUp,
            NextSelectionDown = v1.NextSelectionDown,
            NextSelectionLeft = v1.NextSelectionLeft,
            NextSelectionRight = v1.NextSelectionRight,
            SelectionImageObject = v1.SelectionImageObject or v5,
            SelectionOrder = v1.SelectionOrder,
        }
        local CanvasPosition = React.Change.CanvasPosition
        v8[CanvasPosition] = if u5.scrollBarVisibility ~= "Auto" then
            u5.onCanvasPositionChanged
        else
            function(a1) -- Line: 134; upvalues: u41 (val), u5 (val)
                u41(true, 3)

                if u5.onCanvasPositionChanged then
                    u5.onCanvasPositionChanged(a1)
                end
            end
        v8[React.Change.AbsoluteCanvasSize] = u5.onAbsoluteCanvasSizeChanged
        v8[React.Change.AbsoluteWindowSize] = u5.onAbsoluteWindowSizeChanged
        v8.ref = a2
        v8[React.Tag] = v2

        return createElement("ScrollingFrame", v8, u5.children)
    end)
)