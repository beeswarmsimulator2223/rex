-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.RadioGroup.RadioGroup
-- Decompile time: 3.42 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local InternalInputGroup = require(Foundation.Components.InternalInputGroup)
local RadioGroupContext = require(script.Parent.RadioGroupContext)
local u38 = {
    Selectable = true,
    testId = "--foundation-radio-group",
    size = (require(Foundation.Enums.InputSize)).Medium,
    placement = (require(Foundation.Enums.InputPlacement)).Start,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 35
        -- upvalues: withDefaults (val), u38 (val), React (val), InternalInputGroup (val), withCommonProps (val)
        -- upvalues: RadioGroupContext (val)
        local u5 = withDefaults(a1, u38)
        local u9, u10 = React.useState(u5.value)
        local useEffect = React.useEffect
        local v1 = {u5.value}

        useEffect(
            function() -- Line: 39; upvalues: u5 (val), u10 (val)
                if u5.value ~= nil then
                    u10(u5.value)
                end
            end,
            v1
        )

        local useCallback = React.useCallback
        v1 = {u10, u5.onValueChanged}
        local u23 = useCallback(
            function(a1) -- Line: 45; upvalues: u10 (val), u5 (val); types: a1: string
                u10(a1)
                u5.onValueChanged(a1)
            end,
            v1
        )

        return (React.createElement(
            InternalInputGroup,
            withCommonProps(
                u5,
                {
                    size = u5.size,
                    placement = u5.placement,
                    legend = u5.legend,
                    ref = a2,
                }
            ),
            {
                RadioGroupContext = React.createElement(
                    RadioGroupContext.Provider,
                    {
                        value = React.useMemo(
                            function() -- Line: 50; upvalues: u9 (val), u23 (val), u5 (val)
                                return {
                                    value = u9,
                                    onValueChanged = u23,
                                    Selectable = u5.Selectable,
                                    testId = u5.testId,
                                }
                            end,
                            {u9, u23, u5.Selectable, u5.testId}
                        ),
                    },
                    u5.children
                ),
            }
        ))
    end)
)