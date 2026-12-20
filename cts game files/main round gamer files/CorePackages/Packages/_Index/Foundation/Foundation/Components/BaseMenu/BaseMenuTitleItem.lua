-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuTitleItem
-- Decompile time: 2.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)

require(Foundation.Enums.ControlState)
require(Foundation.Enums.InputSize)

local useBaseMenuItemVariants = require(script.Parent.useBaseMenuItemVariants)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 30
        -- upvalues: useTokens (val), useBaseMenuItemVariants (val), React (val), View (val), withCommonProps (val)
        -- upvalues: Text (val)
        local v1 = useBaseMenuItemVariants(useTokens(), a1.size, false)
        return React.createElement(
            View,
            withCommonProps(
                a1,
                {
                    tag = ("row align-y-center %*"):format(v1.container.tag),
                    padding = {
                        left = UDim.new(0, if not (a1.menuHasCheck == true) then v1.container.paddingLeftWithoutCheck or 0 else (v1.container.paddingLeftWithCheck or 0) + (v1.title.checkColumnWidth or 0)),
                        right = UDim.new(0, v1.container.paddingRight or 0),
                    },
                    ref = a2,
                }
            ),
            React.createElement(
                Text,
                {Text = a1.text, tag = v1.title.tag}
            )
        )
    end)
)