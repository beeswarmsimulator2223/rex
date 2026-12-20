-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.SegmentedControl.Segment
-- Decompile time: 4.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Parent.BuilderIcons)

local Icon = require(Foundation.Components.Icon)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.FillBehavior)

local Flags = require(Foundation.Utility.Flags)
require(Foundation.Enums.IconSize)
require(Foundation.Enums.InputSize)
require(Foundation.Enums.SegmentedControlVariant)

local devAssert = require(Foundation.Utility.devAssert)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useSegmentedControlVariants = require(script.Parent.useSegmentedControlVariants)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 51
        -- upvalues: Flags (val), useTokens (val), useSegmentedControlVariants (val), devAssert (val), React (val)
        -- upvalues: View (val), withCommonProps (val), Icon (val), Text (val)
        local variant = if not Flags.FoundationSegmentedControlBeta then nil else a1.variant
        local fillBehavior = if not Flags.FoundationSegmentedControlBeta then nil else a1.fillBehavior
        local v1 = useSegmentedControlVariants(useTokens(), a1.size, if not Flags.FoundationSegmentedControlBeta then nil else variant, if not Flags.FoundationSegmentedControlBeta then nil else fillBehavior, a1.isCircular, if not Flags.FoundationSegmentedControlBeta then nil else a1.isActive)
        local v2 = true

        if a1.text ~= nil then
            v2 = a1.icon == nil
        end

        devAssert(v2, "Segment: `text` and `icon` are mutually exclusive. Only one can be provided.")

        local v3 = a1.icon ~= nil
        local name = nil
        local variant_2 = nil
        local icon_3 = nil

        if v3 then
            if typeof(a1.icon) ~= "table" then
                name = a1.icon
            else
                local icon_2 = a1.icon
                name = icon_2.name
                variant_2 = icon_2.variant
            end

            icon_3 = v1.icon
        end

        local createElement = React.createElement
        local v4 = {
            tag = v1.segment.tag,
            onActivated = function() -- Line: 94; upvalues: a1 (val)
                a1.onActivated(a1.id)
            end,
            ref = a2,
        }
        local v5 = withCommonProps(a1, v4)
        local v6 = {}

        if not v3 then
            v4 = React.createElement(
                Text,
                {
                    tag = v1.text.tag,
                    Text = a1.text,
                    textStyle = if not Flags.FoundationSegmentedControlBeta then nil else v1.text.style,
                    testId = if not Flags.FoundationSegmentedControlBeta then
                        nil
                    else
                        ("%*--text"):format(a1.testId),
                }
            )
        else
            v4 = React.createElement(
                Icon,
                {
                    name = name,
                    variant = variant_2,
                    size = icon_3.size,
                    style = icon_3.style,
                    testId = if not Flags.FoundationSegmentedControlBeta then
                        nil
                    else
                        ("%*--icon"):format(a1.testId),
                }
            )
        end

        v6.Text = v4

        return createElement(View, v5, v6)
    end)
)