-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Progress.ProgressBar
-- Decompile time: 8.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local constants = require(script.Parent.constants)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local mapBindable = require(Foundation.Utility.mapBindable)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useProgressBinding = require(script.Parent.useProgressBinding)
local useProgressVariants = require(script.Parent.useProgressVariants)
local usePulseBinding = require(Foundation.Utility.usePulseBinding)
local useRotation = require(Foundation.Utility.useRotation)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Enums.ProgressShape)

local ProgressSize = require(Foundation.Enums.ProgressSize)

local function getFillSizeFromProgress(a1) -- Line: 31; types: a1: number?
    return UDim2.fromScale(a1 or 0, 1)
end

local function getIndeterminateShimmerTransparency(a1, a2, a3) -- Line: 35; types: a1: number, a2: boolean, a3: number
    if a2 then
        return NumberSequence.new(a1)
    end

    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 1),
        NumberSequenceKeypoint.new(0.5, a3),
        NumberSequenceKeypoint.new(0.8, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
end

local function getIndeterminateShimmerOffset(a1, a2)
    -- Line: 53
    -- upvalues: constants (val)
    -- types: a1: number, a2: boolean
    if a2 then
        return Vector2.new(0, 0)
    end

    return Vector2.new(a1 * constants.INDETERMINATE_SHIMMER_SPEED % 360 / 360 * 2 - 1, 0)
end

local function ProgressBarIndeterminateGradient(a1)
    -- Line: 68
    -- upvalues: useRotation (val), usePulseBinding (val), constants (val), React (val)
    -- upvalues: getIndeterminateShimmerTransparency (val), getIndeterminateShimmerOffset (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = useRotation(1)
    local v2 = usePulseBinding(1 / constants.INDETERMINATE_SHIMMER_SPEED)
    local createElement = React.createElement
    local v3 = {
        Color = ColorSequence.new(a1.emphasisColor3),
        Transparency = v2:map(function(a1_2)
            -- Line: 74
            -- upvalues: getIndeterminateShimmerTransparency (upval), a1 (val)
            -- types: a1_2: number
            return getIndeterminateShimmerTransparency(a1_2, a1.reducedMotion, a1.emphasisTransparency)
        end),
        Offset = v1:map(function(a1_2)
            -- Line: 77
            -- upvalues: getIndeterminateShimmerOffset (upval), a1 (val)
            -- types: a1_2: number
            return getIndeterminateShimmerOffset(a1_2, a1.reducedMotion)
        end),
    }
    v3[React.Tag] = (getTestIdTag(a1.testId))

    return createElement("UIGradient", v3)
end

local u82 = {showLabel = false, minValueLabel = "0", maxValueLabel = "100", size = ProgressSize.Medium}
u82.width = UDim.new(1, 0)

return function(a1)
    -- Line: 109
    -- upvalues: withDefaults (val), u82 (val), useTokens (val), usePreferences (val), useProgressVariants (val)
    -- upvalues: ProgressSize (val), useProgressBinding (val), React (val), View (val), withCommonProps (val)
    -- upvalues: mapBindable (val), getFillSizeFromProgress (val), ProgressBarIndeterminateGradient (val), Text (val)
    local v1 = withDefaults(a1, u82)
    local v2 = useTokens()
    local v3 = usePreferences()
    local v4 = useProgressVariants(v2, if v1.size ~= ProgressSize.Small then ProgressSize.Medium else ProgressSize.Small)
    local v5, v6 = useProgressBinding(v1.value)
    local createElement = React.createElement
    local v7 = withCommonProps(
        v1,
        {
            tag = "col gap-xsmall size-full-0 auto-y",
            Size = UDim2.new(v1.width, UDim.new(0, 0)),
            ref = v1.ref,
        }
    )
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        tag = "size-full-0 clip bg-shift-400",
        LayoutOrder = 1,
        Size = UDim2.new(UDim.new(1, 0), UDim.new(0, v4.bar.height)),
        cornerRadius = UDim.new(0, v2.Radius.Circle),
        testId = ("%*--track"):format(v1.testId),
    }
    local v10 = {}
    local createElement_3 = React.createElement
    local v11 = {
        backgroundStyle = v2.Color.Content.Emphasis,
        cornerRadius = UDim.new(0, v2.Radius.Circle),
    }
    local v12 = if not v6 then mapBindable(v5, getFillSizeFromProgress) else UDim2.fromScale(1, 1)
    v11.Size = v12
    v11.tag = if not v6 then nil else "size-full"
    v11.testId = ("%*--fill"):format(v1.testId)
    v10.Fill = createElement_3(
        View,
        v11,
        if not v6 then
            nil
        else
            {
                Gradient = React.createElement(
                    ProgressBarIndeterminateGradient,
                    {
                        emphasisColor3 = v2.Color.Content.Emphasis.Color3,
                        emphasisTransparency = v2.Color.Content.Emphasis.Transparency,
                        reducedMotion = v3.reducedMotion,
                        testId = ("%*--fill--gradient"):format(v1.testId),
                    }
                ),
            }
    )
    v8.Track = createElement_2(View, v9, v10)
    v8.Labels = if not v1.showLabel or v6 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "row size-full-0 auto-y",
                LayoutOrder = 2,
                testId = ("%*--labels"):format(v1.testId),
            },
            {
                MinValue = React.createElement(
                    Text,
                    {
                        tag = "fill auto-xy text-label-medium text-align-x-left content-default",
                        LayoutOrder = 1,
                        Text = v1.minValueLabel,
                        testId = ("%*--label-min"):format(v1.testId),
                    }
                ),
                MaxValue = React.createElement(
                    Text,
                    {
                        tag = "fill auto-xy text-label-medium text-align-x-right content-default",
                        LayoutOrder = 2,
                        Text = v1.maxValueLabel,
                        testId = ("%*--label-max"):format(v1.testId),
                    }
                ),
            }
        )

    return createElement(View, v7, v8)
end