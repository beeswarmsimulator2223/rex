-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuDivider
-- Decompile time: 1.03 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1) -- Line: 9; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row flex-x-fill",
            testId = "--foundation-menu-divider-item",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, v1.Stroke.Standard),
        },
        React.createElement(
            View,
            {tag = "grow size-0-full", backgroundStyle = v1.Color.Stroke.Default}
        )
    )
end