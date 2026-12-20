-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.RightAlignedButtonWrapper
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val); types: a1: table
    if not a1.Button then
        return a1.Content
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = a1.Padding,
                }
            ),
            FooterContentWrapper = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = -1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    React.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Shrink}
                    ),
                    Content = a1.Content,
                }
            ),
            Button = a1.Button,
        }
    )
end