-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusBadge.StatusBadge
-- Decompile time: 3.15 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local StatusBadgeShape = require(Foundation.Enums.StatusBadgeShape)
local StatusBadgeSize = require(Foundation.Enums.StatusBadgeSize)
local StatusBadgeVariant = require(Foundation.Enums.StatusBadgeVariant)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useStatusBadgeVariants = require(script.Parent.useStatusBadgeVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u55 = {
    testId = "--foundation-status-badge",
    variant = StatusBadgeVariant.Standard,
    shape = StatusBadgeShape.Utility,
    size = StatusBadgeSize.Small,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 42
        -- upvalues: withDefaults (val), u55 (val), useTokens (val), useStatusBadgeVariants (val), useScaledValue (val)
        -- upvalues: React (val), View (val), withCommonProps (val), Text (val)
        local v1 = withDefaults(a1, u55)
        local v2 = useStatusBadgeVariants(useTokens(), v1.variant, v1.shape, v1.size)

        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = v2.container.tag, ref = a2}
            ),
            {
                Content = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = v2.content.tag,
                        layout = if not v2.content.gap then
                            nil
                        else
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                Padding = UDim.new(0, v2.content.gap),
                            },
                        testId = ("%*--content"):format(v1.testId),
                    },
                    {
                        StatusLight = React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = v2.statusLight.tag,
                                testId = ("%*--status-light"):format(v1.testId),
                            },
                            {
                                Dot = React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 1,
                                        tag = v2.dot.tag,
                                        testId = ("%*--dot"):format(v1.testId),
                                    }
                                ),
                            }
                        ),
                        Text = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                Text = v1.text,
                                tag = v2.text.tag,
                                textStyle = v2.text.style,
                                sizeConstraint = {MaxSize = Vector2.new(useScaledValue(200), (1 / 0))},
                                testId = ("%*--text"):format(v1.testId),
                            }
                        ),
                    }
                ),
            }
        )
    end)
)