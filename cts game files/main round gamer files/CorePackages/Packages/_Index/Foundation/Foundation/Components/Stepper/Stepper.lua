-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Stepper.Stepper
-- Decompile time: 9.17 ms

local v1
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local InputSize = require(Foundation.Enums.InputSize)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)
local StepperStepState = require(Foundation.Enums.StepperStepState)
local StepItem = require(script.Parent.StepItem)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u58 = {
    testId = "--foundation-stepper",
    ZIndex = 1,
    fillBehavior = FillBehavior.Fill,
    size = InputSize.Medium,
}

local function getStepState(a1, a2, a3)
    -- Line: 52
    -- upvalues: StepperStepState (val)
    -- types: a1: number, a2: number, a3: boolean
    if a3 then
        return StepperStepState.Current
    end

    if a1 < a2 then
        return StepperStepState.Complete
    end

    return StepperStepState.Incomplete
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 62
        -- upvalues: withDefaults (val), u58 (val), useTokens (val), Dash (val), FillBehavior (val), React (val)
        -- upvalues: useAnimatedHighlight (val), StepperStepState (val), StepItem (val), View (val)
        -- upvalues: withCommonProps (val), OverflowScrollContainer (val)
        local Current, v1
        local u236 = withDefaults(a1, u58)
        local v2 = useTokens()
        local activeStepId = u236.activeStepId

        if not activeStepId then
            activeStepId = Dash.get(
                u236,
                {"steps", 1, "id"}
            )
        end

        local v3 = Dash.findIndex(
            u236.steps,
            function(a1) -- Line: 67; upvalues: activeStepId (val)
                return a1.id == activeStepId
            end
        )
            or 1
        local v4 = u236.fillBehavior == FillBehavior.Fill
        local v5 = React.useRef(nil)
        local u37 = React.useRef({})
        local useMemo = React.useMemo
        local v6 = {u236.steps}
        local v7 = useMemo(
            function() -- Line: 76; upvalues: u37 (val), u236 (val), React (upval)
                local current = u37.current

                for i, j in u236.steps do
                    if not current[j.id] then
                        current[j.id] = (React.createRef())
                    end
                end

                return current
            end,
            v6
        )
        v6 = useAnimatedHighlight(activeStepId, a2 or v5, v7, u236.size, u236.fillBehavior)
        local v8, u60 = React.useBinding(0)
        local v9 = React.useCallback(
            function(a1) -- Line: 91; upvalues: u60 (val); types: a1: userdata
                u60(a1.AbsoluteSize.X)
            end,
            {}
        )
        local Standard = v2.Stroke.Standard
        local v10 = {}

        for i, v in ipairs(u236.steps) do
            Current = if not (activeStepId == v.id) then
                if not (i < v3) then StepperStepState.Incomplete else StepperStepState.Complete
            else
                StepperStepState.Current
            v1 = ("Step%*"):format(v.id)
            v10[v1] = (React.createElement(
                StepItem,
                {
                    step = v,
                    index = i,
                    stepState = Current,
                    size = u236.size,
                    fillBehavior = u236.fillBehavior,
                    LayoutOrder = i,
                    testId = ("%*--step-%*"):format(u236.testId, v.id),
                    ref = v7[v.id],
                }
            ))
        end

        return React.createElement(
            View,
            withCommonProps(
                u236,
                {
                    tag = "size-full-0 auto-y no-clip",
                    sizeConstraint = if v4 then
                        nil
                    else
                        {
                            MaxSize = v8:map(function(a1) -- Line: 120; types: a1: number
                                return Vector2.new(a1, (1 / 0))
                            end),
                        },
                }
            ),
            {
                Stepper = React.createElement(
                    View,
                    {
                        tag = "col size-full-0 auto-y",
                        ref = v11 or v5,
                        ZIndex = u236.ZIndex,
                        testId = ("%*--container"):format(u236.testId),
                    },
                    {
                        ScrollContainer = React.createElement(
                            OverflowScrollContainer,
                            {
                                LayoutOrder = 1,
                                size = u236.size,
                                scrimBottomInset = Standard,
                                testId = ("%*--scroll-container"):format(u236.testId),
                            },
                            {
                                StepList = React.createElement(
                                    View,
                                    {
                                        onAbsoluteSizeChanged = v9,
                                        tag = {["row flex-y-fill auto-xy"] = true, ["size-full-0"] = v4},
                                        testId = ("%*--list"):format(u236.testId),
                                    },
                                    v10
                                ),
                            }
                        ),
                        Border = React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = "position-bottom-left anchor-bottom-left",
                                Size = UDim2.new(1, 0, 0, v2.Stroke.Standard),
                                backgroundStyle = v2.Color.Stroke.Default,
                                testId = ("%*--border"):format(u236.testId),
                            }
                        ),
                    }
                ),
                AnimatedBorder = React.createElement(
                    View,
                    {
                        LayoutOrder = 0,
                        tag = "anchor-bottom-left bg-system-contrast",
                        ZIndex = u236.ZIndex + 1,
                        Size = v6.highlightWidth:map(function(a1) -- Line: 160; upvalues: Standard (val)
                            return UDim2.fromOffset(a1, Standard)
                        end),
                        Position = React.joinBindings({v6.highlightPosition, v6.activeItemHeight}):map(function(a1) -- Line: 164
                            return UDim2.fromOffset(a1[1], a1[2])
                        end),
                        testId = ("%*--animated-border"):format(u236.testId),
                    }
                ),
            }
        )
    end)
)