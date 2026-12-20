-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.SubmenuButton
-- Decompile time: 4.05 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local Foundation = require(Songbird.Parent.Foundation)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local useCallback = React.useCallback
local createNextOrder = ReactUtils.createNextOrder
local useTokens = Foundation.Hooks.useTokens
local u25 = {iconSize = Foundation.Enums.IconSize.Medium}

return function(a1)
    -- Line: 31
    -- upvalues: Cryo (val), u25 (val), createNextOrder (val), useTokens (val), useCallback (val), Foundation (val)
    -- upvalues: React (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u25, a1)
    local v1 = createNextOrder()

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full-0 auto-y row gap-small padding-small align-y-center radius-medium",
            onStateChanged = useCallback(
                function(a1) -- Line: 37; upvalues: Foundation (upval), u6 (val)
                    if a1 == Foundation.Enums.ControlState.Pressed and u6.onActivated then
                        u6.onActivated()
                    end
                end,
                {u6.onActivated}
            ),
            LayoutOrder = u6.LayoutOrder,
        },
        {
            Icon = if not u6.icon then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        name = u6.icon,
                        size = u6.iconSize,
                        style = (useTokens()).Color.Content.Emphasis,
                        LayoutOrder = v1(),
                    }
                ),
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy content-default text-label-large",
                    Text = u6.text,
                    LayoutOrder = v1(),
                }
            ),
        }
    )
end