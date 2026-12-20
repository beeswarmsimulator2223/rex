-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SegmentedControl.SegmentedControl
-- Decompile time: 7.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.ControlState)

local FillBehavior = require(Foundation.Enums.FillBehavior)
local InputSize = require(Foundation.Enums.InputSize)
local SegmentedControlVariant = require(Foundation.Enums.SegmentedControlVariant)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local withDefaults = require(Foundation.Utility.withDefaults)
local Segment = require(script.Parent.Segment)
local useSegmentedControlVariants = require(script.Parent.useSegmentedControlVariants)
local Flags = require(Foundation.Utility.Flags)
local u67 = {
    testId = "--foundation-segmented-control",
    ZIndex = 1,
    size = InputSize.Medium,
    variant = SegmentedControlVariant.Filled,
    fillBehavior = FillBehavior.Fit,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 59
        -- upvalues: withDefaults (val), u67 (val), Flags (val), useTokens (val), useSegmentedControlVariants (val)
        -- upvalues: FillBehavior (val), React (val), useAnimatedHighlight (val), View (val), withCommonProps (val)
        -- upvalues: Dash (val), Segment (val)
        local u5 = withDefaults(a1, u67)
        local variant = if not Flags.FoundationSegmentedControlBeta then nil else u5.variant
        local fillBehavior = if not Flags.FoundationSegmentedControlBeta then nil else u5.fillBehavior
        local v1 = useTokens()
        local v2 = useSegmentedControlVariants(v1, u5.size, if not Flags.FoundationSegmentedControlBeta then nil else variant, if not Flags.FoundationSegmentedControlBeta then nil else fillBehavior, u5.isCircular)
        local v3 = if not Flags.FoundationSegmentedControlBeta then
            nil
        else
            fillBehavior == FillBehavior.Fill
        local u57 = React.useRef(nil)
        local u61 = React.useRef({})
        local useMemo = React.useMemo
        local v4 = {u5.segments}
        local u69 = useMemo(
            function() -- Line: 80; upvalues: u61 (val), u5 (val), React (upval)
                local current = u61.current

                for i, j in u5.segments do
                    if j.ref then
                        current[j.id] = j.ref
                    elseif not current[j.id] then
                        current[j.id] = (React.createRef())
                    end
                end

                return current
            end,
            v4
        )
        local v5 = useAnimatedHighlight(u5.value, a2 or u57, u69, if not Flags.FoundationSegmentedControlBeta then nil else u5.size, if not Flags.FoundationSegmentedControlBeta then nil else fillBehavior)
        local activeItemHeight = v5.activeItemHeight
        local highlightPosition = v5.highlightPosition
        local highlightWidth = v5.highlightWidth
        local v6, u113 = React.useBinding(Vector2.new(0, 0))
        local useCallback = React.useCallback
        local v7 = {v2.container.tag}
        local u124 = useCallback(
            function(a1) -- Line: 103; upvalues: u113 (val); types: a1: userdata
                u113(a1.AbsoluteSize)
            end,
            v7
        )
        local useCallback_2 = React.useCallback
        local v8 = {u5.onAbsoluteSizeChanged, u124}
        local v9 = useCallback_2(
            function(a1) -- Line: 107; upvalues: u5 (val), u124 (val); types: a1: userdata
                if u5.onAbsoluteSizeChanged then
                    u5.onAbsoluteSizeChanged(a1)
                end

                u124(a1)
            end,
            v8
        )
        local useCallback_3 = React.useCallback
        local v10 = {u5.value}
        local u141 = useCallback_3(
            function(a1) -- Line: 115; upvalues: u69 (val), u5 (val); types: a1: table
                local v1 = 0

                if a1.current then
                    local current = u69[u5.value].current

                    if current then
                        v1 = current.AbsolutePosition.Y - a1.current.AbsolutePosition.Y
                    end
                end

                return v1
            end,
            v10
        )
        local createElement = React.createElement
        local v11 = {
            tag = if not Flags.FoundationSegmentedControlBeta then
                nil
            else
                if not v3 then nil else "size-full-0 auto-y",
        }
        v11.Size = if not Flags.FoundationSegmentedControlBeta then
            v6:map(function(a1) -- Line: 138; types: a1: userdata
                return UDim2.fromOffset(a1.X, a1.Y)
            end)
        else
            if v3 then
                nil
            else
                v6:map(function(a1) -- Line: 134; types: a1: userdata
                    return UDim2.fromOffset(a1.X, a1.Y)
                end)
        local v12 = withCommonProps(u5, v11)
        local v13 = {
            SegmentsContainer = React.createElement(
                View,
                withDefaults(
                    {
                        tag = v2.container.tag,
                        stroke = if not Flags.FoundationSegmentedControlBeta then
                            nil
                        else
                            v2.container.stroke,
                        ref = a2 or u57,
                        testId = ("%*--segments-container"):format(u5.testId),
                    },
                    {onAbsoluteSizeChanged = v9}
                ),
                Dash.map(
                    u5.segments,
                    function(a1, a2)
                        -- Line: 153
                        -- upvalues: React (upval), Segment (upval), u5 (val), Flags (upval), variant (val)
                        -- upvalues: fillBehavior (val), u69 (val)
                        -- types: a2: number
                        local v1 = (a2 - 1) * 2 + 1
                        local createElement = React.createElement
                        local Fragment = React.Fragment
                        local v2 = {key = tostring(a1.id)}
                        local v3 = {}
                        local createElement_2 = React.createElement
                        local v4 = {
                            id = a1.id,
                            size = u5.size,
                            variant = if not Flags.FoundationSegmentedControlBeta then nil else variant,
                            fillBehavior = if not Flags.FoundationSegmentedControlBeta then nil else fillBehavior,
                            isCircular = u5.isCircular,
                            text = a1.text,
                            icon = a1.icon,
                            isActive = a1.id == u5.value,
                            onActivated = u5.onActivated,
                            LayoutOrder = v1,
                            testId = ("%*--segment-%*"):format(u5.testId, a1.id),
                            ref = u69[a1.id],
                        }
                        v3.Segment = createElement_2(Segment, v4)

                        return createElement(Fragment, v2, v3)
                    end
                )
            ),
        }
        local createElement_3 = React.createElement
        local v14 = {tag = v2.segment.tag}
        local Shift_300 = if not Flags.FoundationSegmentedControlBeta then
            v1.Color.Shift.Shift_400
        else
            v1.Color.Shift.Shift_300
        v14.backgroundStyle = Shift_300
        v14.Size = React.joinBindings({highlightWidth, activeItemHeight}):map(function(a1) -- Line: 180
            return UDim2.fromOffset(a1[1], a1[2])
        end)
        v14.Position = highlightPosition:map(function(a1)
            -- Line: 183
            -- upvalues: u141 (val), a2 (val), u57 (val)
            -- types: a1: number
            return UDim2.fromOffset(a1, (u141(a2 or u57)))
        end)
        v14.ZIndex = u5.ZIndex + 1
        v14.testId = ("%*--animated-overlay"):format(u5.testId)
        v13.Overlay = createElement_3(View, v14)

        return createElement(View, v12, v13)
    end)
)