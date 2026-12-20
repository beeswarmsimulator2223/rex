-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IdentityIndicator.IdentityIndicator
-- Decompile time: 3.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local IdentityIndicatorSize = require(Foundation.Enums.IdentityIndicatorSize)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useIdentityIndicatorVariants = require(script.Parent.useIdentityIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Icon_2 = BuilderIcons.Icon
local u47 = {
    isTrusted = false,
    isVerified = false,
    isPlus = false,
    isBuilder = false,
    testId = "--foundation-identity-indicator",
    size = IdentityIndicatorSize.Medium,
}
local u49 = {}
local v1 = {key = "Trusted", testIdSuffix = "trusted", icon = Icon_2.IndicatorCircleStar}
local v2 = {key = "Verified", testIdSuffix = "verified", icon = Icon_2.IndicatorVerifiedMono}
local v3 = {key = "Plus", testIdSuffix = "plus", icon = Icon_2.IndicatorRobloxPlus}
local v4 = {key = "Builder", testIdSuffix = "builder", icon = Icon_2.IndicatorTilt}
u49[1] = v1
u49[2] = v2
u49[3] = v3
u49[4] = v4

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 51
        -- upvalues: withDefaults (val), u47 (val), useTokens (val), useIdentityIndicatorVariants (val), u49 (val)
        -- upvalues: React (val), Icon (val), View (val), withCommonProps (val)
        local v1 = withDefaults(a1, u47)
        local v2 = useIdentityIndicatorVariants(useTokens(), v1.size)
        local v3 = {
            Trusted = v1.isTrusted == true,
            Verified = v1.isVerified == true,
            Plus = v1.isPlus == true,
            Builder = v1.isBuilder == true,
        }
        local v4 = {}

        for i, j in u49 do
            if v3[j.key] then
                v4[j.key] = (React.createElement(
                    Icon,
                    {
                        name = j.icon,
                        size = v2.icon.size,
                        style = v2.icon.style,
                        LayoutOrder = i,
                        testId = ("%*--%*"):format(v1.testId, j.testIdSuffix),
                    }
                ))
            end
        end

        if next(v4) == nil then
            return nil
        end

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {
                    tag = v2.container.tag,
                    padding = v2.container.padding,
                    ref = a2,
                }
            ),
            v4
        )
    end)
)