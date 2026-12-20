-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.HorizontalLayout
-- Decompile time: 3.13 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local DividerOrientation = Foundation.Enums.DividerOrientation
local FFlagAlignSideSheetWindowCloseRight = (require(Parent.SharedFlags)).FFlagAlignSideSheetWindowCloseRight

return function(a1)
    -- Line: 24
    -- upvalues: React (val), Foundation (val), DividerOrientation (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- types: a1: table
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {
        LeftPanel = React.createElement(
            Foundation.View,
            {tag = "col", Size = UDim2.fromScale(0.67, 1)},
            {
                Header = React.createElement(
                    Foundation.View,
                    {tag = "auto-y size-full-0 shrink-0 padding-bottom-small", LayoutOrder = 1},
                    {HeaderSlot = a1.headerSlot}
                ),
                LeftItemContainer = React.createElement(
                    Foundation.View,
                    {tag = "size-full-0 fill", LayoutOrder = 2},
                    {LeftItem = a1.leftItemSlot}
                ),
            }
        ),
    }
    v1.RightPanel = React.createElement(
        Foundation.View,
        {
            tag = "position-top-right anchor-top-right",
            Size = UDim2.fromScale(0.32999999999999996, 1),
        },
        {RightItem = a1.rightItemSlot}
    )
    v1.Divider = React.createElement(
        Foundation.Divider,
        {
            ZIndex = 2,
            Position = UDim2.fromScale(0.67, 0),
            orientation = DividerOrientation.Vertical,
        }
    )
    v1.CloseButtonContainer = if not FFlagAlignSideSheetWindowCloseRight or not a1.onClose then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center position-top-right anchor-top-right size-0-1200 auto-x padding-x-medium",
                ZIndex = 3,
            },
            {
                CloseButton = React.createElement(
                    Foundation.Image,
                    {
                        tag = "size-600 radius-small",
                        Image = "icons/navigation/close",
                        onActivated = a1.onClose,
                    }
                ),
            }
        )

    return (createElement(
        View,
        {tag = "size-full-full"},
        v1
    ))
end