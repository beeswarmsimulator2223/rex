-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusIndicator.StatusIndicator
-- Decompile time: 5.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local devAssert = require(Foundation.Utility.devAssert)
local useStatusIndicatorVariants = require(script.Parent.useStatusIndicatorVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
local StatusIndicatorShape = require(Foundation.Enums.StatusIndicatorShape)
local ValidNumericVariants = require(script.Parent.ValidNumericVariants)
local u66 = {
    max = (1 / 0),
    testId = "--foundation-status-indicator",
    variant = StatusIndicatorVariant.Standard,
    shape = StatusIndicatorShape.Circle,
    size = StatusIndicatorSize.Small,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 78
        -- upvalues: withDefaults (val), u66 (val), StatusIndicatorShape (val), devAssert (val)
        -- upvalues: ValidNumericVariants (val), Dash (val), useTokens (val), useStatusIndicatorVariants (val)
        -- upvalues: React (val), View (val), withCommonProps (val), Text (val), ReactIs (val)
        local v1
        local u5 = withDefaults(a1, u66)
        local Circle = if not u5.value then u5.shape else StatusIndicatorShape.Circle

        if u5.value ~= nil then
            devAssert(
                ValidNumericVariants[u5.variant],
                (("%* is not a supported numeric variant. The following are valid numeric variants: %*"):format(
                    u5.variant,
                    (table.concat(
                        Dash.filter(
                            Dash.keys(ValidNumericVariants),
                            function(a1, a2) -- Line: 86; upvalues: ValidNumericVariants (upval)
                                return ValidNumericVariants[a1] == true
                            end
                        ),
                        ","
                    ))
                ))
            )
        end

        local v2 = useStatusIndicatorVariants(useTokens(), u5.variant, u5.value ~= nil, Circle, u5.size, u5.mask)
        local useCallback = React.useCallback
        local v3 = {u5.max}
        local v4 = useCallback(
            function(a1) -- Line: 99; upvalues: u5 (val); types: a1: number
                if u5.max and u5.max < a1 then
                    return (("%*+"):format(u5.max))
                end

                return (tostring(a1))
            end,
            v3
        )
        local createElement = React.createElement
        local v5 = {
            tag = v2.container.tag,
            backgroundStyle = if not v2.container.backgroundStyle then nil else v2.container.backgroundStyle,
            stroke = if not u5.mask then nil else v2.stroke,
            ref = a2,
            Size = v2.container.size,
        }
        local v6 = withCommonProps(u5, v5)
        local v7 = {}

        if not v1 or not v2.content.style then
            v5 = nil
        else
            local createElement_2 = React.createElement
            local v8 = {}
            local v9 = if not ReactIs.isBinding(u5.value) then
                v4(u5.value)
            else
                u5.value:map(v4)
            v8.Text = v9
            v8.textStyle = v2.content.style
            v8.fontStyle = {
                Font = v2.content.font,
                FontSize = v2.content.typography.FontSize,
                LineHeight = v2.content.typography.LineHeight,
            }
            v8.tag = v2.content.tag
            v8.testId = ("%*--text"):format(u5.testId)
            v5 = createElement_2(Text, v8)
        end

        v7.Text = v5
        v7.InnerRing = if Circle ~= StatusIndicatorShape.Ring or not v2.ring then
            nil
        else
            React.createElement(
                View,
                {
                    tag = v2.ring.tag,
                    Size = v2.ring.size,
                    testId = ("%*--ring"):format(u5.testId),
                }
            )

        return createElement(View, v6, v7)
    end)
)