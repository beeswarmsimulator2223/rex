-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CheckboxGroup.CheckboxGroup
-- Decompile time: 1.23 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local InternalInputGroup = require(Foundation.Components.InternalInputGroup)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u25 = {testId = "--foundation-checkbox-group"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 21
        -- upvalues: withDefaults (val), u25 (val), React (val), InternalInputGroup (val), withCommonProps (val)
        local v1 = withDefaults(a1, u25)
        return React.createElement(
            InternalInputGroup,
            withCommonProps(
                v1,
                {
                    legend = v1.legend,
                    size = v1.size,
                    placement = v1.placement,
                    ref = a2,
                }
            ),
            v1.children
        )
    end)
)