-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInputGroup.InternalInputGroup
-- Decompile time: 3.13 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components
local Text = require(Components.Text)

require(Components.Types)

local View = require(Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InputPlacement = require(Foundation.Enums.InputPlacement)
local InputSize = require(Foundation.Enums.InputSize)
local InputGroupContext = require(script.Parent.InputGroupContext)
local useInputGroupVariants = require(script.Parent.useInputGroupVariants)
local u50 = {
    testId = "--foundation-internal-input-group",
    size = InputSize.Medium,
    placement = InputPlacement.Start,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 29
        -- upvalues: withDefaults (val), u50 (val), useTokens (val), useInputGroupVariants (val), React (val)
        -- upvalues: View (val), withCommonProps (val), InputGroupContext (val), Text (val)
        local u5 = withDefaults(a1, u50)
        local v1 = useInputGroupVariants(useTokens(), u5.size)

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {tag = v1.container.tag, ref = a2}
            ),
            {
                InputGroupContext = React.createElement(
                    InputGroupContext.Provider,
                    {
                        value = React.useMemo(
                            function() -- Line: 34; upvalues: u5 (val)
                                return {size = u5.size, placement = u5.placement}
                            end,
                            {u5.size, u5.placement}
                        ),
                    },
                    {
                        GroupLabel = if u5.legend == nil or u5.legend == "" then
                            nil
                        else
                            React.createElement(
                                Text,
                                {
                                    LayoutOrder = 0,
                                    Text = u5.legend,
                                    tag = v1.legend.tag,
                                    testId = ("%*--label"):format(u5.testId),
                                }
                            ),
                        Children = React.createElement(
                            View,
                            {LayoutOrder = 1, tag = v1.children.tag},
                            u5.children
                        ),
                    }
                ),
            }
        )
    end)
)