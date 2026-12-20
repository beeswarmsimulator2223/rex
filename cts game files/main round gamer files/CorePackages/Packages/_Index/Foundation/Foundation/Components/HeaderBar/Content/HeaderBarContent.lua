-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.Content.HeaderBarContent
-- Decompile time: 3.75 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local HeaderBarContext = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlot = require(Foundation.Enums.HeaderBarSlot)
local View = require(Foundation.Components.View)
local constants = require(Foundation.Components.HeaderBar.constants)
local useHeaderBarContext = require(Foundation.Components.HeaderBar.useHeaderBarContext)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 20
    -- upvalues: useHeaderBarContext (val), Flags (val), useTokens (val), React (val), HeaderBarContext (val)
    -- upvalues: HeaderBarSlot (val), View (val), constants (val), Constants (val)
    -- types: a1: table
    local v1 = useHeaderBarContext()

    if not Flags.FoundationHeaderBarSlotSizing then
        return React.createElement(
            HeaderBarContext.Provider,
            {testId = v1.testId, slot = HeaderBarSlot.Content},
            React.createElement(
                View,
                {
                    tag = "align-y-center grow size-0-full auto-x",
                    LayoutOrder = constants.CONTENT_LAYOUT_ORDER,
                    testId = ("%*--content"):format(v1.testId),
                },
                a1.children
            )
        )
    end

    local v2 = useTokens()
    local v3 = v1.leadingWidth or 0
    local v4 = v1.trailingWidth or 0
    local v5 = if not (v3 > 0) then 0 else v3 + v2.Gap.Small
    local v6 = if not (v4 > 0) then 0 else v4 + v2.Gap.Small
    local XSmall = v2.Padding.XSmall
    local v7 = v6 - v5
    local createElement = React.createElement
    local Provider = HeaderBarContext.Provider
    local v8 = {
        testId = v1.testId,
        slot = HeaderBarSlot.Content,
        leadingWidth = v1.leadingWidth,
        trailingWidth = v1.trailingWidth,
        onSideWidthChanged = v1.onSideWidthChanged,
    }
    local createElement_2 = React.createElement
    local v9 = {
        tag = "size-full",
        ZIndex = 1,
        LayoutOrder = constants.CONTENT_LAYOUT_ORDER,
        testId = ("%*--content"):format(v1.testId),
    }
    local v10 = {}
    local createElement_3 = React.createElement
    local v11 = {
        tag = "row align-x-center align-y-center padding-x-xsmall clip",
        LayoutOrder = 1,
        Position = UDim2.fromOffset(v5 - XSmall, 0),
        Size = UDim2.new(1, 2 * XSmall - v5 - v6, 1, 0),
        testId = ("%*--content--content"):format(v1.testId),
    }
    local v12 = {}
    local createElement_4 = React.createElement
    local v13 = {tag = "shrink", Size = UDim2.fromOffset(math.abs(v7), 0)}
    local MIN_LAYOUT_ORDER = if not (v7 > 0) then
        Constants.MAX_LAYOUT_ORDER - 1
    else
        Constants.MIN_LAYOUT_ORDER
    v13.LayoutOrder = MIN_LAYOUT_ORDER
    v12.CenteringSpacer = createElement_4(View, v13)
    v12.Children = React.createElement(React.Fragment, nil, a1.children)
    v10.Content = createElement_3(View, v11, v12)

    return createElement(Provider, v8, createElement_2(View, v9, v10))
end