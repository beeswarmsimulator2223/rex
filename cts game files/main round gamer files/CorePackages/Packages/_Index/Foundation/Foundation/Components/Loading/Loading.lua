-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Loading.Loading
-- Decompile time: 2.29 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Icon = require(Foundation.Components.Icon)
local View = require(Foundation.Components.View)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Components.Types)

local useRotation = require(Foundation.Utility.useRotation)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u42 = {testId = "--foundation-loading", size = IconSize.Large}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 28
        -- upvalues: withDefaults (val), u42 (val), useRotation (val), useTokens (val), React (val), View (val)
        -- upvalues: withCommonProps (val), Icon (val)
        local v1 = withDefaults(a1, u42)
        return React.createElement(
            View,
            withCommonProps(
                v1,
                {tag = "auto-xy"}
            ),
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = "icons/graphic/loadingspinner",
                        size = v1.size,
                        style = (useTokens()).DarkMode.Content.Emphasis,
                        Rotation = useRotation(),
                        ref = a2,
                        testId = ("%*--icon"):format(v1.testId),
                    }
                ),
            }
        )
    end)
)