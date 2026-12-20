-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardThumbnailSkeleton
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local usePulseBinding = Foundation.Hooks.usePulseBinding
local useTokens = Foundation.Hooks.useTokens
local withCommonProps = Foundation.Utility.withCommonProps
local withDefaults = Foundation.Utility.withDefaults

local function lerp(a1, a2, a3) -- Line: 28; types: a1: number, a2: number, a3: number
    return (1 - a3) * a1 + a2 * a3
end

local u24 = {testId = "--foundation-skeleton", radius = Radius.None}
u24.Size = UDim2.fromScale(1, 1)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 43
        -- upvalues: withDefaults (val), u24 (val), usePulseBinding (val), useTokens (val), Radius (val), React (val)
        -- upvalues: View (val), withCommonProps (val)
        local v1 = withDefaults(a1, u24)
        local v2 = usePulseBinding(2)
        local u10 = useTokens()

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {
                    cornerRadius = if v1.radius == Radius.None then
                        nil
                    else
                        UDim.new(0, u10.Radius[v1.radius]),
                    backgroundStyle = v2:map(function(a1) -- Line: 54; upvalues: u10 (val); types: a1: number
                        local v1 = {Color3 = u10.Color.Shift.Shift_300.Color3}
                        local Transparency = u10.Color.Extended.White.White_10.Transparency
                        local v2 = u10.Color.Extended.White.White_10.Transparency - 0.1
                        v1.Transparency = (1 - a1) * Transparency + v2 * a1

                        return v1
                    end),
                    Size = v1.Size,
                    ref = a2,
                }
            )
        )
    end)
)