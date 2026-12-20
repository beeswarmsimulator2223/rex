-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.VerticalLayout
-- Decompile time: 2.56 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 21; upvalues: React (val), Foundation (val); types: a1: table
    return (React.createElement(
        Foundation.View,
        {tag = "col size-full-full"},
        {
            Header = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y", LayoutOrder = 1},
                {HeaderSlot = a1.headerSlot}
            ),
            Content = React.createElement(
                Foundation.View,
                {tag = "col fill size-full-0", LayoutOrder = 2},
                {
                    TopItemContainer = React.createElement(
                        Foundation.View,
                        {Size = UDim2.fromScale(1, 0.4)},
                        {TopItem = a1.topItemSlot}
                    ),
                    Divider = React.createElement(
                        Foundation.Divider,
                        {ZIndex = 2, Position = UDim2.fromScale(0, 0.4)}
                    ),
                    BottomItemContainer = React.createElement(
                        Foundation.View,
                        {
                            tag = "position-bottom-left anchor-bottom-left",
                            Size = UDim2.fromScale(1, 0.6),
                        },
                        {BottomItem = a1.bottomItemSlot}
                    ),
                }
            ),
            Footer = if not a1.footerSlot then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {tag = "size-full-0 auto-y", LayoutOrder = 3},
                    {FooterSlot = a1.footerSlot}
                ),
        }
    ))
end