-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OverflowScrollContainer.Scrim
-- Decompile time: 5.73 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local BackgroundStyleContext = require(Foundation.Providers.Style.BackgroundStyleContext)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Enums.InputSize)

local Tokens = require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useBackgroundStyle = BackgroundStyleContext.useBackgroundStyle
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local useScrimVariants = require(script.Parent.useScrimVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local u60 = {
    easingStyle = Tokens.defaultTokens.Ease.StandardOut,
    duration = Tokens.defaultTokens.Time.Time_200,
}

local function lerpNumberSequence(a1, a2, a3) -- Line: 29; types: a1: userdata, a2: userdata, a3: number
    local new, v1, v2
    local v3 = {}

    for i, j in a1.Keypoints do
        v1 = a2.Keypoints[i]
        new = NumberSequenceKeypoint.new
        v2 = j.Time + (v1.Time - j.Time) * a3
        v3[i] = (new(v2, j.Value + (v1.Value - j.Value) * a3))
    end

    return NumberSequence.new(v3)
end

return function(a1)
    -- Line: 54
    -- upvalues: useTokens (val), useBackgroundStyle (val), useScrimVariants (val), ReactOtter (val), React (val)
    -- upvalues: u60 (val), lerpNumberSequence (val), View (val), withCommonProps (val), StateLayerAffordance (val)
    -- upvalues: Icon (val)
    local v1 = useTokens()
    local v2 = useBackgroundStyle()
    local u9 = useScrimVariants(v1, a1.alignment, a1.preferredInput)
    local u13 = a1.alignment == Enum.HorizontalAlignment.Right
    local u21 = true

    if a1.preferredInput ~= Enum.PreferredInput.Touch then
        u21 = a1.preferredInput == Enum.PreferredInput.Gamepad
    end

    local v3, u31 = ReactOtter.useAnimatedBinding(if not a1.isHovered then 0 else 1)
    local useEffect = React.useEffect
    local v4 = {a1.isHovered}

    useEffect(
        function() -- Line: 64; upvalues: u31 (val), ReactOtter (upval), a1 (val), u60 (upval)
            u31(ReactOtter.ease(if not a1.isHovered then 0 else 1, u60))
        end,
        v4
    )

    local v5 = v3:map(function(a1) -- Line: 68; upvalues: u21 (val), u13 (val)
        if u21 then
            return UDim2.fromScale(0.5, 0.5)
        end

        return UDim2.fromScale(0.5 + (if not u13 then -1 else 1) * (1 - a1), 0.5)
    end)
    local v6 = a1.rowHeight:map(function(a1) -- Line: 76; upvalues: u9 (val); types: a1: number
        return UDim2.new(0, a1 + u9.fade, 1, 0)
    end)
    v4 = v3:map(function(a1) -- Line: 80; upvalues: u21 (val), u9 (val), lerpNumberSequence (upval)
        if u21 then
            return u9.hoverGradient
        end

        return lerpNumberSequence(u9.gradient, u9.hoverGradient, a1)
    end)
    local v7, u68 = ReactOtter.useAnimatedBinding(if not a1.isVisible then 1 else 0)
    local useEffect_2 = React.useEffect
    local v8 = {a1.isVisible}

    useEffect_2(
        function() -- Line: 88; upvalues: u68 (val), ReactOtter (upval), a1 (val), u60 (upval)
            u68(ReactOtter.ease(if not a1.isVisible then 1 else 0, u60))
        end,
        v8
    )

    return React.createElement(
        View,
        withCommonProps(
            a1,
            {Size = v6, GroupTransparency = v7}
        ),
        {
            Scrim = React.createElement(
                View,
                {
                    tag = "size-full",
                    backgroundStyle = v2,
                    onActivated = a1.onActivated,
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onStateChanged = a1.onStateChanged,
                    isDisabled = not a1.isVisible,
                    selection = {Selectable = false},
                    testId = ("%*--button"):format(a1.testId),
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {Transparency = v4}
                    ),
                    DirectionIcon = React.createElement(
                        View,
                        {
                            ZIndex = 2,
                            tag = u9.iconAlignmentTag,
                            Size = UDim2.fromScale(0, 1),
                            aspectRatio = {
                                AspectRatio = 1,
                                AspectType = Enum.AspectType.ScaleWithParentSize,
                                DominantAxis = Enum.DominantAxis.Height,
                            },
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = v5,
                                    size = a1.size,
                                    name = u9.directionIcon,
                                    testId = ("%*--direction-indicator"):format(a1.testId),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end