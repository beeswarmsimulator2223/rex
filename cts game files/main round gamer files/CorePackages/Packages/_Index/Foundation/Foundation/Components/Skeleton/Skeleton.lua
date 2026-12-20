-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Skeleton.Skeleton
-- Decompile time: 4.55 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useClock = (require(Parent.ReactUtils)).useClock
local Components = Foundation.Components

require(Components.Types)

local View = require(Components.View)
local Radius = require(Foundation.Enums.Radius)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local usePulseBinding = require(Foundation.Utility.usePulseBinding)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local lerp = require(Foundation.Utility.lerp)
local u50 = {testId = "--foundation-skeleton", radius = Radius.None}
u50.Size = UDim2.fromScale(1, 1)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 41
        -- upvalues: withDefaults (val), u50 (val), useClock (val), usePulseBinding (val), useTokens (val)
        -- upvalues: usePreferences (val), Radius (val), React (val), View (val), withCommonProps (val), lerp (val)
        local v1 = withDefaults(a1, u50)
        local v2 = useClock()
        local v3 = usePulseBinding(2)
        local v4 = useTokens()
        local v5 = usePreferences()
        local v6 = if v1.radius == Radius.None then
            nil
        else
            UDim.new(0, v4.Radius[v1.radius])
        local Shimmer = v4.Color.Common.Shimmer
        local createElement = React.createElement
        local v7 = {cornerRadius = v6}
        local White_100 = if not v5.reducedMotion then
            v4.Color.Extended.White.White_100
        else
            v3:map(function(a1) -- Line: 56; upvalues: Shimmer (val), lerp (upval); types: a1: number
                local Transparency = Shimmer.Transparency
                return {
                    Color3 = Shimmer.Color3,
                    Transparency = lerp(Transparency, Transparency - 0.1, a1),
                }
            end)
        v7.backgroundStyle = White_100
        v7.Size = v1.Size
        v7.ref = a2

        return createElement(
            View,
            withCommonProps(v1, v7),
            {
                Gradient = if v5.reducedMotion then
                    nil
                else
                    React.createElement(
                        "UIGradient",
                        {
                            Rotation = 15,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Shimmer.Color3),
                                ColorSequenceKeypoint.new(0.5, v4.Color.Extended.White.White_30.Color3),
                                (ColorSequenceKeypoint.new(1, Shimmer.Color3)),
                            }),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, Shimmer.Transparency),
                                NumberSequenceKeypoint.new(0.5, v4.Color.Extended.White.White_30.Transparency),
                                (NumberSequenceKeypoint.new(1, Shimmer.Transparency)),
                            }),
                            Offset = v2:map(function(a1) -- Line: 81; types: a1: number
                                return Vector2.new(a1 * 2 % 3 - 1.5, 0)
                            end),
                        }
                    ),
            }
        )
    end)
)