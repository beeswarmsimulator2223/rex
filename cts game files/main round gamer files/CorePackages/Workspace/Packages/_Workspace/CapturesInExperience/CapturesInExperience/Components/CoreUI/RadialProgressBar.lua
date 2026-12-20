-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.RadialProgressBar
-- Decompile time: 3.82 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return React.memo(
    React.forwardRef(function(a1)
        -- Line: 18
        -- upvalues: useTokens (val), React (val), View (val), Image (val)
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
            {
                BackgroundTransparency = 1,
                tag = "anchor-center-center bg-action-subtle position-center-center size-full",
            },
            {
                LeftGradient = React.createElement(
                    View,
                    {tag = "bg-action-subtle clip", Size = UDim2.fromScale(0.5, 1)},
                    {
                        Image = React.createElement(
                            Image,
                            {
                                Image = "rbxasset://textures/ui/Controls/RadialFill.png",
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
                    {
                        tag = "bg-action-subtle clip position-top-center",
                        Size = UDim2.fromScale(0.5, 1),
                    },
                    {
                        Image = React.createElement(
                            Image,
                            {
                                Image = "rbxasset://textures/ui/Controls/RadialFill.png",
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
    end)
)