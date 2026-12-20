-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.OptionSelectorGroup
-- Decompile time: 4.33 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Orientation = require(Foundation.Enums.Orientation)
local OptionSelectorGroupSize = require(Foundation.Enums.OptionSelectorGroupSize)

require(Foundation.Enums.FillBehavior)

local InputLabel = require(Foundation.Components.InputLabel)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local OptionSelectorGroupContext = require(script.Parent.OptionSelectorGroupContext)
local useOptionSelectorGroupVariants = require(script.Parent.useOptionSelectorGroupVariants)
local u56 = {
    Selectable = true,
    testId = "--foundation-option-selector-group",
    orientation = Orientation.Vertical,
    size = OptionSelectorGroupSize.Medium,
}

local function OptionSelectorGroupInner(a1)
    -- Line: 60
    -- upvalues: useTokens (val), useOptionSelectorGroupVariants (val), OptionSelectorGroupSize (val), React (val)
    -- upvalues: View (val), withCommonProps (val), InputLabel (val), OptionSelectorGroupContext (val)
    -- types: a1: table
    local props = a1.props
    local v1 = useOptionSelectorGroupVariants(useTokens(), props.size or OptionSelectorGroupSize.Medium, props.orientation)

    return React.createElement(
        View,
        withCommonProps(
            props,
            {tag = v1.container.tag, ref = a1.ref}
        ),
        {
            Legend = if props.legend == nil then
                nil
            else
                React.createElement(
                    InputLabel,
                    {
                        LayoutOrder = 1,
                        Text = props.legend,
                        size = v1.legend.size,
                        testId = ("%*--legend"):format(props.testId),
                    }
                ),
            List = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = v1.list.tag,
                    testId = ("%*--list"):format(props.testId),
                },
                {
                    OptionSelectorGroupContext = React.createElement(
                        OptionSelectorGroupContext.Provider,
                        {
                            value = React.useMemo(
                                function() -- Line: 67; upvalues: a1 (val), props (val)
                                    return {
                                        value = a1.value,
                                        onValueChanged = a1.onValueChanged,
                                        orientation = props.orientation,
                                        Selectable = props.Selectable,
                                        testId = props.testId,
                                        size = a1.sizeOverride,
                                        fillBehavior = a1.fillBehaviorOverride,
                                    }
                                end,
                                {
                                    a1.value,
                                    a1.onValueChanged,
                                    props.orientation,
                                    props.Selectable,
                                    props.testId,
                                    a1.sizeOverride,
                                    a1.fillBehaviorOverride,
                                }
                            ),
                        },
                        props.children
                    ),
                }
            ),
        }
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 119
        -- upvalues: withDefaults (val), u56 (val), React (val), OptionSelectorGroupInner (val)
        local u5 = withDefaults(a1, u56)
        local v1, u10 = React.useState(u5.value)
        local useEffect = React.useEffect
        local v2 = {u5.value}

        useEffect(
            function() -- Line: 123; upvalues: u5 (val), u10 (val)
                if u5.value ~= nil then
                    u10(u5.value)
                end
            end,
            v2
        )

        return (React.createElement(
            OptionSelectorGroupInner,
            {
                props = u5,
                sizeOverride = a1.size,
                fillBehaviorOverride = a1.fillBehavior,
                value = v1,
                onValueChanged = React.useCallback(
                    function(a1) -- Line: 129; upvalues: u10 (val), u5 (val); types: a1: string
                        u10(a1)
                        u5.onValueChanged(a1)
                    end,
                    {u10, u5.onValueChanged}
                ),
                ref = a2,
            }
        ))
    end)
)