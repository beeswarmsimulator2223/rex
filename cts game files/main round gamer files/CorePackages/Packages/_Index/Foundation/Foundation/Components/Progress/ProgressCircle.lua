-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Progress.ProgressCircle
-- Decompile time: 13.88 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local constants = require(script.Parent.constants)
local Image = require(Foundation.Components.Image)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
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

local u78 = {size = (require(Foundation.Enums.ProgressSize)).Medium}

local function getRotationFromProgress(a1, a2) -- Line: 59; types: a1: number?
    local v1 = if a2 ~= Enum.HorizontalAlignment.Left then 0 else 180
    local v2 = if a2 ~= Enum.HorizontalAlignment.Left then 180 else 360

    if a1 == nil then
        return 0
    end

    return (math.clamp(a1 * 360, v1, v2))
end

local function getLabelFromProgress(a1) -- Line: 65; types: a1: number?
    if a1 == nil then
        return "0%"
    end

    return (("%*%%"):format((math.floor(a1 * 100))))
end

local function getCapAngleFromProgress(a1) -- Line: 69; types: a1: number?
    return math.clamp(a1 or 0, 0, 1) * 360
end

local function hasVisibleArc(a1) -- Line: 73; types: a1: number?
    return 0 < (a1 or 0)
end

local function ArcCap(a1) -- Line: 83; upvalues: useTokens (val), React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1),
            Rotation = a1.angle,
            Visible = a1.isVisible,
            testId = a1.testId,
        },
        {
            Cap = React.createElement(
                View,
                {
                    tag = "anchor-center-center radius-circle",
                    ZIndex = 2,
                    Position = UDim2.fromScale(0.5, 0.04310344827586207),
                    Size = UDim2.fromScale(0.08620689655172414, 0.08620689655172414),
                    backgroundStyle = (useTokens()).Color.Content.Emphasis,
                }
            ),
        }
    )
end

local function ArcCaps(a1)
    -- Line: 107
    -- upvalues: mapBindable (val), hasVisibleArc (val), React (val), ArcCap (val), getCapAngleFromProgress (val)
    -- types: a1: table
    local v1 = mapBindable(a1.progress, hasVisibleArc)
    return React.createElement(
        React.Fragment,
        {},
        {
            StartCap = React.createElement(
                ArcCap,
                {angle = 0, isVisible = v1, testId = ("%*--start-cap"):format(a1.testId)}
            ),
            EndCap = React.createElement(
                ArcCap,
                {
                    angle = mapBindable(a1.progress, getCapAngleFromProgress),
                    isVisible = v1,
                    testId = ("%*--end-cap"):format(a1.testId),
                }
            ),
        }
    )
end

local function ProgressGradient(a1)
    -- Line: 127
    -- upvalues: useTokens (val), usePreferences (val), React (val), mapBindable (val)
    -- types: a1: table
    local side = a1.side
    local isIndeterminate = a1.isIndeterminate
    local progress = a1.progress
    local pulse = a1.pulse
    local u6 = useTokens()
    local v1 = usePreferences()
    local v2 = {u6, isIndeterminate}
    local v3 = React.useMemo(
        function() -- Line: 141; upvalues: u6 (val), isIndeterminate (val)
            local Transparency = u6.Color.Content.Emphasis.Transparency
            local Transparency_2 = if not isIndeterminate then
                u6.Color.Shift.Shift_200.Transparency
            else
                1

            return NumberSequence.new({
                NumberSequenceKeypoint.new(0, Transparency),
                NumberSequenceKeypoint.new(0.4999, Transparency),
                NumberSequenceKeypoint.new(0.5, Transparency_2),
                (NumberSequenceKeypoint.new(1, Transparency_2)),
            })
        end,
        v2
    )
    local v4 = {u6}
    local v5 = React.useMemo(
        function() -- Line: 153; upvalues: u6 (val)
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, u6.Color.Content.Emphasis.Color3),
                ColorSequenceKeypoint.new(0.4999, u6.Color.Content.Emphasis.Color3),
                ColorSequenceKeypoint.new(0.5, u6.Color.Shift.Shift_200.Color3),
                (ColorSequenceKeypoint.new(1, u6.Color.Shift.Shift_200.Color3)),
            })
        end,
        v4
    )

    if isIndeterminate and v1.reducedMotion and pulse then
        return React.createElement(
            "UIGradient",
            {
                Transparency = pulse:map(function(a1) -- Line: 164; upvalues: u6 (val); types: a1: number
                    return NumberSequence.new((math.lerp(u6.Color.Content.Emphasis.Transparency, u6.Color.Shift.Shift_200.Transparency, a1)))
                end),
                Color = pulse:map(function(a1) -- Line: 173; upvalues: u6 (val); types: a1: number
                    return ColorSequence.new(u6.Color.Content.Emphasis.Color3:Lerp(u6.Color.Shift.Shift_200.Color3, a1))
                end),
                Rotation = if side ~= Enum.HorizontalAlignment.Left then 180 else 0,
            }
        )
    end

    return (React.createElement(
        "UIGradient",
        {
            Transparency = v3,
            Color = v5,
            Rotation = mapBindable(
                progress,
                function(a1) -- Line: 184; upvalues: side (val); types: a1: number?
                    local v1 = side
                    local v2 = if v1 ~= Enum.HorizontalAlignment.Left then 0 else 180
                    local v3 = if v1 ~= Enum.HorizontalAlignment.Left then 180 else 360

                    if a1 == nil then
                        return 0
                    end

                    return (math.clamp(a1 * 360, v2, v3))
                end
            ),
        }
    ))
