-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Divider.Divider
-- Decompile time: 2.27 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local DividerVariant = require(Foundation.Enums.DividerVariant)
local Orientation = require(Foundation.Enums.Orientation)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useDividerVariants = require(script.Parent.useDividerVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u43 = {
    testId = "--foundation-divider",
    variant = DividerVariant.Default,
    orientation = Orientation.Horizontal,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 31
        -- upvalues: withDefaults (val), u43 (val), useTokens (val), useDividerVariants (val), DividerVariant (val)
        -- upvalues: Orientation (val), React (val), View (val), withCommonProps (val)
        local v1 = withDefaults(a1, u43)
        local v2 = useDividerVariants(useTokens(), v1.variant, v1.orientation)
        local v3 = false

        if v1.variant == DividerVariant.Heavy then
            v3 = v1.orientation ~= Orientation.Vertical
        end

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = v2.container.tag, ref = a2}
            ),
            {
                DividerStroke = React.createElement(
                    View,
                    {
                        Size = v2.stroke.Size,
                        backgroundStyle = v2.stroke.backgroundStyle,
                    }
                ),
                DividerLine = if not v3 then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = v2.line.tag,
                            Position = v2.line.position,
                            backgroundStyle = v2.line.backgroundStyle,
                        }
                    ),
            }
        )
    end)
)