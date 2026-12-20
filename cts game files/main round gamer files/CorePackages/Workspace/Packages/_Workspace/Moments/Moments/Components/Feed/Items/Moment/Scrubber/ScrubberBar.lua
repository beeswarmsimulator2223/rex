-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.ScrubberBar
-- Decompile time: 2.91 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)
local ReactOtter = require(Parent.ReactOtter)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 18
    -- upvalues: useTokens (val), ReactOtter (val), React (val), MomentsCommon (val), View (val)
    -- types: a1: table
    local u2 = useTokens()
    local isHovering = a1.isHovering

    if not isHovering then
        isHovering = a1.isPressed
    end

    local v1, u9 = ReactOtter.useAnimatedBinding(0)
    local v2 = {isHovering}

    React.useEffect(
        function() -- Line: 24; upvalues: u9 (val), ReactOtter (upval), isHovering (val)
            u9(
                ReactOtter.ease(
                    if not isHovering then 0 else 1,
                    {
                        duration = if not isHovering then 0.08 else 0.12,
                        easingStyle = Enum.EasingStyle.Quad,
                    }
                )
            )
        end,
        v2
    )

    local v3 = v1:map(function(a1) -- Line: 31; upvalues: MomentsCommon (upval), u2 (val); types: a1: number
        return {
            Color3 = MomentsCommon.Utils.Oklab.lerp(u2.Color.System.Neutral.Color3, u2.Color.System.Emphasis.Color3, a1),
            Transparency = math.lerp(u2.Color.System.Neutral.Transparency, u2.Color.System.Emphasis.Transparency, a1),
        }
    end)

    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center radius-circle bg-shift-100",
            Size = v1:map(function(a1) -- Line: 46; upvalues: u2 (val); types: a1: number
                return UDim2.new(1, 0, 0, (math.lerp(u2.Size.Size_100, u2.Size.Size_150, a1)))
            end),
        },
        {
            ProgressSegment = React.createElement(
                View,
                {
                    tag = "radius-circle clip",
                    Size = a1.progressRatio:map(function(a1) -- Line: 62; types: a1: number
                        return UDim2.fromScale(a1, 1)
                    end),
                    backgroundStyle = v3,
                },
                {
                    EndCap = React.createElement(
                        View,
                        {
                            tag = "position-center-right anchor-center-right size-250-full",
                            backgroundStyle = v3,
                        }
                    ),
                }
            ),
            Handle = React.createElement(
                View,
                {
                    tag = "anchor-center-center radius-circle bg-contrast",
                    ZIndex = 2,
                    Size = v1:map(function(a1) -- Line: 51; upvalues: u2 (val); types: a1: number
                        local v1 = math.lerp(0, u2.Size.Size_300, a1)
                        return UDim2.fromOffset(v1, v1)
                    end),
                    Position = a1.progressRatio:map(function(a1) -- Line: 76; types: a1: number
                        return UDim2.fromScale(a1, 0.5)
                    end),
                }
            ),
        }
    )
end)