end

local function ProgressRing(a1)
    -- Line: 192
    -- upvalues: React (val), View (val), Image (val), ProgressGradient (val), ArcCaps (val)
    -- types: a1: table
    return React.createElement(
        React.Fragment,
        {},
        {
            LeftGradient = React.createElement(
                View,
                {
                    tag = "position-top-left clip",
                    Size = UDim2.fromScale(0.5, 1),
                    testId = ("%*--left-gradient"):format(a1.testId),
                },
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = "rbxasset://textures/ui/Controls/RadialFill.png",
                            tag = "position-top-left content-emphasis",
                            Size = UDim2.fromScale(2, 1),
                        },
                        {
                            Gradient = React.createElement(
                                ProgressGradient,
                                {
                                    side = Enum.HorizontalAlignment.Left,
                                    isIndeterminate = a1.isIndeterminate,
                                    progress = a1.progress,
                                    pulse = a1.pulse,
                                }
                            ),
                        }
                    ),
                }
            ),
            RightGradient = React.createElement(
                View,
                {
                    tag = "position-top-center clip",
                    Size = UDim2.fromScale(0.5, 1),
                    testId = ("%*--right-gradient"):format(a1.testId),
                },
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = "rbxasset://textures/ui/Controls/RadialFill.png",
                            tag = "content-emphasis",
                            Size = UDim2.fromScale(2, 1),
                            Position = UDim2.fromScale(-1, 0),
                        },
                        {
                            Gradient = React.createElement(
                                ProgressGradient,
                                {
                                    side = Enum.HorizontalAlignment.Right,
                                    isIndeterminate = a1.isIndeterminate,
                                    progress = a1.progress,
                                    pulse = a1.pulse,
                                }
                            ),
                        }
                    ),
                }
            ),
            Caps = if not a1.hasCaps then
                nil
            else
                React.createElement(
                    ArcCaps,
                    {progress = a1.progress, testId = a1.testId}
                ),
        }
    )
end

local function SpinningRing(a1)
    -- Line: 247
    -- upvalues: React (val), View (val), ProgressRing (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            Size = a1.size,
            Rotation = a1.rotation,
            testId = ("%*--indeterminate-container"):format(a1.testId),
        },
        {
            Ring = React.createElement(
                ProgressRing,
                {
                    progress = 0.8,
                    isIndeterminate = true,
                    hasCaps = a1.hasCaps,
                    testId = a1.testId,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 267
    -- upvalues: withDefaults (val), u78 (val), useTokens (val), usePreferences (val), useProgressVariants (val)
    -- upvalues: useProgressBinding (val), useRotation (val), usePulseBinding (val), constants (val), React (val)
    -- upvalues: View (val), withCommonProps (val), SpinningRing (val), ProgressRing (val), Text (val)
    -- upvalues: mapBindable (val), getLabelFromProgress (val)
    local v1 = withDefaults(a1, u78)
    local v2 = useTokens()
    local v3 = usePreferences()
    local v4 = useProgressVariants(v2, v1.size)
    local v5, v6 = useProgressBinding(v1.value)
    local v7 = useRotation(1)
    local v8 = usePulseBinding(1 / constants.INDETERMINATE_SHIMMER_SPEED)
    local v9 = UDim2.fromOffset(v4.circle.size, v4.circle.size)

    if v6 and not v3.reducedMotion then
        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = "auto-xy", ref = v1.ref}
            ),
            {
                IndeterminateContainer = React.createElement(
                    SpinningRing,
                    {hasCaps = true, size = v9, rotation = v7, testId = v1.testId}
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    local v10 = withCommonProps(
        v1,
        {Size = v9, ref = v1.ref}
    )
    local v11 = {
        Ring = React.createElement(
            ProgressRing,
            {
                progress = v5,
                isIndeterminate = v6,
                pulse = v8,
                hasCaps = not v6,
                testId = v1.testId,
            }
        ),
    }
    v11.ProgressLabel = if not v4.circle.labelFont or v6 then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "position-center-center anchor-center-center",
                Text = mapBindable(v5, getLabelFromProgress),
                fontStyle = v4.circle.labelFont,
                testId = ("%*--label"):format(v1.testId),
            }
        )

    return createElement_3(View, v10, v11)
end