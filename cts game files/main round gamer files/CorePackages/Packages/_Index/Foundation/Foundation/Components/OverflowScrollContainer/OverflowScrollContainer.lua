-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OverflowScrollContainer.OverflowScrollContainer
-- Decompile time: 7.67 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ControlState = require(Foundation.Enums.ControlState)
local Flags = require(Foundation.Utility.Flags)
local InputSize = require(Foundation.Enums.InputSize)
local Scrim = require(script.Parent.Scrim)
local ScrollView = require(Foundation.Components.ScrollView)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local Visibility = require(Foundation.Enums.Visibility)
local useClippingRect = require(script.Parent.useClippingRect)
local usePreferredInput = require(Foundation.Utility.usePreferredInput)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u74 = {
    scrimBottomInset = 0,
    testId = "--foundation-overflow-scroll-container",
    size = InputSize.Medium,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 48
        -- upvalues: withDefaults (val), u74 (val), useTokens (val), React (val), usePreferredInput (val)
        -- upvalues: useClippingRect (val), ReactOtter (val), Otter (val), ControlState (val), View (val)
        -- upvalues: withCommonProps (val), ScrollView (val), StateLayerAffordance (val), Visibility (val), Flags (val)
        -- upvalues: Scrim (val)
        local u5 = withDefaults(a1, u74)
        local u7 = useTokens()
        local v1, u12 = React.useState(false)
        local v2, u17 = React.useState(false)
        local v3, u22 = React.useState(false)
        local v4, u27 = React.useState(false)
        local v5, u32 = React.useState(false)
        local forceHovered = u5.forceHovered or v3 or v4 or v5
        local v6 = usePreferredInput()
        local v7 = u5.forcePreferredInput or v6
        local u45 = React.useRef(nil)
        local v8, v9 = useClippingRect(u45)
        local v10, u54 = React.useBinding(0)
        local u59 = ReactOtter.useMotor(
            0,
            function(a1) -- Line: 67; upvalues: u45 (val)
                local current = u45.current

                if not current then
                    return
                end

                current.CanvasPosition = Vector2.new(a1, 0)
            end
        )
        local u66 = React.useCallback(
            function(a1) -- Line: 75; upvalues: u54 (val), u17 (val), u12 (val); types: a1: userdata
                u54(a1.AbsoluteWindowSize.Y)

                if a1.AbsoluteWindowSize.X == 0 then
                    return
                end

                u17(0 < a1.CanvasPosition.X)
                u12(a1.AbsoluteWindowSize.X + a1.CanvasPosition.X < a1.AbsoluteCanvasSize.X - 1)
            end,
            {}
        )
        local v11 = {u7}
        local u73 = React.useCallback(
            function(a1) -- Line: 89; upvalues: u45 (val), u59 (val), Otter (upval), u7 (val); types: a1: number
                local current = u45.current

                if not current then
                    return
                end

                local v1 = math.max(current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X, 0)
                local v2 = current.AbsoluteWindowSize.X * 0.8
                local v3 = current.AbsoluteWindowSize.X * 0.19999999999999996
                local v4 = current.CanvasPosition.X + a1 * v2

                if not (a1 > 0) then
                    if a1 < 0 and v4 <= v3 then
                        v4 = 0
                    end
                elseif v1 - v4 <= v3 then
                    v4 = v1
                elseif a1 < 0 and v4 <= v3 then
                    v4 = 0
                end

                v4 = math.clamp(v4, 0, v1)
                u59(
                    Otter.ease(
                        v4,
                        {
                            duration = u7.Time.Time_200,
                            easingStyle = Enum.EasingStyle.Quad,
                            startingValue = current.CanvasPosition.X,
                        }
                    )
                )
            end,
            v11
        )
        local v12 = {u73}
        local v13 = React.useCallback(
            function() -- Line: 114; upvalues: u73 (val)
                u73(-1)
            end,
            v12
        )
        local v14 = {u73}
        v11 = React.useCallback(
            function() -- Line: 118; upvalues: u73 (val)
                u73(1)
            end,
            v14
        )
        v12 = React.useCallback(
            function(a1) -- Line: 122; upvalues: u22 (val), ControlState (upval)
                local v1 = true

                if a1 ~= ControlState.Hover then
                    v1 = a1 == ControlState.Pressed
                end

                u22(v1)
            end,
            {}
        )
        v14 = React.useCallback(
            function(a1) -- Line: 126; upvalues: u27 (val), ControlState (upval)
                local v1 = true

                if a1 ~= ControlState.Hover then
                    v1 = a1 == ControlState.Pressed
                end

                u27(v1)
            end,
            {}
        )
        local v15 = React.useCallback(
            function(a1) -- Line: 130; upvalues: u32 (val), ControlState (upval)
                local v1 = true

                if a1 ~= ControlState.Hover then
                    v1 = a1 == ControlState.Pressed
                end

                u32(v1)
            end,
            {}
        )

        React.useEffect(
            function() -- Line: 134; upvalues: u45 (val), u66 (val)
                if u45.current then
                    u66(u45.current)
                end
            end,
            {}
        )

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {tag = "size-full-0 auto-y", ref = a2}
            ),
            {
                Scroll = React.createElement(
                    ScrollView,
                    {
                        tag = "size-full-0 auto-y",
                        ClipsDescendants = not v9,
                        onStateChanged = v12,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        onCanvasPositionChanged = u66,
                        onAbsoluteCanvasSizeChanged = u66,
                        onAbsoluteWindowSizeChanged = u66,
                        scrollingFrameRef = u45,
                        selection = {Selectable = false},
                        layout = {FillDirection = Enum.FillDirection.Horizontal},
                        scroll = {
                            AutomaticSize = Enum.AutomaticSize.Y,
                            AutomaticCanvasSize = Enum.AutomaticSize.X,
                            CanvasSize = UDim2.fromScale(0, 1),
                            ScrollingDirection = Enum.ScrollingDirection.X,
                            scrollBarVisibility = Visibility.None,
                        },
                        testId = ("%*--scroll"):format(u5.testId),
                    },
                    u5.children
                ),
                ScrimLayer = React.createElement(
                    View,
                    {
                        tag = "row flex-between",
                        ZIndex = 2,
                        Position = v8:map(function(a1) -- Line: 180; upvalues: Flags (upval); types: a1: userdata
                            return UDim2.fromOffset(if not Flags.FoundationScrimLayerPixelSnap then a1.Min.X else math.floor(a1.Min.X), 0)
                        end),
                        Size = v8:map(function(a1) -- Line: 188; upvalues: Flags (upval), u5 (val); types: a1: userdata
                            return UDim2.new(0, if not Flags.FoundationScrimLayerPixelSnap then a1.Max.X - a1.Min.X else (math.ceil(a1.Max.X)) - math.floor(a1.Min.X), 1, -u5.scrimBottomInset)
                        end),
                        testId = ("%*--scrim-layer"):format(u5.testId),
                    },
                    {
                        ScrimStart = React.createElement(
                            Scrim,
                            {
                                LayoutOrder = 1,
                                size = u5.size,
                                rowHeight = v10,
                                alignment = Enum.HorizontalAlignment.Left,
                                isHovered = forceHovered,
                                preferredInput = v7,
                                isVisible = u5.forceScrimsVisible or v2,
                                onActivated = v13,
                                onStateChanged = v14,
                                testId = ("%*--scrim-start"):format(u5.testId),
                            }
                        ),
                        ScrimEnd = React.createElement(
                            Scrim,
                            {
                                LayoutOrder = 2,
                                size = u5.size,
                                rowHeight = v10,
                                alignment = Enum.HorizontalAlignment.Right,
                                isHovered = forceHovered,
                                preferredInput = v7,
                                isVisible = u5.forceScrimsVisible or v1,
                                onActivated = v11,
                                onStateChanged = v15,
                                testId = ("%*--scrim-end"):format(u5.testId),
                            }
                        ),
                    }
                ),
            }
        )
    end)
)