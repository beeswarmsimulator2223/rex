-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ChipGroup.ChipGroup
-- Decompile time: 3.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ChipGroupVariant = require(Foundation.Enums.ChipGroupVariant)
local ChipSize = require(Foundation.Enums.ChipSize)

require(Foundation.Enums.ChipVariant)
require(Foundation.Components.Chip.Accessory)

local Chip = require(Foundation.Components.Chip)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useChipGroupVariants = require(Foundation.Components.ChipGroup.useChipGroupVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u60 = {
    testId = "--foundation-chip-group",
    size = ChipSize.Medium,
    variant = ChipGroupVariant.Row,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 69
        -- upvalues: withDefaults (val), u60 (val), useTokens (val), useChipGroupVariants (val), React (val), Chip (val)
        -- upvalues: View (val), withCommonProps (val), OverflowScrollContainer (val)
        local v1
        local v2 = withDefaults(a1, u60)
        local v3 = useChipGroupVariants(useTokens(), v2.variant, v2.size)
        local v4 = {}

        for i, j in v2.chips do
            v1 = ("Chip%*"):format(i)
            v4[v1] = (React.createElement(
                Chip,
                {
                    text = j.text,
                    leading = j.leading,
                    trailing = j.trailing,
                    onActivated = j.onActivated,
                    isChecked = j.isChecked,
                    variant = j.variant,
                    size = v2.size,
                    LayoutOrder = i,
                    testId = ("%*--chip-%*"):format(v2.testId, i),
                }
            ))
        end

        local v5 = React.createElement(
            View,
            {
                tag = "auto-xy",
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, v3.gap),
                    Wraps = v3.isWrapped,
                },
            },
            v4
        )

        if v3.isWrapped then
            return React.createElement(
                View,
                withCommonProps(
                    v2,
                    {tag = "size-full-0 auto-y", ref = a2}
                ),
                {ChipContainer = v5}
            )
        end

        return React.createElement(
            OverflowScrollContainer,
            withCommonProps(
                v2,
                {size = v2.size, ref = a2}
            ),
            {ChipContainer = v5}
        )
    end)
)