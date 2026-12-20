-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.VerticalLayout
-- Decompile time: 5.30 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 18; upvalues: React (val), Foundation (val); types: a1: table
    return (React.createElement(
        Foundation.View,
        {tag = "size-full-full col"},
        {
            Header = React.createElement(
                Foundation.View,
                {tag = "auto-y size-full-0 shrink-0", LayoutOrder = 1},
                {HeaderSlot = a1.headerSlot}
            ),
            Divider = React.createElement(
                Foundation.Divider,
                {LayoutOrder = 2, ZIndex = 2}
            ),
            Content = React.createElement(
                Foundation.View,
                {tag = "size-full-0 fill col", LayoutOrder = 3},
                {
                    TopItemContainer = React.createElement(
                        Foundation.View,
                        {Size = UDim2.fromScale(1, 0.5)},
                        {TopItem = a1.topItemSlot}
                    ),
                    Divider = React.createElement(
                        Foundation.Divider,
                        {ZIndex = 2, Position = UDim2.fromScale(0, 0.5)}
                    ),
                    BottomItemContainer = React.createElement(
                        Foundation.View,
                        {
                            tag = "position-bottom-left anchor-bottom-left",
                            Size = UDim2.fromScale(1, 0.5),
                        },
                        {BottomItem = a1.bottomItemSlot}
                    ),
                }
            ),
        }
    ))
end