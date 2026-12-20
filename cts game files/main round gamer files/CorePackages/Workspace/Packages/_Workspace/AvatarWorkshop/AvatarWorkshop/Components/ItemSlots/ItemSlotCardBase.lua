-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemSlots.ItemSlotCardBase
-- Decompile time: 3.37 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 20; upvalues: useTokens (val), React (val), Foundation (val); types: a1: table
    local Surface_200 = useTokens().Color.Surface.Surface_200
    return React.createElement(
        Foundation.View,
        {tag = "col gap-xsmall size-1500-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Card = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["size-1500-1500 radius-medium"] = true,
                        ["stroke-contrast"] = a1.selected,
                        ["stroke-default"] = not a1.selected,
                    },
                    backgroundStyle = {
                        Color3 = Surface_200.Color3,
                        Transparency = if not a1.transparent then Surface_200.Transparency else 1,
                    },
                    onActivated = a1.onActivated,
                },
                {a1.children}
            ),
            Title = React.createElement(
                Foundation.Text,
                {
                    tag = "size-full-0 auto-y text-caption-small text-truncate-end content-muted",
                    LayoutOrder = 2,
                    Text = a1.title,
                }
            ),
        }
    )
end