-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.HorizontalLayout
-- Decompile time: 5.40 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local DividerOrientation = Foundation.Enums.DividerOrientation
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local FFlagAvatarWorkshopAlignCloseRight = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopAlignCloseRight)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), Foundation (val), DividerOrientation (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- upvalues: FFlagAvatarWorkshopAlignCloseRight (val)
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
                    {tag = "size-full-0 auto-y", LayoutOrder = 1},
                    {HeaderSlot = a1.headerSlot}
                ),
                LeftItemContainer = React.createElement(
                    Foundation.View,
                    {tag = "fill size-full-0", LayoutOrder = 2},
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
    v1.CloseButtonContainer = if FFlagAlignSideSheetWindowCloseRight then
        if not a1.onClose then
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
                            testId = "avatar-workshop-close-button",
                            onActivated = a1.onClose,
                        }
                    ),
                }
            )
    else
        if not FFlagAvatarWorkshopAlignCloseRight or not a1.onClose then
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
                            testId = "avatar-workshop-close-button",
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