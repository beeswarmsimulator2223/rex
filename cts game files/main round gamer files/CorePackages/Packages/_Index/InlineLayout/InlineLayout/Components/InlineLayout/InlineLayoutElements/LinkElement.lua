-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.LinkElement
-- Decompile time: 2.15 ms

local Parent = script:FindFirstAncestor("Components").Parent.Parent
local InlineLayoutElements = script:FindFirstAncestor("InlineLayoutElements")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local InlineSpanElement = require(InlineLayoutElements.InlineSpanElement)
local HoverContext = require(InlineLayoutElements.HoverContext)

require(InlineLayoutElements.RenderableInlineElement)

local v1 = {}

function HoverContextWrapper(a1)
    -- Line: 25
    -- upvalues: HoverContext (val), React (val), Foundation (val), useTokens (val)
    local v1, u5 = HoverContext.useHoverContext(a1.id)
    return React.createElement(
        Foundation.View,
        {
            tag = "size-0-0 auto-xy row",
            LayoutOrder = a1.LayoutOrder,
            onActivated = a1.onActivated,
            backgroundStyle = if not v1 then nil else (useTokens()).Color.State.Hover,
            onStateChanged = React.useCallback(
                function(a1) -- Line: 27; upvalues: u5 (val), Foundation (upval)
                    u5(a1 == Foundation.Enums.ControlState.Hover)
                end,
                {u5}
            ),
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        },
        a1.children
    )
end

function v1.new(a1, a2) -- Line: 45; upvalues: InlineSpanElement (val); types: a1: table, a2: table
    return InlineSpanElement.new(HoverContextWrapper, a2, a1)
end

return v1