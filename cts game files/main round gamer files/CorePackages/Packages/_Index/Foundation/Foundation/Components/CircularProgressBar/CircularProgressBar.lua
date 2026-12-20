-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CircularProgressBar.CircularProgressBar
-- Decompile time: 3.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u34 = {testId = "--foundation-circular-progress-bar"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 22
        -- upvalues: withDefaults (val), u34 (val), useTokens (val), React (val), View (val), withCommonProps (val)
        -- upvalues: Image (val)
        local v1 = withDefaults(a1, u34)
        local v2 = useTokens()
        local v3 = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v2.Color.Content.Emphasis.Transparency),
            NumberSequenceKeypoint.new(0.4999, v2.Color.Content.Emphasis.Transparency),
            NumberSequenceKeypoint.new(0.5, v2.Color.Content.Muted.Transparency),
            (NumberSequenceKeypoint.new(1, v2.Color.Content.Muted.Transparency)),
        })
        local v4 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, v2.Color.Content.Emphasis.Color3),
            ColorSequenceKeypoint.new(0.4999, v2.Color.Content.Emphasis.Color3),
            ColorSequenceKeypoint.new(0.5, v2.Color.Content.Muted.Color3),
            (ColorSequenceKeypoint.new(1, v2.Color.Content.Muted.Color3)),
        })

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = "size-full-full", ref = a2}
            ),
            {
                LeftGradient = React.createElement(
                    View,
                    {tag = "position-top-left clip", Size = UDim2.fromScale(0.5, 1)},
                    {
                        Image = React.createElement(
                            Image,
                            {
                                Image = "rbxasset://textures/ui/Controls/RadialFill.png",
                                tag = "position-top-left content-emphasis",
                                Size = UDim2.fromScale(2, 1),
                                testId = ("%*--left-gradient"):format(v1.testId),
                            },
                            {
                                Gradient = React.createElement(
                                    "UIGradient",
                                    {
                                        Transparency = v3,
                                        Color = v4,
                                        Rotation = v1.progress:map(function(a1) -- Line: 60; types: a1: number
                                            return (math.clamp(a1 * 360, 180, 360))
                                        end),
                                    }
                                ),
                            }
                        ),
                    }
                ),
                RightGradient = React.createElement(
                    View,
                    {tag = "position-top-center clip", Size = UDim2.fromScale(0.5, 1)},
                    {
                        Image = React.createElement(
                            Image,
                            {
                                Image = "rbxasset://textures/ui/Controls/RadialFill.png",
                                tag = "content-emphasis",
                                Size = UDim2.fromScale(2, 1),
                                Position = UDim2.fromScale(-1, 0),
                                testId = ("%*--right-gradient"):format(v1.testId),
                            },
                            {
                                Gradient = React.createElement(
                                    "UIGradient",
                                    {
                                        Transparency = v3,
                                        Color = v4,
                                        Rotation = v1.progress:map(function(a1) -- Line: 80; types: a1: number
                                            return (math.clamp(a1 * 360, 0, 180))
                                        end),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end)
)