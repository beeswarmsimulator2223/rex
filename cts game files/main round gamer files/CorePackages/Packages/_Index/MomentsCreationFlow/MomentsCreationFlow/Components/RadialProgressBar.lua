-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.RadialProgressBar
-- Decompile time: 2.25 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Constants = require(MomentsCreationFlow.Constants)

return function(a1)
    -- Line: 18
    -- upvalues: useTokens (val), React (val), View (val), Image (val), Constants (val)
    -- types: a1: table
    local v1 = useTokens()
    local Background = v1.Color.ActionSubtle.Background
    local Foreground = v1.Color.ActionSubtle.Foreground
    local v2 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, Foreground.Transparency),
        NumberSequenceKeypoint.new(0.4999, Foreground.Transparency),
        NumberSequenceKeypoint.new(0.5, Background.Transparency),
        (NumberSequenceKeypoint.new(1, Background.Transparency)),
    })
    local v3 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Foreground.Color3),
        ColorSequenceKeypoint.new(0.4999, Foreground.Color3),
        ColorSequenceKeypoint.new(0.5, Background.Color3),
        (ColorSequenceKeypoint.new(1, Background.Color3)),
    })

    return React.createElement(
        View,
        {BackgroundTransparency = 1, tag = "anchor-center-center position-center-center size-full"},
        {
            LeftGradient = React.createElement(
                View,
                {tag = "clip", Size = UDim2.fromScale(0.5, 1)},
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = Constants.RadialFillImage,
                            Size = UDim2.fromScale(2, 1),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Transparency = v2,
                                    Color = v3,
                                    Rotation = a1.progress:map(function(a1) -- Line: 52; types: a1: number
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
                {tag = "clip position-top-center", Size = UDim2.fromScale(0.5, 1)},
                {
                    Image = React.createElement(
                        Image,
                        {
                            Image = Constants.RadialFillImage,
                            Size = UDim2.fromScale(2, 1),
                            Position = UDim2.fromScale(-1, 0),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Transparency = v2,
                                    Color = v3,
                                    Rotation = a1.progress:map(function(a1) -- Line: 71; types: a1: number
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
end