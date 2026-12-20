-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Widget.WidgetLayout
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens

return function(a1) -- Line: 19; upvalues: useDesignTokens (val), React (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            UIPadding = if not a1.padding then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = a1.padding.left,
                        PaddingRight = a1.padding.right,
                        PaddingTop = a1.padding.top,
                        PaddingBottom = a1.padding.bottom,
                    }
                ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, (useDesignTokens()).Size.Size_300),
                }
            ),
            TopContent = if not a1.headerSlot then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    a1.headerSlot
                ),
            ItemGroup = if not a1.contentSlot then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    a1.contentSlot
                ),
        }
    )
end